#!/usr/bin/env python3
"""Renders Suhba's narration clips with Google's Gemini text-to-speech.

What is read aloud is the app's own text. For each Companion, prophet and
Seerah chapter there is a script,
content/narration/{companions,prophets,seerah,stories}/<id>.tsv, one line per unit:

    <unit>\t<the same words, fully marked for the voice>

Companion and prophet units: `name`, `summary`, and `overview.N` for the N-th
«في سطور» sentence. Chapter units: `title`, and `block.N` for the N-th block of text; a
hadith's description is `block.N.intro` and is read before its wording.
A film about the app, `app/<name>`, reads `<name>Film` of the Arabic texts, its
rows as `line.N`.
A `-` standing alone skips words: a whole line, or a stretch inside one. They
stay on screen but are not read.
The screen keeps the content's spelling; the script only adds marks and
spells out the honorific. `--check` proves that: with marks and punctuation
removed, a script line must have exactly the letters of the content text, so
a script can neither change a word nor outlive an edit to the content.

    python3 tool/narration/render_narration.py --check            # no network
    python3 tool/narration/render_narration.py --dry-run          # what a render would cost
    python3 tool/narration/render_narration.py --max 80           # render what is missing (paid)
    python3 tool/narration/render_narration.py --max 300 --batch  # the same through the Batch API (half price)
    python3 tool/narration/render_narration.py --page the-ten --only abu-bakr,umar
    python3 tool/narration/render_narration.py --bundle --only abu-bakr,umar   # put approved items in the app

Rendering is paid: it needs GEMINI_API_KEY in the environment and `--max N`,
and it stops before sending anything if more than N clips are missing. Say
the clip count and the price to the owner first.

Output (build/narration/, not bundled until the owner has listened):
  clips/<hash>.wav   the trimmed clip, 24 kHz mono; the hash covers voice,
                     model and text, so a clip is rendered once and identical
                     lines share it
  clips/<hash>.m4a   the same as the app will play it, for the listening page
  clips.json         seconds and size of every clip
  <page>.html        a self-contained listening page

`--bundle` is for items the owner has approved. It joins each one's clips into
a single track, assets/narration/<kind>_<id>.m4a, encoded once as HE-AAC at
20 kbps (the owner chose it on 2026-12-10 to keep the app small), and records in assets/narration/index.json when each line starts and a hash of
the text it reads, so a test can tell when the content has moved on.

The Qur'an is never rendered with this voice: a quoted verse must fall in a
skipped stretch, and the check enforces it.
"""
import argparse
import array
import base64
import hashlib
import html
import json
import os
import re
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.request
import wave
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONTENT = {'companions': ROOT / 'content/companions', 'prophets': ROOT / 'content/prophets',
           'seerah': ROOT / 'content/seerah/chapters', 'stories': ROOT / 'content/stories'}
SCRIPTS = ROOT / 'content/narration'
SILENT = '-'
# Chapter blocks that are read; maps, verses (`quranQuote`) and notes on disputes are for the eye.
SPOKEN_BLOCKS = {'heading', 'paragraph', 'hadithQuote', 'reportQuote', 'lesson'}
OUT = ROOT / 'build/narration'
CLIPS = OUT / 'clips'
INDEX = OUT / 'clips.json'
BUNDLE = ROOT / 'assets/narration'
RATE = 24000
# About 0.3 s of rest between lines, besides the little each clip keeps.
PAUSE_SECONDS = 0.3
# A line's mark is set this early, so a jump to it never clips its first sound.
LEAD_SECONDS = 0.08
# HE-AAC at 20 kbps: chosen by the owner on 2026-12-10 (32 kbps AAC before).
ENCODING = ['-f', 'm4af', '-d', 'aach', '-b', '20000']

# The owner chose this voice by ear on 2026-12-03 (Modern Standard Arabic).
VOICE = 'ar-001-advisor-10'
MODEL = os.environ.get('GEMINI_TTS_MODEL', 'gemini-3.8-flash-lite-tts')
HONORIFIC = 'صلى الله عليه وسلم'
# Checked 2026-11-17: $6 per million audio tokens, 25 audio tokens a second.
USD_PER_SECOND = 25 * 6 / 1e6
# Measured on the pilot clips of this voice.
SECONDS_PER_WORD = 0.55


