#!/usr/bin/env python3
"""Writes one of the app's animated films as a video, to share outside it.

    python3 -B tool/film/film.py companions/abu-bakr build/film/abu-bakr.mp4
    python3 -B tool/film/film.py stories/little-bird.1 build/film --stills 3,12,33

The picture is the app's own (lib/features/films), with the app's recording and
text (assets/narration); nothing is sent anywhere. Needs Flutter on the PATH, and
macOS for the video tools."""
import argparse, json, os, subprocess, sys, tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tool/narration'))
from render_narration import content_units  # noqa: E402


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('track')
    parser.add_argument('out', type=Path)
    parser.add_argument('--stills', default='', help='write pictures of these seconds instead of the video')
    args = parser.parse_args()
    out = args.out.resolve()
    (out if args.stills else out.parent).mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        if not args.stills:
            subprocess.run(['swiftc', '-O', ROOT / 'tool/film/write_video.swift', '-o', f'{tmp}/write_video'], check=True)
        texts = Path(tmp) / 'texts.json'
        texts.write_text(json.dumps(dict(content_units(*args.track.split('/')))))
        subprocess.run(['flutter', 'test', 'tool/film/render_film.dart'], check=True, cwd=ROOT, env={
            **os.environ, 'TRACK': args.track, 'TEXTS': str(texts), 'OUT': str(out), 'STILLS': args.stills,
            'WRITER': f'{tmp}/write_video'})


if __name__ == '__main__':
    main()
