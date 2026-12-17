"""Prepare the static MP4 library. Retain completed encodes between builds."""
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import subprocess

root = Path(__file__).resolve().parents[1]
os.chdir(root)
ffmpeg = os.environ.get('FFMPEG', 'ffmpeg')
dest = Path('build/site-video')
dest.mkdir(exist_ok=True, parents=True)
masters = {f.stem.split(' ', 1)[1]:f for f in Path('docs/social/launch-2026-12/videos').glob('* *.mp4')}
tracks = json.loads(Path('assets/narration/index.json').read_text())


def encode(track):
    name = track.split('/')[1].split('.')[0]
    src = masters.get(name)
    if not src:
        return
    out = dest / (track.replace('/', '-') + '.mp4')
    if out.exists() and out.stat().st_mtime >= src.stat().st_mtime:
        return
    temp = out.with_suffix('.part.mp4')
    subprocess.run([ffmpeg, '-nostdin', '-loglevel', 'error', '-y', '-threads', '2',
                    '-i', str(src), '-vf', 'scale=960:540', '-c:v', 'libx264',
                    '-threads', '3', '-preset', 'veryfast', '-crf', '26',
                    '-pix_fmt', 'yuv420p', '-c:a', 'copy', '-movflags', '+faststart',
                    str(temp)], check=True)
    temp.replace(out)
    print(track, out.stat().st_size, flush=True)


if __name__ == '__main__':
    with ThreadPoolExecutor(max_workers=3) as pool:
        list(pool.map(encode, tracks))
    remaining = [key for key in tracks if not (dest / (key.replace('/', '-')+'.mp4')).exists()]
    if remaining:
        from scripts import prepare
        prepare(remaining)
        subprocess.run(['flutter', 'test', '--no-pub', '--reporter', 'expanded', 'website/render.dart'],
                       env={**os.environ,'FFMPEG':ffmpeg},check=True)
    # Check both tracks even for cached exports before publishing them.
    for key in tracks:
        path = dest / (key.replace('/', '-') + '.mp4')
        subprocess.run([ffmpeg, '-nostdin', '-v', 'error', '-xerror', '-i', str(path),
                        '-map', '0:v:0', '-map', '0:a:0', '-c', 'copy', '-f', 'null', '-'],
                       check=True)