def letters(text):
    """The Arabic letters of [text]: no marks, tatweel, punctuation or spaces.

    Hadith texts write a final yaa as ى (عَلَىَّ), so the two count as one letter."""
    text = text.replace('ﷺ', f' {HONORIFIC} ').replace('ى', 'ي')
    return ''.join(c for c in text if '\u0621' <= c <= '\u064A' and c != '\u0640')


def follows(shown, spoken):
    """Whether [spoken] has exactly the words of [shown], outside its skipped stretches.

    Every quoted verse becomes a mark no script can contain, so only a skip gets past it."""
    text = '#'.join(letters(part) for part in re.split('﴿[^﴾]*﴾', shown))
    parts = re.split(r'(?:^|\s)-(?=\s|$)', spoken)
    return re.fullmatch('.*'.join(re.escape(letters(part)) for part in parts), text) is not None


def voiced(spoken):
    """The text sent to the voice: the script without its skip marks."""
    return re.sub(r'\s+', ' ', re.sub(r'(?:^|\s)-(?=\s|$)', ' ', spoken)).strip()


def content_file(kind, item_id):
    """A story's chapter `<story>.<n>` is in the story's own file."""
    if kind == 'app':
        return ROOT / 'lib/core/l10n/app_ar.arb'
    return CONTENT[kind] / f'{item_id.split(".")[0]}.json'


def content_units(kind, item_id):
    """(unit, text as shown) for one Companion or chapter, in reading order."""
    data = json.loads(content_file(kind, item_id).read_text(encoding='utf-8'))
    if kind == 'app':
        return [(f'line.{i}', line) for i, line in enumerate(data[f'{item_id}Film'].split('\n'))]
    if kind == 'stories':
        data = next(c for c in data['chapters'] if c['id'] == item_id)
    if kind not in ('companions', 'prophets'):
        units = [('title', data['title']['ar'])]
        for i, block in enumerate(data['blocks']):
            if block['type'] in SPOKEN_BLOCKS and 'text' in block:
                if 'summary' in block:
                    units.append((f'block.{i}.intro', block['summary']['ar']))
                units.append((f'block.{i}', block['text']['ar']))
        return units
    return [('name', data['name']['ar']), ('summary', data['summary']['ar'])] + [
        (f'overview.{i}', item['text']['ar']) for i, item in enumerate(data.get('overview', []))]


def read_script(path):
    script = {}
    for number, line in enumerate(path.read_text(encoding='utf-8').splitlines(), 1):
        if not line.strip() or line.startswith('#'):
            continue
        unit, tab, spoken = line.partition('\t')
        if not tab or not spoken.strip():
            raise SystemExit(f'{path.name}:{number}: expected "<unit><TAB><spoken text>"')
        if unit in script:
            raise SystemExit(f'{path.name}:{number}: unit {unit} appears twice')
        script[unit] = spoken.strip()
    return script


def first_difference(a, b):
    i = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
    return f'…{a[max(0, i - 12):i + 12]}… / …{b[max(0, i - 12):i + 12]}…'


def load(only):
    """[(item, unit, shown, spoken)] for every scripted item, plus the problems found.

    An item is `companions/<id>`, `seerah/<id>` or `stories/<chapter id>`; [only] may leave the folder out."""
    rows, problems = [], []
    paths = sorted(SCRIPTS.glob('*/*.tsv'))
    if only:
        unknown = [i for i in only if not any(i in (p.stem, f'{p.parent.name}/{p.stem}') for p in paths)]
        if unknown:
            raise SystemExit(f'no script for: {", ".join(unknown)}')
        paths = [p for p in paths if p.stem in only or f'{p.parent.name}/{p.stem}' in only]
    for path in paths:
        kind, item = path.parent.name, f'{path.parent.name}/{path.stem}'
        if not content_file(kind, path.stem).exists():
            problems.append(f'{item}: no such item in the content')
            continue
        script = read_script(path)
        units = content_units(kind, path.stem)
        for unit in script.keys() - {u for u, _ in units}:
            problems.append(f'{item}.{unit}: not a unit of the content (removed or renumbered?)')
        for unit, shown in units:
            spoken = script.get(unit)
            if spoken is None:
                problems.append(f'{item}.{unit}: no script line')
            elif spoken == SILENT:
                continue
            elif 'ﷺ' in spoken:
                problems.append(f'{item}.{unit}: spell the honorific out for the voice')
            elif not follows(shown, spoken):
                problems.append(f'{item}.{unit}: the script does not match the content: '
                                + first_difference(letters(shown), letters(spoken)))
            else:
                rows.append((item, unit, shown, voiced(spoken)))
    return rows, problems


