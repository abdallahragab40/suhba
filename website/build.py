"""Build the standalone site from the approved app assets. Run website/check.py before deployment."""
import json
import hashlib
import os
import re
import ui
import shutil
import subprocess
import sys
import struct
from html import escape, unescape
from pathlib import Path

root = Path(__file__).resolve().parents[1]
assets = root / 'assets'
content = assets / 'content'
out = root / 'build/website'
base = 'https://suhba-ar.web.app'
manifest = json.loads((content / 'manifest.json').read_text())
if manifest['channel'] != 'published' or manifest['unapprovedCount']:
    raise ValueError('Expected approved published content')


def hashed(original, folder):
    """Copy a file under a name taken from its content, so it can be cached for a year."""
    name = hashlib.sha256(original.read_bytes()).hexdigest()[:20] + original.suffix
    if not (out / folder / name).exists():
        shutil.copy(original, out / folder / name)
    return f'/{folder}/{name}'


def webp(original, folder):
    """Publish a picture as WebP. Finished conversions are kept between builds."""
    cache = root / 'build/site-webp'
    cache.mkdir(exist_ok=True)
    file = cache / (hashlib.sha256(original.read_bytes()).hexdigest() + '.webp')
    if not file.exists():
        part = file.with_suffix('.part')
        subprocess.run(['cwebp', '-quiet', '-q', '85', original, '-o', part], check=True)
        part.replace(file)
    return hashed(file, folder)


def load(key):
    name = key + '.json'
    raw = (content / name).read_bytes()
    if hashlib.sha256(raw).hexdigest() != manifest['files'][name]:
        raise ValueError(name)
    return json.loads(raw)


def ar(obj):
    return escape((obj or {}).get('ar', ''))


