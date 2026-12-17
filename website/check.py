"""Check local routes, reading anchors and assets after building."""
import json
import re
from html.parser import HTMLParser
from pathlib import Path

root = Path(__file__).resolve().parents[1] / 'build/website'


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []
        self.ids = set()

    def handle_starttag(self, tag, attrs):
        for name, value in attrs:
            if name == 'data-frames':
                for frame in json.loads(value):
                    self.links.append(frame['image'])
            if name == 'id':
                self.ids.add(value)
            if name in ('href', 'src', 'data-video', 'data-read') and value.startswith('/'):
                self.links.append(value)


pages = {}
for file in (root / 'ar').rglob('index.html'):
    parser = Links()
    parser.feed(file.read_text())
    pages[file] = parser
assert pages
for file, parser in pages.items():
    for url in parser.links:
        path, _, anchor = url.partition('#')
        target = root / path.lstrip('/')
        if target.is_dir():
            target /= 'index.html'
        assert target.is_file(), (file, url)
        if anchor:
            assert anchor in pages[target].ids, (file, url)
print('Checked links on', len(pages), 'pages')

home = (root / 'ar/index.html').read_text()
statics = [root / u[1:] for u in re.findall(r'(?:href|src)="(/static/[^"]+)"', home)]
assert sorted(p.suffix for p in set(statics)) == ['.css', '.js', '.js', '.js', '.png'], statics
for file in pages:
    html = file.read_text()
    assert 'icon.png' not in html and 'icon-small' not in html, file
    card = re.search(r'og:image" content="https://suhba-ar\.web\.app(/[^"]+)"', html)[1]
    assert (root / card[1:]).is_file(), file
css = next(p for p in statics if p.suffix == '.css').read_text()
scripts = ''.join(p.read_text() for p in statics if p.suffix == '.js')
assert not list(root.glob('*.css')) + list(root.glob('*.js')) + list(root.glob('*.svg'))
for url in re.findall(r'url\(([^)]+)\)', css):
    assert (root / url[1:]).is_file(), url
fonts = re.findall(r'url\((/fonts/[^)]+)\)', css)
assert fonts and all(re.fullmatch(r'/fonts/[0-9a-f]{20}\.ttf', u) and (root / u[1:]).is_file() for u in fonts), fonts
for folder in ['audio', 'video', 'scenes', 'covers', 'data', 'static']:
    assert all(re.fullmatch(r'[0-9a-f]{20}\.[a-z0-9]+', f.name) for f in (root / folder).iterdir()), folder
missing = (root / '404.html').read_text()
assert 'noindex' in missing and 'canonical' not in missing
assert '/404' not in (root / 'sitemap.txt').read_text()
assert not (root / 'ar/main.dart.js').exists()
assert not list(root.rglob('*.wasm'))
assert (root / 'ar/offline.js').exists()
assert '/ar/admin' not in (root / 'sitemap.txt').read_text()
for file in pages:
    html = file.read_text()
    if file.parent == root / 'ar/admin':
        assert 'noindex' in html
    else:
        for store in ['apple', 'android']:
            assert html.count(f'data-count="{store}"') == 2, file
    assert 'data-total' in html and 'data-online' in html
    assert 'flutter_bootstrap' not in html
fetched = re.findall(r"fetch\('(/[^']+)'\)", scripts)
assert len(fetched) == 3 and all(re.fullmatch(r'/data/[0-9a-f]{20}\.json', u) and (root / u[1:]).is_file() for u in fetched), fetched
assert not list(root.glob('*.json'))
data = [json.loads((root / u[1:]).read_text()) for u in fetched]
questions = next(d for d in data if 'options' in d[0])
assert len({q['id'] for q in questions}) == len(questions)
assert all(len(set(q['options'])) == len(q['options']) >= 2 for q in questions)
print(len(questions), 'questions')
movies = {'/video/'+file.name for file in (root/'video').glob('*.mp4')}
gallery = pages[root/'ar/explore/videos/index.html'].links
assert movies and movies == {url for url in gallery if url.startswith('/video/')}
print(len(movies), 'videos')
for group in ('companions','prophets'):
    directory = pages[root/'ar'/group/'index.html']
    thumbnails = [u for u in directory.links if u.startswith('/covers/')]
    profiles = {path.name for path in (root/'ar'/group).iterdir() if path.is_dir()}
    # One portrait per profile. Companions with the same artwork share a file.
    assert len(profiles) == len(thumbnails), group
    print(len(profiles), group, 'illustrated previews')