def clip_hash(spoken):
    return hashlib.sha1(f'{VOICE}|{MODEL}|{spoken}'.encode()).hexdigest()[:16]


def voice_request(spoken):
    """The text alone: the model reads any instruction in it aloud."""
    return {'contents': [{'parts': [{'text': spoken}]}],
            'generationConfig': {'responseModalities': ['AUDIO'],
                                 'speechConfig': {'voiceConfig': {'prebuiltVoiceConfig': {'voiceName': VOICE}}}}}


def call(path, body=None):
    request = urllib.request.Request(
        f'https://generativelanguage.googleapis.com/v1beta/{path}',
        data=None if body is None else json.dumps(body).encode(),
        headers={'x-goog-api-key': os.environ['GEMINI_API_KEY'], 'Content-Type': 'application/json'})
    with urllib.request.urlopen(request, timeout=300) as response:
        return json.load(response)


def audio_of(reply):
    return base64.b64decode(reply['candidates'][0]['content']['parts'][0]['inlineData']['data'])


def write_wav(pcm, wav):
    if pcm[:4] == b'RIFF':
        wav.write_bytes(pcm)
        return
    with wave.open(str(wav), 'wb') as out:
        out.setnchannels(1)
        out.setsampwidth(2)
        out.setframerate(24000)
        out.writeframes(pcm)


def synthesize(key, spoken):
    for attempt in range(5):
        try:
            return audio_of(call(f'models/{MODEL}:generateContent', voice_request(spoken)))
        except urllib.error.HTTPError as error:
            detail = error.read().decode(errors='replace')[:200]
            if error.code not in (429, 500, 503) or attempt == 4:
                raise SystemExit(f'{key}: HTTP {error.code} {detail}')
            time.sleep(20 * (attempt + 1))  # 429 is the rate limit: wait longer each time


def synthesize_batch(missing, size=100):
    """Yields (key, pcm) through the Batch API: half the price, and its own limits.

    Job names are kept in jobs.json, so a run that is interrupted collects the
    jobs it already paid for instead of sending them again."""
    journal = OUT / 'jobs.json'
    jobs = json.loads(journal.read_text()) if journal.exists() else {}
    pending = {k for keys in jobs.values() for k in keys}
    todo = [k for k in missing if k not in pending]
    for start in range(0, len(todo), size):
        keys = todo[start:start + size]
        reply = call(f'models/{MODEL}:batchGenerateContent', {'batch': {
            'display_name': f'suhba-narration-{start // size}',
            'input_config': {'requests': {'requests': [
                {'request': voice_request(missing[k]), 'metadata': {'key': k}} for k in keys]}}}})
        jobs[reply['name']] = keys
        journal.write_text(json.dumps(jobs, indent=1))
        print(f'  sent {reply["name"]}: {len(keys)} clips', flush=True)
    for name in list(jobs):
        while True:
            try:
                job = call(name)
            except (urllib.error.URLError, TimeoutError):  # the network drops now and then
                time.sleep(30)
                continue
            state = job.get('metadata', {}).get('state', '')
            if state.endswith(('SUCCEEDED', 'FAILED', 'CANCELLED', 'EXPIRED')):
                break
            time.sleep(30)
        replies = job.get('response', {}).get('inlinedResponses', {})
        replies = replies.get('inlinedResponses', []) if isinstance(replies, dict) else replies
        print(f'  {name}: {state}, {len(replies)} replies', flush=True)
        for reply in replies:
            key = reply.get('metadata', {}).get('key')
            try:
                yield key, audio_of(reply['response'])
            except (KeyError, IndexError):
                print(f'  {key}: no audio ({str(reply.get("error"))[:120]})', flush=True)
        del jobs[name]
        journal.write_text(json.dumps(jobs, indent=1))


