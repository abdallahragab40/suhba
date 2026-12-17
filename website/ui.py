"""Shared controls for the Arabic website."""
paths = {
    'home': 'M3 10 12 3l9 7v11h-6v-7H9v7H3Z',
    'book': 'M12 6Q7 3 2 5v14q5-2 10 1 5-3 10-1V5q-5-2-10 1v14M5 9q2-1 4 0M5 12q2-1 4 0',
    'companions': 'M3 3h18v18H3zM7 8h.2M7 12h.2M7 16h.2M11 8h6M11 12h6M11 16h6',
    'prophets': 'M12 2l2.8 7.2L22 12l-7.2 2.8L12 22l-2.8-7.2L2 12l7.2-2.8ZM19 2v4M17 4h4',
    'explore': 'M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0ZM16 8l-2 6-6 2 2-6Z',
    'route': 'M7 6a2.5 2.5 0 1 1-5 0 2.5 2.5 0 1 1 5 0ZM4.5 9v8a3.75 3.75 0 0 0 7.5 0V7a3.75 3.75 0 0 1 7.5 0v8M22 18a2.5 2.5 0 1 1-5 0 2.5 2.5 0 1 1 5 0Z',
    'review': 'M9 21v-3H5v-5H2l3-5a8 8 0 1 1 13 8v5ZM15 10a3 3 0 1 1-6 0 3 3 0 1 1 6 0ZM12 6v2M12 12v2M8 10h2M14 10h2',
    'map': 'M2 5l7-3 6 3 7-3v17l-7 3-6-3-7 3ZM9 2v17M15 5v17',
    'flag': 'M5 21V4q4-2 8 0t7 0v10q-3 2-7 0t-8 0',
    'listen': 'M3 16v-4a9 9 0 0 1 18 0v4M3 13h5v7H5q-2 0-2-2ZM21 13h-5v7h3q2 0 2-2Z',
    'check': 'M4 12l5 5L20 6',
    'settings': 'M9 3l1-2h4l1 3 2 1 3-.5 2 4-2 2v3l2 2-2 4-3-.5-2 1-1 3h-4l-1-3-2-1-3 .5-2-4 2-2v-3l-2-2 2-4 3 .5ZM16 12a4 4 0 1 1-8 0 4 4 0 1 1 8 0Z',
}


def icon(key):
    return f'<svg aria-hidden="true" viewBox="0 0 24 24"><path d="{paths[key]}"/></svg>'


def navigation(path):
    tabs = [('', 'home', 'الرئيسية'), ('seerah/', 'book', 'السيرة'),
            ('companions/', 'companions', 'الصحابة'), ('prophets/', 'prophets', 'الأنبياء'),
            ('explore/', 'explore', 'استكشف')]
    active = next((p for p, _, _ in tabs if p and path.startswith(p)), 'explore/' if path else '')
    if path == '404':
        active = None
    if path.startswith('topics/'):
        active = 'seerah/'
    links = []
    for p, glyph, label in tabs:
        state = ' aria-current="page"' if active == p else ''
        links.append(f'<a href="/ar/{p}"{state}><span>{icon(glyph)}</span>{label}</a>')
    return ''.join(links)


settings = f"""<details class="options"><summary aria-label="الإعدادات">{icon('settings')}</summary>
<div><button id="theme">الوضع الليلي</button><a href="/ar/saved/">مكتبتي</a>
<a href="/ar/plan/">خطة القراءة والتذكير</a><a href="/ar/quiz/">اختبر معلوماتك</a>
<a href="/ar/explore/videos/">الفيديوهات</a><a href="/ar/about/">عن صُحبة</a></div></details>"""


def home(tour, intro, featured, count, selections, sections, first):
    return f"""
<div class="welcome">
<div class="tour"><div class="tour-title"><h1>جولة في صُحبة</h1><button id="fold" aria-expanded="true" aria-controls="tour-film" aria-label="إخفاء الجولة">×</button></div><div id="tour-film">{tour}</div></div>
<div class="desk">
<div class="portion"><a class="kicker" href="/ar/plan/">وِرد اليوم</a>
<div id="daily" aria-live="polite"></div>
<div class="daily-actions" hidden>
<a id="read" href="{first}">{icon('book')}اقرأ</a>
<a id="hear" href="{first}#listen">{icon('listen')}استمع</a>
<button id="mark">{icon('check')}قرأته</button></div></div>
<div class="tiles">
<a id="continue" href="{first}">{icon('book')}<span>ابدأ القراءة</span></a>
<a href="/ar/journeys/">{icon('route')}رحلة اليوم</a>
<a href="/ar/review/">{icon('review')}المراجعة</a>
<a href="/ar/visuals/seerah-atlas/">{icon('map')}الخريطة</a>
</div>
<a class="start" href="/ar/journeys/start-here/">{icon('flag')}جديد هنا؟ ابدأ من هنا</a>
</div></div>
<div class="opening"><div>
<span>السيرة النبوية</span><h2>محمد رسول الله ﷺ</h2>
<p>{intro}</p>
<div class="progress"><i></i><b id="status">لم تبدأ بعد</b></div>
<div class="open-links"><a id="next" href="{first}">ابدأ السيرة</a><a href="/ar/seerah/">افتح السيرة النبوية</a></div>
</div></div>
<div class="selections">{selections}</div>
<div class="shelf"><h2>شاهد في صُحبة</h2><a href="/ar/explore/videos/">كل الفيديوهات ({count}) ←</a></div>
{featured}
<div class="extras"><a class="challenge" href="/ar/quiz/">{icon('prophets')}<span>اختبر معلوماتك<small>أسئلة جديدة في كل جولة من الأنبياء والسيرة والصحابة</small></span></a>
<div class="weekly"><h2>تقدّمك هذا الأسبوع</h2><div id="week"></div><a class="more" href="/ar/saved/">مكتبتي وسجلّ القراءة ←</a></div></div>
<div class="grid">{sections}</div>
<div class="quick"><a href="/ar/relations/">الصلات والأنساب</a><a href="/ar/events/">خط الزمن</a><a href="/ar/plan/">خطة قراءة السيرة</a></div>"""
