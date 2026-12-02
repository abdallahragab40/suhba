#!/usr/bin/env python3
"""Renders Suhba's narration clips with Google's Gemini text-to-speech.

What is read aloud is the app's own text. For each Companion there is a
script, content/narration/companions/<id>.tsv, one line per unit:

    <unit>\t<the same words, fully marked for the voice>

Units: `name`, `summary`, and `overview.N` for the N-th «في سطور» sentence.
The screen keeps the content's spelling; the script only adds marks and
spells out the honorific. `--check` proves that: with marks and punctuation
removed, a script line must have exactly the letters of the content text, so
a script can neither change a word nor outlive an edit to the content.

    python3 tool/narration/render_narration.py --check            # no network
    python3 tool/narration/render_narration.py --dry-run          # what a render would cost
    python3 tool/narration/render_narration.py --max 80           # render what is missing (paid)
    python3 tool/narration/render_narration.py --page the-ten --only abu-bakr,umar

Rendering is paid: it needs GEMINI_API_KEY in the environment and `--max N`,
and it stops before sending anything if more than N clips are missing. Say
the clip count and the price to the owner first.

Output (build/narration/, not bundled until the owner has listened):
  clips/<hash>.m4a   mono AAC 32 kbps; the hash covers voice, model and text,
                     so a clip is rendered once and identical lines share it
  clips.json         seconds and size of every clip
  <page>.html        a self-contained listening page

The Qur'an is never rendered with this voice.
"""
import argparse
import array
import base64
import hashlib
import html
import json
import os
import subprocess
import sys
import time
import urllib.error
import urllib.request
import wave
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONTENT = ROOT / 'content/companions'
SCRIPTS = ROOT / 'content/narration/companions'
OUT = ROOT / 'build/narration'
CLIPS = OUT / 'clips'
INDEX = OUT / 'clips.json'

# The owner chose this voice by ear on 2026-12-03 (Modern Standard Arabic).
VOICE = 'ar-001-advisor-10'
MODEL = os.environ.get('GEMINI_TTS_MODEL', 'gemini-3.8-flash-lite-tts')
HONORIFIC = 'صلى الله عليه وسلم'
# Checked 2026-11-17: $6 per million audio tokens, 25 audio tokens a second.
USD_PER_SECOND = 25 * 6 / 1e6
# Measured on the pilot clips of this voice.
SECONDS_PER_WORD = 0.55


def letters(text):
    """The Arabic letters of [text]: no marks, tatweel, punctuation or spaces."""
    text = text.replace('ﷺ', f' {HONORIFIC} ')
    return ''.join(c for c in text if 'ء' <= c <= 'ي' and c != 'ـ')


def content_units(companion_id):
    """(unit, text as shown) for one Companion, in reading order."""
    data = json.loads((CONTENT / f'{companion_id}.json').read_text(encoding='utf-8'))
    units = [('name', data['name']['ar']), ('summary', data['summary']['ar'])]
    units += [(f'overview.{i}', item['text']['ar']) for i, item in enumerate(data.get('overview', []))]
    return units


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
    """[(companion, unit, shown, spoken)] for every scripted Companion, plus the problems found."""
    rows, problems = [], []
    paths = sorted(SCRIPTS.glob('*.tsv'))
    if only:
        missing = [i for i in only if not (SCRIPTS / f'{i}.tsv').exists()]
        if missing:
            raise SystemExit(f'no script for: {", ".join(missing)}')
        paths = [SCRIPTS / f'{i}.tsv' for i in only]
    for path in paths:
        companion = path.stem
        if not (CONTENT / f'{companion}.json').exists():
            problems.append(f'{companion}: no such Companion in content/companions')
            continue
        script = read_script(path)
        units = content_units(companion)
        for unit in script.keys() - {u for u, _ in units}:
            problems.append(f'{companion}.{unit}: not a unit of the content (removed or renumbered?)')
        for unit, shown in units:
            spoken = script.get(unit)
            if spoken is None:
                problems.append(f'{companion}.{unit}: no script line')
            elif 'ﷺ' in spoken:
                problems.append(f'{companion}.{unit}: spell the honorific out for the voice')
            elif letters(spoken) != letters(shown):
                problems.append(f'{companion}.{unit}: the script does not match the content: '
                                + first_difference(letters(shown), letters(spoken)))
            else:
                rows.append((companion, unit, shown, spoken))
    return rows, problems