def trim(source, target, lead_ms=60, tail_ms=140, threshold=600):
    """Cuts the engine's half second of silence at each end; returns the seconds kept."""
    with wave.open(str(source)) as wav:
        rate, params = wav.getframerate(), wav.getparams()
        pcm = array.array('h', wav.readframes(wav.getnframes()))
    window = rate // 100
    loud = [i for i in range(0, len(pcm), window) if max(map(abs, pcm[i:i + window]), default=0) > threshold]
    if loud:
        pcm = pcm[max(0, loud[0] - rate * lead_ms // 1000):min(len(pcm), loud[-1] + window + rate * tail_ms // 1000)]
    with wave.open(str(target), 'wb') as wav:
        wav.setparams(params)
        wav.writeframes(pcm.tobytes())
    return len(pcm) / rate


def encode(wav, m4a):
    subprocess.run(['afconvert', *ENCODING, str(wav), str(m4a)], check=True, capture_output=True)


def save(key, pcm):
    """Keeps the trimmed clip as it came, and an encoded copy for the listening page."""
    raw, cut, clip = CLIPS / f'{key}.raw.wav', CLIPS / f'{key}.wav', CLIPS / f'{key}.m4a'
    write_wav(pcm, raw)
    seconds = trim(raw, cut)
    encode(cut, clip)
    raw.unlink()
    return {'seconds': round(seconds, 2), 'bytes': clip.stat().st_size, 'voice': VOICE, 'model': MODEL}


def samples(wav):
    with wave.open(str(wav)) as source:
        assert source.getframerate() == RATE and source.getnchannels() == 1 and source.getsampwidth() == 2, wav
        return source.readframes(source.getnframes())


def bundle(rows):
    """Writes one track per item into the app's assets, and their index.

    The clips are joined as sound and encoded once, so the marks fall on exact
    samples."""
    BUNDLE.mkdir(parents=True, exist_ok=True)
    path = BUNDLE / 'index.json'
    tracks = json.loads(path.read_text()) if path.exists() else {}
    pause = bytes(2 * round(RATE * PAUSE_SECONDS))
    items = {}
    for item, unit, shown, spoken in rows:
        items.setdefault(item, []).append((unit, shown, spoken))
    with tempfile.TemporaryDirectory() as folder:
        for item, units in items.items():
            pcm, parts = b'', []
            for unit, shown, spoken in units:
                clip = CLIPS / f'{clip_hash(spoken)}.wav'
                if not clip.exists():
                    raise SystemExit(f'{item}.{unit}: no clip {clip.name}: render it first')
                if pcm:
                    pcm += pause
                at = len(pcm) / 2 / RATE
                parts.append({'unit': unit, 'start': round(max(0, at - LEAD_SECONDS), 2) if pcm else 0.0,
                              'text': hashlib.sha1(shown.encode()).hexdigest()[:12]})
                pcm += samples(clip)
            name = f'{item.replace("/", "_")}.m4a'
            audio = hashlib.sha1(pcm + repr(ENCODING).encode()).hexdigest()[:12]
            # The container holds a timestamp: an unchanged track keeps its file.
            if tracks.get(item, {}).get('audio') != audio or not (BUNDLE / name).exists():
                joined = Path(folder) / 'joined.wav'
                write_wav(pcm, joined)
                encode(joined, BUNDLE / name)
            tracks[item] = {'file': name, 'audio': audio, 'seconds': round(len(pcm) / 2 / RATE, 2), 'parts': parts}
    path.write_text(json.dumps(tracks, indent=1, sort_keys=True) + '\n')
    size = sum(f.stat().st_size for f in BUNDLE.glob('*.m4a'))
    print(f'{len(items)} tracks written; {len(tracks)} in the app, {size / 1e6:.1f} MB')


def reencode():
    """Brings the bundled tracks made before 2026-12-10 (AAC at 32 kbps) to the
    present encoding. Their marks stay: decoding keeps the timeline."""
    path = BUNDLE / 'index.json'
    tracks = json.loads(path.read_text())
    before = sum(f.stat().st_size for f in BUNDLE.glob('*.m4a'))
    done = 0
    with tempfile.TemporaryDirectory() as folder:
        wav = Path(folder) / 'track.wav'
        for item, track in sorted(tracks.items()):
            m4a = BUNDLE / track['file']
            info = subprocess.run(['afinfo', str(m4a)], check=True, capture_output=True, text=True).stdout
            if 'aach' in info:
                continue
            subprocess.run(['afconvert', '-f', 'WAVE', '-d', f'LEI16@{RATE}', str(m4a), str(wav)],
                           check=True, capture_output=True)
            pcm = samples(wav)
            encode(wav, m4a)
            track['audio'] = hashlib.sha1(pcm + repr(ENCODING).encode()).hexdigest()[:12]
            track['seconds'] = round(len(pcm) / 2 / RATE, 2)
            done += 1
    path.write_text(json.dumps(tracks, indent=1, sort_keys=True) + '\n')
    after = sum(f.stat().st_size for f in BUNDLE.glob('*.m4a'))
    print(f'{done} tracks encoded again: {before / 1e6:.1f} MB -> {after / 1e6:.1f} MB')


def write_page(name, rows, index):
    sections, companion_now, parts = [], None, []

    def close():
        if companion_now is not None:
            sections.append(f'<section><h2>{html.escape(companion_now)} '
                            f'<button type="button" class="all">Play all</button></h2>{"".join(parts)}</section>')

    total = 0.0
    for companion, unit, shown, spoken in rows:
        if companion != companion_now:
            close()
            companion_now, parts = companion, []
        key = clip_hash(spoken)
        total += index[key]['seconds']
        audio = base64.b64encode((CLIPS / f'{key}.m4a').read_bytes()).decode()
        parts.append(
            f'<div class="u"><label><input type="checkbox" value="{companion}.{unit}"> <code>{unit}</code></label>'
            f'<p dir="rtl" lang="ar">{html.escape(shown)}</p>'
            f'<audio controls preload="none" src="data:audio/mp4;base64,{audio}"></audio></div>')
    close()
    page = f'''<!DOCTYPE html><html lang="en"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1"><title>Suhba narration: {html.escape(name)}</title>
<style>
body{{font:16px/1.5 system-ui,sans-serif;margin:0 auto;max-width:760px;padding:20px 20px 190px;background:#F8F4EB;color:#1c2a25}}
h1{{font-size:24px;color:#124A39}}h2{{font-size:18px;color:#124A39;margin:0 0 4px;display:flex;justify-content:space-between}}
section{{background:#FFFDF8;border:1px solid #e3dccb;border-radius:12px;padding:16px;margin:16px 0}}
.u{{padding:10px 0;border-top:1px solid #eee6d6}}.u.on{{background:#f3ecd9}}
.u p{{font-size:20px;line-height:1.9;margin:4px 0 8px}}code{{font-size:13px;color:#5d6a64}}
audio{{width:100%;height:36px}}button{{font:inherit;border:1px solid #124A39;background:#124A39;color:#fff;border-radius:8px;padding:2px 12px}}
#flagged{{position:fixed;inset:auto 0 0 0;background:#FFFDF8;border-top:1px solid #cfc6b0;padding:10px 20px}}
#flagged textarea{{width:100%;height:64px;font:13px ui-monospace,monospace;box-sizing:border-box}}
</style>
<h1>Suhba narration: {html.escape(name)}</h1>
<p>{len(rows)} lines, {total / 60:.1f} minutes, voice <code>{VOICE}</code>. The Arabic is the text as the app shows it.
Tick any line that sounds wrong; the ticked lines are listed at the bottom, ready to copy.</p>
{"".join(sections)}
<div id="flagged"><b>Lines that sound wrong</b> (add a word about what is wrong if you like)
<textarea readonly placeholder="Nothing ticked yet"></textarea></div>
<script>
const box = document.querySelector('#flagged textarea');
document.addEventListener('change', e => {{
  if (e.target.type !== 'checkbox') return;
  box.value = [...document.querySelectorAll('input:checked')].map(i => i.value).join('\\n');
}});
for (const button of document.querySelectorAll('.all')) button.addEventListener('click', () => {{
  const units = [...button.closest('section').querySelectorAll('.u')];
  const play = i => {{
    units.forEach(u => u.classList.remove('on'));
    if (i >= units.length) return;
    const audio = units[i].querySelector('audio');
    units[i].classList.add('on');
    audio.onended = () => setTimeout(() => play(i + 1), 350);
    audio.currentTime = 0;
    audio.play();
  }};
  document.querySelectorAll('audio').forEach(a => {{ a.pause(); a.onended = null; }});
  play(0);
}});
</script></html>'''
    path = OUT / f'{name}.html'
    path.write_text(page, encoding='utf-8')
    return path, total


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--check', action='store_true', help='verify the scripts against the content and stop')
    parser.add_argument('--dry-run', action='store_true', help='say what a render would send and cost')
    parser.add_argument('--max', type=int, default=0, help='the most clips this run may render (cost guard)')
    parser.add_argument('--only', default='', help='comma-separated Companion or chapter ids')
    parser.add_argument('--batch', action='store_true', help='render through the Batch API: half price, slower')
    parser.add_argument('--bundle', action='store_true', help='put these items (approved ones) in the app')
    parser.add_argument('--page', default='', help='also write build/narration/<name>.html')
    parser.add_argument('--reencode', action='store_true', help='bring older bundled tracks to HE-AAC 20 kbps')
    args = parser.parse_args()
    if args.reencode:
        return reencode()

    rows, problems = load([i for i in args.only.split(',') if i])
    for problem in problems:
        print(f'  {problem}')
    if problems:
        raise SystemExit(f'{len(problems)} problem(s): fix the scripts before rendering')
    words = sum(len(shown.split()) for _, _, shown, _ in rows)
    print(f'{len(rows)} lines of {len({r[0] for r in rows})} items match the content ({words} words)')
    if args.check:
        return

    index = json.loads(INDEX.read_text()) if INDEX.exists() else {}
    wanted = {clip_hash(spoken): spoken for _, _, _, spoken in rows}
    missing = {k: s for k, s in wanted.items() if k not in index or not (CLIPS / f'{k}.wav').exists()}
    seconds = sum(len(s.split()) for s in missing.values()) * SECONDS_PER_WORD
    print(f'{len(wanted)} distinct clips, {len(missing)} to render: about {seconds / 60:.1f} minutes, '
          f'about ${seconds * USD_PER_SECOND / (2 if args.batch else 1):.2f}')
    if args.dry_run:
        return
    if missing:
        if len(missing) > args.max:
            raise SystemExit(f'{len(missing)} clips to render but --max is {args.max}: nothing was sent')
        if 'GEMINI_API_KEY' not in os.environ:
            raise SystemExit('GEMINI_API_KEY is not set')
        CLIPS.mkdir(parents=True, exist_ok=True)
        spoken = synthesize_batch(missing) if args.batch else ((k, synthesize(k, t)) for k, t in missing.items())
        done = 0
        for done, (key, pcm) in enumerate(spoken, 1):
            index[key] = save(key, pcm)
            INDEX.write_text(json.dumps(index, indent=1, sort_keys=True))  # a failed run keeps what it paid for
            print(f'  {done}/{len(missing)} {key} {index[key]["seconds"]} s', flush=True)
        left = [k for k in missing if k not in index]
        print(f'rendered {done} clips, {sum(index[k]["seconds"] for k in missing if k in index) / 60:.1f} minutes')
        if left:
            raise SystemExit(f'{len(left)} clips still missing: run again')
    if args.page:
        path, total = write_page(args.page, rows, index)
        print(f'{path} ({total / 60:.1f} minutes)')
    if args.bundle:
        bundle(rows)


if __name__ == '__main__':
    sys.exit(main())
