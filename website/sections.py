"""Generate the discovery, practice and personal reading pages."""
import json
from html import unescape


def build_sections(page, load, items, groups, ar, num, citation, index, out, player, export):
    def write(path, title, html):
        page(path + '/', title, f'<article><h1>{title}</h1>{html}</article>')

    def row(path, label):
        return f'<a class="row" href="/ar/{path}">{label}</a>'

    def refs(entry):
        text = '، '.join(dict.fromkeys(citation(c) for c in entry.get('citations', [])))
        return f'<small>{text}</small>' if text else ''

    def date(d):
        if 'gregorianYear' in d:
            end = d.get('gregorianYearEnd')
            return num(d['gregorianYear']) + (' إلى '+num(end) if end else '') + ' م'
        return num(d['hijriYear']) + (' قبل الهجرة' if d.get('era') == 'beforeHijra' else ' هـ') if d.get('hijriYear') else ''

    def wrap(tag, text):
        return f'<{tag}>{text}</{tag}>' if text else ''

    def timeline(entries):
        return '<div class="line">' + ''.join(
            f'<div>{wrap("small", date(e.get("date", {})))}<b>{ar(e.get("title") or e.get("label") or e.get("name"))}</b>'
            f'{wrap("p", ar(e.get("text") or e.get("summary") or e.get("note")))}{refs(e)}</div>'
            for e in entries) + '</div>'

    def person(p):
        name = ar(p['displayName'])
        for g in ['companions', 'prophets']:
            key = p.get('companionId') or p.get('personId')
            if (g, key) in items:
                return f'<a href="/ar/{g}/{key}/">{name}</a>'
        return name

    links = [
        ('explore/videos/', 'فيديوهات صُحبة'), ('quiz/', 'اختبر معلوماتك'), ('saved/', 'مكتبتي'),
        ('journeys/', 'رحلات القراءة'), ('stories/', 'قصص الصحابة'), ('family/', 'قصص للصغار'),
        ('topics/', 'من هديه ﷺ'), ('events/', 'الأحداث على خط الزمن'), ('places/', 'أطلس الأماكن'),
        ('visit/', 'زيارة مكة والمدينة'), ('relations/', 'الصلات والأنساب'), ('visuals/', 'الرسوم التوضيحية'),
        ('glossary/', 'معجم الألفاظ'), ('sources/', 'دليل المصادر'), ('review/', 'مراجعة الأسئلة'),
        ('plan/', 'خطة القراءة والتذكير')]
    write('explore', 'استكشف', '<div class="discover">'+''.join(row(*pair) for pair in links)+'</div>')
    write('sources', 'دليل المصادر', ''.join(
        f'<h2>{ar(s["title"])}</h2>{ar(s.get("author"))}' for s in load('sources')['sources']))
    places = {p['id']:p for p in load('places')['places']}
    events = {e['id']:e for e in load('events')['events']}
    visuals = load('visuals')['visuals']
    for g, collection, title in [('events',events,'الأحداث'), ('places',places,'الأماكن')]:
        for k,v in collection.items():
            index.append(dict(url=f'/ar/{g}/#{k}', label=title, title=unescape(ar(v['name'])),text=unescape(ar(v['name'])+' '+ar(v['summary']))))

    sequence = next(v['eventIds'] for v in visuals if v['id']=='seerah-timeline')
    write('events','الأحداث على خط الزمن',''.join(
        f'<div id="{k}">{timeline([events[k]])}</div>' for k in sequence))
    def place(k):
        p = places[k]
        return f'<div id="{k}"><h2>{ar(p["name"])}</h2><p>{ar(p["summary"])}</p>{ar(p.get("contemporaryNote"))}{refs(p)}</div>'

    def atlas(ids):
        coords = [places[k]['location'] for k in ids]
        def axis(key):
            vals=[p[key] for p in coords]
            return [10+80*(v-min(vals))/(max(vals)-min(vals) or 1) for v in vals]
        pins = ''.join(f'<a href="/ar/places/#{k}" title="{ar(places[k]["name"])}" style="left:{x:.2f}%;top:{100-y:.2f}%">{num(i)}</a>'
                       for i,(k,x,y) in enumerate(zip(ids,axis('lon'),axis('lat')),1))
        legend = ''.join(f'<a href="/ar/places/#{k}">{num(i)}. {ar(places[k]["name"])}</a>' for i,k in enumerate(ids,1))
        return f'<div class="atlas">{pins}</div><small>رسم تقريبي للمواقع، الشمال إلى أعلى. اختر موقعًا لقراءة نبذته.</small><div class="quick">{legend}</div>'

    maps = ''.join(row('visuals/'+v['id']+'/', ar(v['title'])) for v in visuals if v['type']=='map')
    write('places','أطلس الأماكن',maps + ''.join(place(k) for k in places))
    write('visit','زيارة مكة والمدينة',''.join(place(k) for k in ['makkah','ghar-hira','ghar-thawr','madinah','quba','uhud'] if k in places))
    kinds={'mother':'الأم','father':'الأب','child':'الأبناء','spouse':'الزواج','brotherhood':'المؤاخاة',
           'sibling':'الإخوة','relative':'القرابة','companion':'الصحبة'}
    relations = '<input type="search" id="filter" placeholder="ابحث بالاسم أو الصلة" aria-label="بحث في الصلات">'
    for k in groups['companions'][1]:
        title, _, data = items['companions', k]
        rows = ''.join(f'<p>{kinds[r["type"]]} — {person(r["person"])}{refs(r)}</p>' for r in data['relations'])
        relations += f'<div class="family" id="{k}">'+row('companions/'+k+'/',title)+rows
        if data['timeline']:
            relations += '<details><summary>خط الحياة</summary>'+timeline(data['timeline'])+'</details>'
        relations+='</div>'
    write('relations','الصلات والأنساب',relations)
    write('visuals','الرسوم التوضيحية',''.join(row('visuals/'+v['id']+'/',ar(v['title'])) for v in visuals))
    for v in visuals:
        body = f'<p>{ar(v["takeaway"])}</p>'
        if v['type']=='map':
            body += atlas(v['placeIds'])
            for r in v['route']:
                body+=f'<p>{ar(places[r["from"]]["name"])} ← {ar(places[r["to"]]["name"])}</p>'+refs(r)
        elif v['type']=='relationships':
            for edge in v['edges']:
                body += f'<div class="edge">{person(edge["from"])} <small>{kinds[edge["type"]]}</small> {person(edge["to"])}</div>'+refs(edge)
        elif v['type']=='timeline':
            body += timeline(items['companions',v['companionId']][2]['timeline'] if v.get('companionId') else [events[k] for k in v['eventIds']])
        else:
            body += timeline(v['bands'] or v['steps'] or v['callouts'])
        body += ''.join(f'<small>{ar(note)}</small>' for note in v['notes'])
        write('visuals/'+v['id'], ar(v['title']), body+row('visuals/','كل الرسوم'))

    questions = json.loads((export / 'questions.json').read_text())
    for k in groups['journeys'][1]:
        journey = items['journeys',k][2]
        for step in journey['steps']:
            for q in step.get('questions',[]):
                questions.append(dict(id=q['id'], group=ar(journey['title']), prompt=q['prompt']['ar'],
                                      options=[x['ar'] for x in [q['answer'],*q['wrong']]], evidence=q.get('evidence',{}).get('ar','')))
    (out/'questions.json').write_text(json.dumps(questions,ensure_ascii=False))
    minutes = {c['id']:max(1,(c['wordCount']+129)//130) for c in load('seerah/index')['chapters']}
    (out/'chapters.json').write_text(json.dumps([dict(minutes=minutes[k],title=unescape(items['seerah',k][0]),url='/ar/seerah/'+k+'/')
        for k in groups['seerah'][1]],ensure_ascii=False))
    write('quiz','اختبر معلوماتك','<div id="round"></div>'+row('review/','مراجعة الأسئلة السابقة'))
    write('review','المراجعة','<div id="review"></div>'+row('quiz/','جولة جديدة'))
    write('plan','خطة قراءة السيرة','''<label>عدد الفصول يوميًا <select id="pace"><option value="1">١</option><option value="2">٢</option><option value="3">٣</option></select></label>
    <div id="daily"></div><div id="schedule"></div>
    <h2>تذكير القراءة</h2><label>وقت التذكير<input type="time" id="time" value="21:00"></label>
    <button class="primary" id="alarm">تنزيل تذكير يومي للتقويم</button><small>افتح الملف في تطبيق التقويم لتفعيل التذكير أو تعديله.</small>''')
    write('about','عن صُحبة',player('app/overview')+'''<p>يضم الموقع السيرة النبوية وقصص الأنبياء والصحابة من محتوى تطبيق صُحبة. افتح المصادر تحت الفقرات للاطّلاع على المراجع.</p>
    <h2>بياناتك على الموقع</h2><p>تُحفظ اختياراتك ونتائجك في متصفحك. نحصي الزيارات والأقسام والأجهزة ومصادر الزيارة ونقرات الروابط في صورة أعداد مجمعة، ونستخدم تاريخ آخر زيارة محليًا لتقدير عدد الزوّار في اليوم. يُستخدم رمز عشوائي مؤقت لكل صفحة نشطة لتقدير المتصلين، ولا نرسل كلمات البحث أو سجلّ قراءتك إلى لوحة الإدارة.</p>''')
