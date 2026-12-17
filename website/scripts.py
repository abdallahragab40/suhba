"""Collect caption text from the approved scripts, without synthesizing audio."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path('tool/narration').resolve()))
from render_narration import content_units


def prepare(keys):
    data = {key:dict(content_units(*key.split('/'))) for key in keys}
    Path('build/site-video/texts.json').write_text(json.dumps(data,ensure_ascii=False))
