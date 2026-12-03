#!/usr/bin/env python3
"""Writes the short animated film of a Companion's summary as a video.

    python3 -B tool/film/film.py abu-bakr build/film/abu-bakr.mp4
    python3 -B tool/film/film.py abu-bakr build/film --stills 3,12,33

Sound, captions and timing come from the app's own recording and text
(assets/narration); nothing is sent anywhere. The picture is drawn by film.dart.
Needs Flutter on the PATH, and macOS for the sound and video tools."""
import argparse, json, os, re, subprocess, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
FPS = 24
# Silent pictures before and after the narration, in seconds.
LEAD = 3.4
ENDING = 6.6


def captions(text, start, end):
    """[text] in pieces short enough to read, timed by their length."""
    pieces = []
    for part in re.split(r'(?<=[،.؟:])\s+', text):
        if pieces and len(pieces[-1]) + len(part) < 62:
            pieces[-1] += ' ' + part
        else:
            pieces.append(part)
    total, at, out = sum(map(len, pieces)), start, []
    for piece in pieces:
        to = at + (end - start) * len(piece) / total
        out.append({'start': round(at, 2), 'end': round(to, 2), 'text': piece.rstrip('،.')})
        at = to
    return out


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('companion')
    parser.add_argument('out', type=Path)
    parser.add_argument('--stills', default='', help='write pictures of these seconds instead of the video')
    args = parser.parse_args()
    track = json.loads((ROOT / 'assets/narration/index.json').read_text())[f'companions/{args.companion}']
    data = json.loads((ROOT / f'content/companions/{args.companion}.json').read_text())
    audio = ROOT / 'assets/narration' / track['file']
    parts = track['parts']
    starts = [p['start'] + LEAD for p in parts]
    spoken = track['seconds'] + LEAD
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        lines = []
        for part, start, end in zip(parts, starts, starts[1:] + [spoken]):
            name, _, index = part['unit'].partition('.')
            text = (data[name][int(index)]['text'] if index else data[name])['ar']
            if name != 'name':
                lines += captions(text, start, end)
        film = tmp / 'film.json'
        film.write_text(json.dumps({
            'id': args.companion, 'name': data['name']['ar'], 'fps': FPS,
            'starts': {p['unit']: start for p, start in zip(parts, starts)}, 'spoken': spoken, 'lead': LEAD,
            'length': spoken + ENDING, 'captions': lines}))
        out = args.out.resolve()
        (out if args.stills else out.parent).mkdir(parents=True, exist_ok=True)
        if not args.stills:
            subprocess.run(['swiftc', '-O', ROOT / 'tool/film/write_video.swift', '-o', tmp / 'write_video'], check=True)
        subprocess.run(['flutter', 'test', 'tool/film/render_film.dart'], check=True, cwd=ROOT, env={
            **os.environ, 'FILM': str(film), 'OUT': str(out), 'STILLS': args.stills,
            'WRITER': str(tmp / 'write_video'), 'AUDIO': str(audio)})


if __name__ == '__main__':
    main()