def num(n):
    return str(n).translate(str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩'))


# Flutter is only used offline to export the existing illustration catalogue
# and quiz bank. No runtime, mobile plugin or Dart code is shipped.
if '--reuse-export' not in sys.argv:
    subprocess.run(['flutter','test','--no-pub','--reporter','expanded','website/export.dart'], cwd=root, check=True)
export = root / 'build/site-data'
slides = json.loads((export / 'slides.json').read_text())
tracks = json.loads((assets / 'narration/index.json').read_text())

if out.exists():
    shutil.rmtree(out)
out.mkdir(parents=True)
for name in ['privacy.html', 'support.html']:
    shutil.copy(root / 'site' / name, out)
for name in ['lattice.svg', 'app.js', 'stats.js', 'admin.js', 'study.js']:
    shutil.copy(root / 'website' / name, out)
# Fonts are named by content so they can be cached for a year. Licences stay beside them.
shutil.copytree(assets / 'fonts', out / 'fonts', ignore=shutil.ignore_patterns('*.ttf'))


def font(match):
    original = assets / match[1]
    name = hashlib.sha256(original.read_bytes()).hexdigest()[:20] + original.suffix
    shutil.copy(original, out / 'fonts' / name)
    return f'url(/fonts/{name})'


(out / 'style.css').write_text(re.sub(r'url\(/(fonts/[^)]+)\)', font, (root / 'website/style.css').read_text()))
shutil.copy(root / 'ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png', out / 'icon.png')
subprocess.run([os.environ.get('FFMPEG', 'ffmpeg'), '-nostdin', '-loglevel', 'error', '-i', out / 'icon.png',
                '-vf', 'scale=180:180:flags=lanczos', out / 'icon-small.png'], check=True)
(out / 'audio').mkdir()
quran = load('quran')
# The app's surah names, so references read as they do in the app.
surahs = re.findall(r"SurahInfo\('([^']+)', \d+\)", (root / 'lib/core/domain/quran_surahs.dart').read_text())
assert len(surahs) == 114
(out / 'tanzil.txt').write_text(quran['source']['notice'])
sources = {s['id']: ar(s['title']) for s in load('sources')['sources']}
seerah = load('seerah/index')['seerah']
groups = {
    'seerah': ('السيرة النبوية', seerah['chapterIds']),
    'prophets': ('قصص الأنبياء', load('prophets/index')['collection']['prophetIds']),
    'companions': ('سير الصحابة', [v['id'] for v in load('index/companions')['companions']]),
    'stories': ('قصص الصحابة', [v['id'] for v in load('index/stories')['stories']]),
    'journeys': ('رحلات القراءة', load('index/journeys')['journeyIds']),
    'topics': ('من هديه ﷺ', seerah['topicIds']),
    'family': ('قصص للصغار', [s['readings'][0]['parentId'] for s in load('journeys/family-tales')['steps']]),
}
paths = {'seerah': 'seerah/chapters', 'topics': 'seerah/topics', 'family': 'stories'}
items = {}
for group, (label, ids) in groups.items():
    for key in ids:
        data = load(f'{paths.get(group, group)}/{key}')
        title = ar(data.get('name') or data.get('title'))
        if group == 'prophets':
            title += ' عليه السلام'
        desc = next(ar(data[k]) for k in ['summary', 'synopsis', 'abstract', 'description'] if k in data)
        items[group, key] = (title, desc, data)


def link(group, key, details=False, anchor=''):
    title, desc, _ = items[group, key]
    summary = f'<small>{desc}</small>' if details else ''
    return f'<a class="row" href="/ar/{group}/{key}/{anchor}"><span>{title}{summary}</span></a>'


def section(group, limit=None):
    label, ids = groups[group]
    rows = ''.join(preview(group, key) for key in ids[:limit])
    return f'<section><h2><a href="/ar/{group}/">{label}</a></h2>{rows}<a class="more" href="/ar/{group}/">عرض الكل ({num(len(ids))}) ←</a></section>'


(out / 'ar').mkdir()
shutil.copy(root / 'website/offline.js', out / 'ar')
stores = """<div class="stores" dir="ltr">
<a data-count="apple" href="https://apps.apple.com/app/id6840366980" target="_blank" rel="noopener">
<svg viewBox="0 0 24 24" fill="currentColor"><path d="M16 1c0 3-2 5-5 5 0-3 2-5 5-5M20 8c-5 3-3 8 1 9-1 3-3 6-5 6s-3-2-6-1C5 26 0 14 4 9c2-3 5-3 8-1 3-2 6-2 8 0"/></svg>App Store</a>
<a data-count="android" href="https://play.google.com/store/apps/details?id=com.abdallahragab.suhba" target="_blank" rel="noopener">
<svg viewBox="0 0 24 24"><path fill="#51b8ff" d="M3 1v22l11-11Z"/><path fill="#5dd48e" d="M3 1l13 7-4 4Z"/><path fill="#ff6464" d="M3 23l13-7-4-4Z"/><path fill="#ffce53" d="M12 12l4-4 7 4-7 4Z"/></svg>Google Play</a></div>"""
download = f"""<aside class="download"><img src="/icon-small.png" alt=""><div><b>خذ صُحبة معك</b><small>اقرأ واستمع دون اتصال بالإنترنت في التطبيق.</small></div>
<div>{stores}<small>قد لا تتوفر نسخة أندرويد للجميع بعد.</small></div></aside>"""
(out / 'scenes').mkdir()
# Share previews show the opening card. They stay PNG, which every app can read.
cards = {track: hashed(export / 'scenes' / shots[0]['image'], 'scenes') for track, shots in slides.items()}
for shots in slides.values():
    for shot in shots:
        shot['image'] = webp(export / 'scenes' / shot['image'], 'scenes')


people = {c['id']:c for c in load('index/companions')['companions']}
categories = {c['id']:ar(c['name']) for c in load('categories')['categories']}
# Like scenes, covers are named by content so they can be cached for a year.
(out / 'covers').mkdir()
covers = {}
for original in (export / 'covers').glob('*.png'):
    covers[original.stem] = webp(original, 'covers')


def portrait(group, key):
    return covers[f'{group}-{key}']


def preview(group, key):
    title, desc, data = items[group,key]
    thumb = note = ''
    if group in ('companions', 'prophets'):
        thumb = portrait(group, key)
        if group == 'companions':
            note = 'رضي الله عنها' if data['gender'] == 'female' else 'رضي الله عنه'
            desc = '، '.join(ar(t) for t in [data.get('kunya'), *data.get('titles', [])] if t)
        else:
            note = ar(data.get('epithet'))
            if data.get('sentTo'):
                note += (' · ' if note else '') + 'أُرسل إلى ' + ar(data['sentTo'])
    elif group in ('family','seerah'):
        shots = slides['stories/'+key+'.1' if group == 'family' else group+'/'+key]
        thumb = shots[min(2,len(shots)-1)]['image']
    if data.get('readingMinutes'):
        minutes = data['readingMinutes']
        note = 'دقيقة قراءة' if minutes == 1 else 'دقيقتان قراءة' if minutes == 2 else f'{num(minutes)} دقائق قراءة'
    image = f'<img loading="lazy" src="{thumb}" alt="">' if thumb else ''
    sub = f'<em>{note}</em>' if note else ''
    caption = f'<small>{desc}</small>' if desc else ''
    if group in ('stories','family'):
        sub, caption = caption, sub
    return f'<a class="preview {group}" href="/ar/{group}/{key}/">{image}<span><b>{title}</b>{sub}{caption}</span></a>'


def companion_directory(ids):
    # The first matching category owns the row. Filters use all memberships.
    result = ''
    for category, name in [*categories.items(), ('', 'صحابة آخرون')]:
        members = [k for k in ids if next((c for c in categories if c in people[k]['categoryIds']), '') == category]
        if not members:
            continue
        result += f'<h2 class="group-label">{name}<small>{num(len(members))}</small></h2>'
        for k in members:
            tags = ' '.join(people[k]['categoryIds'])
            result += f'<div data-tags="{tags}">{preview("companions",k)}</div>'
    return '<div class="directory people">'+result+'</div>'


def spotlight(group, key):
    title, desc, data = items[group,key]
    if group == 'companions':
        female = data['gender'] == 'female'
        label = 'صحابية اليوم' if female else 'صحابي اليوم'
        sub = 'رضي الله عنها' if female else 'رضي الله عنه'
        read = 'اقرأ سيرتها' if female else 'اقرأ سيرته'
        text = next((ar(b['text']) for part in data['sections'] for b in part['blocks']
                     if b['type']=='paragraph'), '')
    else:
        label, read = 'نبيّ اليوم', 'اقرأ قصته'
        sub = ar(data.get('epithet'))
        text = ''
    quote = f'<p>{text}</p>' if text else ''
    return f"""<div class="feature-content">
    <a class="feature-head" href="/ar/{group}/{key}/">
    <span><small>{label}</small><strong>{title}</strong><em>{sub}</em></span>
    <img loading="lazy" src="{portrait(group,key)}" alt=""></a>
    <div class="excerpt">{desc}{quote}</div>
    <a class="read-story" href="/ar/{group}/{key}/">{read}</a></div>"""


def selections(group):
    label, ids = groups[group]
    cards = [spotlight(group, k) for k in ids]
    target = 'صحابي آخر' if group == 'companions' else 'نبي آخر'
    return f"""<div class="feature" data-feature="{group}">
    <div class="turn"><a href="/ar/{group}/">{label} ←</a>
    <button aria-label="السابق" data-turn="-1">›</button><button aria-label="{target}" data-turn="1">‹</button></div>
    <div aria-live="polite">{cards[0]}</div><template>{''.join(cards)}</template></div>"""


(out / 'video').mkdir()
movies = {}
for track in tracks:
    group, key = track.split('/')
    if group == 'app':
        title = 'جولة في صُحبة' if key == 'overview' else groups[key][0]
        read = '' if key == 'overview' else f'/ar/{key}/'
    else:
        if group == 'stories':
            group, key = 'family', key.split('.')[0]
        title = items[group, key][0]
        read = f'/ar/{group}/{key}/'
    name = track.replace('/', '-') + '.mp4'
    src = root / 'build/site-video' / name
    with src.open('rb') as f:
        head = f.read(65536)
    # Progressive MP4 stores the movie header before the media data.
    start = head.index(b'mvhd') + 4
    if head[start]:
        scale, ticks = struct.unpack_from('>IQ', head, start+20)
    else:
        scale, ticks = struct.unpack_from('>II', head, start+12)
    duration = ticks / scale
    # Ten seconds of opening and closing scenes surround the narration.
    if abs(duration - tracks[track]['seconds'] - 10) > 1:
        raise ValueError(f'Check movie length against narration: {track}')
    minutes, seconds = divmod(round(duration), 60)
    movies[track] = (hashed(src, 'video'), title, read, num(f'{minutes}:{seconds:02}'))


def cover(track, card=False):
    video, title, read, duration = movies[track]
    shots = slides[track]
    image = shots[min(2, len(shots)-1) if card else 0]['image']
    if card and track.startswith(('companions/', 'prophets/')):
        image = portrait(*track.split('/'))
    caption = ''
    if card:
        label = f'<a href="{read}" title="اقرأ النص">{title}</a>' if read else title
        caption = f'<strong>{label}</strong>'
    loading = 'loading="lazy"' if card else 'fetchpriority="high"'
    return f"""<div class="movie-card"><div class="video-slot"><button class="movie" data-video="{video}" data-title="{title}" aria-label="شاهد {title}، {duration}">
    <span class="poster"><img {loading} src="{image}" alt="">
    <span class="play" aria-hidden="true"></span><b dir="ltr">{duration}</b></span></button></div>{caption}</div>"""


def gallery(keys):
    return '<div class="gallery">' + ''.join(cover(k, True) for k in keys) + '</div>'


def player(track):
    if track not in tracks:
        return ''
    audio = assets / 'narration' / tracks[track]['file']
    shots = slides[track]
    frames = escape(json.dumps(shots, separators=(',', ':')))
    controls = f"""<audio id="listen" controls preload="none" src="{hashed(audio, 'audio')}"></audio>
    <div class="quick"><button data-skip="-1">المشهد السابق</button><button data-skip="1">المشهد التالي</button>
    <button id="screen">ملء الشاشة</button></div>
    <small>قراءة آلية مسجّلة بتقنية Gemini من Google، لا تشمل الآيات القرآنية.</small>"""
    if track.startswith('app/'):
        controls = f'<details class="listen-panel"><summary>استمع إلى المقدمة</summary>{controls}</details>'
    return f'<figure class="film" data-frames="{frames}">{cover(track)}{controls}</figure>'


urls = []

description = 'اقرأ السيرة النبوية وقصص الأنبياء وسير الصحابة، واستمع إلى مختارات منها، واختبر فهمك بعد كل قراءة.'


def page(path, title, body, desc=description, track=None):
    missing = path == '404'
    dest = out if missing else out / 'ar' / path
    dest.mkdir(parents=True, exist_ok=True)
    url = base + '/ar/' + path
    private = path in ('admin/', '404')
    if not private:
        urls.append(url)
    meta = '<meta name="robots" content="noindex,nofollow">' if private else ''
    stats = '<aside class="stats"><span>زيارات الموقع: <b data-total>—</b></span><span>متصل الآن: <b data-online>—</b></span></aside>'
    banner = '' if private else f'<aside class="strip"><b>حمّل تطبيق صُحبة</b>{stores}{stats}</aside>'
    promo = '' if private else download
    nav = ui.navigation(path)
    if track in cards:
        picture = (f'<meta property="og:image" content="{base}{cards[track]}"><meta property="og:image:width" content="800">'
                   '<meta property="og:image:height" content="450"><meta name="twitter:card" content="summary_large_image">')
    else:
        picture = f'<meta property="og:image" content="{base}/icon.png"><meta name="twitter:card" content="summary">'
    # Cut long summaries by characters, never inside an HTML entity.
    desc = escape(unescape(desc)[:180])
    (dest / ('404.html' if missing else 'index.html')).write_text(f'''<!doctype html>
<html dir="rtl" lang="ar"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
{meta}<title>{title} | صُحبة</title><meta name="description" content="{desc}">
{'' if missing else f'<link rel="canonical" href="{url}">'}<meta name="theme-color" content="#124A39">
<meta property="og:type" content="website"><meta property="og:site_name" content="صُحبة"><meta property="og:locale" content="ar_AR">
<meta property="og:title" content="{title}"><meta property="og:description" content="{desc}"><meta property="og:url" content="{url}">
{picture}
<link rel="icon" href="/icon-small.png"><link rel="apple-touch-icon" href="/icon-small.png">
<script>try{{if(JSON.parse(localStorage.getItem('suhba.web')).dark)document.documentElement.className='dark'}}catch{{}}</script>
<link rel="stylesheet" href="/style.css"><script defer src="/app.js"></script><script defer src="/stats.js"></script><script defer src="/study.js"></script></head>
<body><a class="skip" href="#main">انتقل إلى المحتوى</a>{banner}<header><a class="brand" href="/ar/"><img src="/icon-small.png" alt="">صُحبة</a>
<nav aria-label="التنقّل الرئيسي">{nav}</nav><div class="tools">
<a href="/ar/search/" aria-label="بحث"><svg viewBox="0 0 24 24"><circle cx="10" cy="10" r="7"/><path d="M15 15L22 22"/></svg></a>
<a href="/ar/saved/" aria-label="المحفوظات"><svg viewBox="0 0 24 24"><path d="M5 3H19V21L12 16L5 21Z"/></svg></a>
{ui.settings}</div></header>
<main id="main" tabindex="-1">{body}</main>
{promo}
{stats}
<footer><a href="/ar/explore/videos/">الفيديوهات</a><a href="/ar/">الرئيسية</a><a href="/ar/journeys/">رحلات القراءة</a><a href="/ar/glossary/">معجم الألفاظ</a><a href="/ar/sources/">المصادر</a><a href="/ar/about/">عن الموقع</a><a href="/support.html">الدعم</a><a href="/privacy.html">خصوصية التطبيق</a></footer>

</body></html>''')


page('404', 'الصفحة غير موجودة', '''<article><h1>الصفحة غير موجودة</h1>
<p>ربما تغيّر الرابط أو كُتب على نحو غير صحيح. ابحث في المكتبة أو عُد إلى الصفحة الرئيسية.</p>
<a class="row" href="/ar/search/">البحث في المكتبة</a><a class="row" href="/ar/">الصفحة الرئيسية</a>
<a class="row" href="/ar/explore/">استكشف صُحبة</a></article>''')
page('admin/', 'لوحة الإدارة', (root / 'website/admin.html').read_text())
library = '<h1>فيديوهات صُحبة</h1>'
for group in ['app', 'seerah', 'prophets', 'companions', 'family']:
    if group == 'app':
        heading = 'جولة في صُحبة'
        keys = ['app/overview', 'app/seerah', 'app/prophets', 'app/companions']
    else:
        heading, ids = groups[group]
        keys = ['stories/'+k+'.1' if group == 'family' else group+'/'+k for k in ids]
    library += f'<section><h2>{heading}</h2>' + gallery(k for k in keys if k in movies) + '</section>'
page('explore/videos/', 'الفيديوهات', library)
featured = gallery(['seerah/hijrah-to-madinah', 'prophets/yunus', 'companions/abu-bakr', 'stories/little-bird.1'])
sections = ''.join(section(g, 3) for g in ['seerah', 'prophets', 'companions', 'stories', 'topics', 'family'])
page('', 'السيرة النبوية وقصص الأنبياء وسير الصحابة', ui.home(
    cover('app/overview'), ar(seerah['introduction'][0]['text']), featured,
    num(len(movies)), selections('companions')+selections('prophets'), sections, '/ar/seerah/'+seerah['chapterIds'][0]+'/'), track='app/overview')
page('search/', 'البحث', '<article><h1>البحث في المكتبة</h1><input type="search" aria-label="كلمات البحث" placeholder="ابحث باسم أو كلمة من النص…" autofocus><div id="results" aria-live="polite"></div></article>')
page('saved/', 'المحفوظات', '<article><h1>المحفوظات</h1><p>تُحفظ اختياراتك وموضع قراءتك في هذا المتصفح فقط.</p><div id="saved"></div></article>')
page('glossary/', 'معجم الألفاظ', '<article><h1>معجم الألفاظ</h1>' + ''.join(
    f'<h2>{ar(t["term"])}</h2><p>{ar(t["definition"])}</p>' for t in load('glossary')['terms']) + '</article>')


def ayahs(r):
    start, end = r['ayahFrom'], r.get('ayahTo', r['ayahFrom'])
    return f"سورة {surahs[r['surah']-1]}: " + (num(start) if start == end else num(start)+'–'+num(end))


def citation(c):
    if 'quranRef' in c:
        return ayahs(c['quranRef'])
    result = sources[c['sourceId']]
    for field, label in [('volume', ' ج'), ('page', ' ص'), ('hadithNumber', ' حديث ')]:
        if field in c:
            result += label + escape(num(c[field]))
    return result


def block(b):
    kind = b.get('type')
    if kind == 'quranQuote':
        r = b['ref']
        s, start = r['surah'], r['ayahFrom']
        end = r.get('ayahTo', start)
        text = ' ۝ '.join(escape(quran['ayahs'][f'{s}:{i}']) for i in range(start, end+1))
        return f'<blockquote>{text}<small>{ayahs(r)}، <a href="https://tanzil.net/#{s}:{start}">تنزيل</a>، <a href="/tanzil.txt">حقوق النص</a></small></blockquote>'
    if kind == 'infographic':
        return f'<a class="row" href="/ar/visuals/{b["visualId"]}/">{ar(b.get("caption")) or "عرض الرسم التوضيحي"}</a>'
    text = ar(b['text'])
    if kind == 'heading':
        return f'<h3>{text}</h3>'
    tag = 'blockquote' if kind in ['hadithQuote', 'reportQuote'] else 'p'
    refs = '، '.join(dict.fromkeys(citation(c) for c in b.get('citations', [])))
    note = f'<details><summary>المصادر</summary>{refs}</details>' if refs else ''
    return f'<{tag}>{text}</{tag}>' + note + ''.join(block(o) for o in b.get('opinions', []))


def journey(data):
    html = ''
    for i, step in enumerate(data['steps'], 1):
        html += f'<h2>{num(i)}. {ar(step["title"])}</h2><p>{ar(step.get("framing"))}</p>'
        for r in step['readings']:
            key = r.get('parentId', r['targetId'])
            g = {'seerahChapter':'seerah', 'seerahTopic':'topics', 'companionSection':'companions',
                 'prophetSection':'prophets', 'storyChapter':'stories'}[r['type']]
            if g == 'stories' and ('family', key) in items:
                g = 'family'
            html += link(g, key, anchor='#'+r['targetId'] if 'parentId' in r else '')
        html += f'<p>{ar(step.get("reflection"))}</p>'
        for q in step.get('questions', []):
            options = [ar(x) for x in q['wrong']]
            options.insert(sum(map(ord, q['id'])) % (len(options)+1), ar(q['answer']))
            html += f'<fieldset><legend>{ar(q["prompt"])}</legend>'
            for option in options:
                html += f'<button data-right="{int(option == ar(q["answer"]))}">{option}</button>'
            html += f'<div role="status"></div><small hidden>{ar(q.get("evidence"))}</small></fieldset>'
        html += f'<button class="step" data-step="{step["id"]}">أتممت الخطوة {num(i)}</button>'
    return html


visual_titles = {v['id']:ar(v['title']) for v in load('visuals')['visuals']}
index = []
for g, (label, ids) in groups.items():
    extra = {'seerah':'topics', 'stories':'family'}.get(g)
    more = f'<a class="more" href="/ar/{extra}/">{groups[extra][0]} ←</a>' if extra else ''
    if g == 'companions':
        more += '<label>تصفية حسب الفئة <select id="category"><option value="">كل الصحابة</option>'
        for cat, name in categories.items():
            more += f'<option value="{cat}">{name}</option>'
        more += '</select></label>'
    directory = ''
    if g == 'seerah':
        directory = '<h2>فصول السيرة بالترتيب</h2>'
        for era in seerah['eras']:
            date = era['date']
            directory += f"""<div class="era"><small>{num(date['gregorianYear'])} – {num(date['gregorianYearEnd'])} م</small>
            <b>{ar(era['name'])}</b>{ar(era['summary'])}</div>"""
            for k in era['chapterIds']:
                directory += f'<div class="chapter"><b>{num(ids.index(k)+1)}</b>{preview(g,k)}</div>'
    elif g == 'companions':
        directory = companion_directory(ids)
    else:
        style = 'story-list' if g in ('stories','family') else 'directory list-cards'
        directory = f'<div class="{style}">'+''.join(preview(g,k) for k in ids)+'</div>'
    page(g+'/', label, f'<article><h1>{label}</h1>'+player('app/'+g)+more+directory+'</article>', track='app/'+g)
    for i, key in enumerate(ids):
        title, desc, data = items[g, key]
        path = f'{g}/{key}/'
        html = f'''<article><div class="controls"><a href="/ar/{g}/">{label}</a>
<button id="share" data-count="share">مشاركة</button><button id="save">حفظ</button><button id="size">حجم الخط</button></div>
<h1>{title}</h1><p class="intro">{desc}</p>'''
        track = 'stories/'+key+'.1' if g == 'family' else g+'/'+key
        html += player(track)
        if data.get('overview'):
            html += '<details class="overview"><summary>في سطور</summary>'+''.join(block(b) for b in data['overview'])+'</details>'
        parts = data.get('sections') or data.get('chapters') or [data]
        if g == 'journeys':
            html += journey(data)
        words = [title, desc, *data.get('aliases', [])]
        for part in parts:
            heading = ar(part.get('title'))
            html += f'<div id="{part["id"]}">'
            if heading and heading != title:
                html += f'<h2>{heading}</h2>'
                words.append(heading)
            for b in part.get('blocks', []):
                html += block(b)
                words.append(ar(b.get('text')))
            html += '</div>'
        index.append(dict(url='/ar/'+path, label=label, title=unescape(title), text=unescape(' '.join(words))))
        html += '<button id="complete" class="primary">أتممت القراءة</button>'
        for visual in data.get('visualIds', []):
            html += f'<a class="row" href="/ar/visuals/{visual}/">{visual_titles[visual]}</a>'
        if g == 'companions':
            html += f'<a class="row" href="/ar/relations/#{key}">الصلات والأنساب وخطّ الحياة</a>'
        if i+1 < len(ids):
            html += '<h2>القراءة التالية</h2>' + link(g, ids[i+1])
        page(path, title, html+'</article>', desc, track)

from sections import build_sections
build_sections(page, load, items, groups, ar, num, citation, index, out, player, export)
(out / 'index.json').write_text(json.dumps(index, ensure_ascii=False))
# Data files are named by content so they can be cached for a year.
# The scripts are not cached, so they always fetch the current names.
(out / 'data').mkdir()
for name in ['index.json', 'questions.json', 'chapters.json']:
    url = hashed(out / name, 'data')
    (out / name).unlink()
    scripts = [out / s for s in ['app.js', 'study.js'] if f"fetch('/{name}')" in (out / s).read_text()]
    assert len(scripts) == 1, name
    scripts[0].write_text(scripts[0].read_text().replace(f"fetch('/{name}')", f"fetch('{url}')"))
# Styles and scripts come last, once the font and data names are written into them.
# Pages are not cached, so they always load the current names.
(out / 'static').mkdir()
statics = {}
for name in ['lattice.svg', 'style.css', 'app.js', 'stats.js', 'study.js', 'admin.js', 'icon.png', 'icon-small.png']:
    if name == 'style.css':
        css = (out / name).read_text()
        assert 'url(/lattice.svg)' in css
        (out / name).write_text(css.replace('url(/lattice.svg)', f"url({statics['lattice.svg']})"))
    statics[name] = hashed(out / name, 'static')
    # Pages use the cached copy. /icon.png stays for links from outside the site.
    if name != 'icon.png':
        (out / name).unlink()
for file in [*(out / 'ar').rglob('index.html'), out / '404.html']:
    html = file.read_text()
    for name, url in statics.items():
        html = html.replace(f'"/{name}"', f'"{url}"').replace(f'"{base}/{name}"', f'"{base}{url}"')
    file.write_text(html)
(out / 'sitemap.txt').write_text('\n'.join(urls))
(out / 'robots.txt').write_text(f'Sitemap: {base}/sitemap.txt\n')
print(len(urls), 'public pages', len(index), 'search entries')