def clip_hash(spoken):
    return hashlib.sha1(f'{VOICE}|{MODEL}|{spoken}'.encode()).hexdigest()[:16]


def synthesize(spoken, wav):
    """Sends the text alone: the model reads any instruction in it aloud."""
    body = {'contents': [{'parts': [{'text': spoken}]}],
            'generationConfig': {'responseModalities': ['AUDIO'],
                                 'speechConfig': {'voiceConfig': {'prebuiltVoiceConfig': {'voiceName': VOICE}}}}}
    request = urllib.request.Request(
        f'https://generativelanguage.googleapis.com/v1beta/models/{MODEL}:generateContent',
        data=json.dumps(body).encode(),
        headers={'x-goog-api-key': os.environ['GEMINI_API_KEY'], 'Content-Type': 'application/json'})
    with urllib.request.urlopen(request, timeout=180) as response:
        reply = json.load(response)
    pcm = base64.b64decode(reply['candidates'][0]['content']['parts'][0]['inlineData']['data'])
    if pcm[:4] == b'RIFF':
        wav.write_bytes(pcm)
        return
    with wave.open(str(wav), 'wb') as out:
        out.setnchannels(1)
        out.setsampwidth(2)
        out.setframerate(24000)
        out.writeframes(pcm)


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


def render(spoken, key):
    raw, cut, clip = CLIPS / f'{key}.raw.wav', CLIPS / f'{key}.wav', CLIPS / f'{key}.m4a'
    for attempt in range(5):
        try:
            synthesize(spoken, raw)
            break
        except urllib.error.HTTPError as error:
            detail = error.read().decode(errors='replace')[:200]
            if error.code not in (429, 500, 503) or attempt == 4:
                raise SystemExit(f'{key}: HTTP {error.code} {detail}')
            time.sleep(20 * (attempt + 1))  # 429 is the rate limit: wait longer each time
    seconds = trim(raw, cut)
    subprocess.run(['afconvert', '-f', 'm4af', '-d', 'aac', '-b', '32000', str(cut), str(clip)],
                   check=True, capture_output=True)
    raw.unlink()
    cut.unlink()
    return {'seconds': round(seconds, 2), 'bytes': clip.stat().st_size, 'voice': VOICE, 'model': MODEL}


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
    parser.add_argument('--only', default='', help='comma-separated Companion ids')
    parser.add_argument('--page', default='', help='also write build/narration/<name>.html')
    args = parser.parse_args()

    rows, problems = load([i for i in args.only.split(',') if i])
    for problem in problems:
        print(f'  {problem}')
    if problems:
        raise SystemExit(f'{len(problems)} problem(s): fix the scripts before rendering')
    words = sum(len(shown.split()) for _, _, shown, _ in rows)
    print(f'{len(rows)} lines of {len({r[0] for r in rows})} Companions match the content ({words} words)')
    if args.check:
        return

    index = json.loads(INDEX.read_text()) if INDEX.exists() else {}
    wanted = {clip_hash(spoken): spoken for _, _, _, spoken in rows}
    missing = {k: s for k, s in wanted.items() if k not in index or not (CLIPS / f'{k}.m4a').exists()}
    seconds = sum(len(s.split()) for s in missing.values()) * SECONDS_PER_WORD
    print(f'{len(wanted)} distinct clips, {len(missing)} to render: about {seconds / 60:.1f} minutes, '
          f'about ${seconds * USD_PER_SECOND:.2f}')
    if args.dry_run:
        return
    if missing:
        if len(missing) > args.max:
            raise SystemExit(f'{len(missing)} clips to render but --max is {args.max}: nothing was sent')
        if 'GEMINI_API_KEY' not in os.environ:
            raise SystemExit('GEMINI_API_KEY is not set')
        CLIPS.mkdir(parents=True, exist_ok=True)
        spent = 0.0
        for n, (key, spoken) in enumerate(missing.items(), 1):
            index[key] = render(spoken, key)
            spent += index[key]['seconds']
            INDEX.write_text(json.dumps(index, indent=1, sort_keys=True))  # a failed run keeps what it paid for
            print(f'  {n}/{len(missing)} {key} {index[key]["seconds"]} s', flush=True)
        print(f'rendered {len(missing)} clips, {spent / 60:.1f} minutes of audio')
    if args.page:
        path, total = write_page(args.page, rows, index)
        print(f'{path} ({total / 60:.1f} minutes)')


if __name__ == '__main__':
    sys.exit(main())
