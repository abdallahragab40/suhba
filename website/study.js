'use strict';
const done=prefs.done ||= {};
const attempts=prefs.attempts ||= {};
const steps=prefs.steps ||= {};
const historyList=prefs.readings ||= {};
function toggle(button,store,id,label) {
  const update = () => {
    button.textContent=store[id]?'✓ '+label:label;
    button.setAttribute('aria-pressed',Boolean(store[id]));
  };
  update();
  button.onclick=()=>{
    if(store[id]) delete store[id];
    else store[id]=day();
    save();update();
  };
}
if($('#complete')) {
  historyList[url]={title:$('h1').textContent,at:Date.now()};
  save();
  toggle($('#complete'),done,url,'أتممت القراءة');
  $('#share').onclick=async()=>{
    try {
      if(navigator.share) await navigator.share({title:document.title,url:location.href});
      else {await navigator.clipboard.writeText(location.href);$('#share').textContent='نُسخ الرابط'}
    }catch(e){if(e.name!=='AbortError')prompt('رابط القراءة',location.href)}
  };
}
for(const b of document.querySelectorAll('[data-step]'))toggle(b,steps,b.dataset.step,b.textContent);
if($('#filter')) $('#filter').oninput=e=>{
  for(const el of document.querySelectorAll('.family')) el.hidden=!normalize(el.textContent).includes(normalize(e.target.value));
};
const audio=$('audio');
if(audio){
 const times=prefs.times ||= {};
 audio.addEventListener('loadedmetadata',()=>{if(times[url] && times[url]<audio.duration) audio.currentTime=times[url]});
 const remember=()=>{times[url]=audio.ended?0:audio.currentTime;save()};
 audio.addEventListener('pause',remember);
 audio.addEventListener('ended',remember);
 addEventListener('pagehide',()=>{if(audio.readyState)remember()});
}
function renderWeek(){
  const dates=Object.values(done);
  const week=Array.from({length:7},(_,i)=>day(6-i));
  const count=dates.filter(d=>week.includes(d)).length;
  $('#week').textContent='قراءات مكتملة خلال آخر ٧ أيام — '+fmt(count);
  const dots=document.createElement('div');dots.className='week';
  for(const d of week){
    const dot=document.createElement('span');dot.title=d;
    dot.textContent=new Date(d).toLocaleDateString('ar-EG',{weekday:'short'});
    if(dates.includes(d))dot.className='active';
    dots.append(dot);
  }
  $('#week').append(dots);
}
if($('#week'))renderWeek();
if($('#saved')){
  const box=$('#saved').parentElement;
  const h=document.createElement('h2');h.textContent='سجلّ القراءة';box.append(h);
  for(const [path,v] of Object.entries(historyList).sort((a,b)=>b[1].at-a[1].at)){
    box.append(makeLink(path+'#resume',(done[path]?'✓ ':'')+v.title));
  }
  if(!Object.keys(historyList).length) box.append('ستظهر هنا آخر قراءاتك.');
  for(const [path,label] of [['plan','خطة القراءة والتذكير'],['journeys','رحلات القراءة'],['review','المراجعة']])box.append(makeLink('/ar/'+path+'/',label));
  const exportBtn=document.createElement('button');exportBtn.textContent='تصدير بيانات الموقع';
  exportBtn.onclick=()=>download('suhba.json','application/json',JSON.stringify(prefs));
  const label=document.createElement('label');label.textContent='استعادة من ملف الموقع';
  const input=document.createElement('input');input.type='file';input.accept='.json';label.append(input);
  input.onchange=async()=>{
    const file=input.files[0];if(!file)return;
    try{
      if(file.size>3000000)throw Error();
      const data=JSON.parse(await file.text());
      if(!data?.bookmarks || !data.readings || !data.done)throw Error();
      for(const field of ['bookmarks','readings','done','times','positions']){
        if(Object.keys(data[field]||{}).some(k=>!/^\/ar\/[a-z0-9/-]+$/.test(k)))throw Error();
      }
      if(data.last && !/^\/ar\/[a-z0-9/-]+$/.test(data.last.url))throw Error();
      if(confirm('استبدال بيانات القراءة في هذا المتصفح بالنسخة المستوردة؟')){
        localStorage.setItem(key,JSON.stringify(data));location.reload();
      }
    }catch{alert('تعذّر قراءة النسخة الاحتياطية. اختر ملفًا صدّرته من موقع صُحبة.')}
  };
  const clear=document.createElement('button');clear.textContent='مسح بياناتي';
  clear.onclick=()=>{if(confirm('مسح المحفوظات والتقدّم والإعدادات في هذا المتصفح؟')){localStorage.removeItem(key);location.reload()}};
  box.append(exportBtn,clear,label);
}
function download(name,type,data){
 const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([data],{type}));a.download=name;a.click();
 setTimeout(()=>URL.revokeObjectURL(a.href),60000);
}
async function plan(){
  const chapters=await fetch('/chapters.json').then(r=>r.json());
  const pace=$('#pace');
  function render(){
    const pending=chapters.filter(c=>!done[c.url]);
    const current=pending.slice(0,prefs.pace||1);
    $('#daily').replaceChildren();
    for(const c of current){
      $('#daily').append(makeLink(c.url,c.title));
    }
    if(!pace){
      const c=current[0];
      const finished=chapters.length-pending.length;
      $('.daily-actions').hidden=!c;
      $('#status').textContent=finished?fmt(finished)+' من '+fmt(chapters.length)+' فصلًا':'لم تبدأ بعد';
      $('.progress i').style.setProperty('--value',100*finished/chapters.length+'%');
      $('#next').href=(c||chapters[0]).url;
      $('#next').textContent=!c?'أعد قراءة السيرة':finished?'تابع: '+c.title:'ابدأ السيرة';
      const last=prefs.last;
      if(last?.url?.startsWith('/ar/') && !done[last.url]){
        $('#continue').href=last.url+'#resume';
        $('#continue span').textContent='تابع القراءة';
        $('#continue').title=last.name;
      }else{
        $('#continue').href=$('#next').href;
        $('#continue span').textContent='ابدأ القراءة';
      }
      if(c){
        const info=document.createElement('small');
        info.textContent='السيرة النبوية، الفصل '+fmt(finished+1)+' من '+fmt(chapters.length)+'، '+fmt(c.minutes)+(c.minutes>10?' دقيقة قراءة':' دقائق قراءة');
        $('#daily .row').after(info);
        $('#read').href=c.url;
        $('#hear').href=c.url+'#listen';
        $('#mark').onclick=()=>{
          done[c.url]=day();
          historyList[c.url]={title:c.title,at:Date.now()};
          save();renderWeek();render();
        };
      }
    }
    if(!pending.length)$('#daily').textContent='أتممت قراءة السيرة النبوية';
    if(!pace)return;
    $('#schedule').replaceChildren();
    let n=0;
    for(const c of chapters){
      const label=done[c.url]?'✓':'اليوم '+fmt(Math.floor(n++/(prefs.pace||1))+1);
      $('#schedule').append(makeLink(c.url,label+' — '+c.title));
    }
  }
  if(pace){
    pace.value=prefs.pace||1;
    pace.onchange=()=>{prefs.pace=Number(pace.value);save();render()};
    $('#alarm').onclick=()=>{
      if(!$('#time').value)return;
      const now=new Date();
      const local=new Date(now.getTime()-now.getTimezoneOffset()*60000);
      const stamp=d=>d.toISOString().split('.')[0].replace(/[-:]/g,'');
      const time=$('#time').value.replace(':','')+'00';
      if(stamp(local).slice(-6)>=time)local.setUTCDate(local.getUTCDate()+1);
      download('suhba.ics','text/calendar',['BEGIN:VCALENDAR','VERSION:2.0','PRODID:-//Suhba//AR','BEGIN:VEVENT','UID:daily@suhba-ar.web.app','DTSTAMP:'+stamp(now)+'Z','DTSTART:'+stamp(local).slice(0,9)+time,'DURATION:PT10M','RRULE:FREQ=DAILY','SUMMARY:ورد القراءة في صُحبة','URL:https://suhba-ar.web.app/ar/','BEGIN:VALARM','ACTION:DISPLAY','DESCRIPTION:ورد القراءة','TRIGGER:PT0S','END:VALARM','END:VEVENT','END:VCALENDAR',''].join('\r\n'));
    };
  }
  render();
}
if($('#daily'))plan().catch(()=>$('#daily').textContent='تعذّر تحميل الخطة.');
function shuffle(arr){
  const a=[...arr];
  for(let i=a.length-1;i>0;i--){
    const j=Math.floor(Math.random()*(i+1));[a[i],a[j]]=[a[j],a[i]];
  }
  return a;
}
async function quiz(){
  const all=await fetch('/questions.json').then(r=>r.json());
  const box=$('#round')||$('#review');
  function button(label,handler){
    const b=document.createElement('button');b.textContent=label;b.onclick=handler;box.append(b);return b;
  }
  const best=prefs.best ||= {};
  function start(set,mode='المراجعة'){
    const list=shuffle(set).slice(0,10);
    let i=0,score=0;
    function next(){
      box.replaceChildren();
      if(i===list.length){
        best[mode]=Math.max(score,best[mode]||0);
        save();
        box.textContent='نتيجتك '+fmt(score)+' من '+fmt(i)+'، أفضل نتيجة '+fmt(best[mode])+' ';
        button('جولة أخرى',()=>start(set,mode));return;
      }
      const q=list[i++];
      const h=document.createElement('h2');h.textContent=q.prompt;
      box.append(fmt(i)+' من '+fmt(list.length),h);
      for(const answer of shuffle(q.options))button(answer,()=>{
        const correct=answer===q.options[0];attempts[q.id]=correct;save();
        if(correct)score++;
        for(const b of box.querySelectorAll('button')){
          b.disabled=true;if(b.textContent===q.options[0])b.className='primary';
        }
        const note=document.createElement('p');note.setAttribute('role','status');
        note.textContent=(correct?'إجابة صحيحة. ':'الإجابة الصحيحة هي '+q.options[0]+'. ')+q.evidence;
        box.append(note);
        button(i===list.length?'عرض النتيجة':'السؤال التالي',next);
      });
    }
    next();
  }
  if($('#review')){
    const wrong=all.filter(q=>attempts[q.id]===false);
    box.textContent='إجابات صحيحة '+fmt(all.filter(q=>attempts[q.id]).length)+'، أسئلة للمراجعة '+fmt(wrong.length)+' ';
    if(wrong.length)button('راجع أخطاءك',()=>start(wrong));
    for(const q of wrong){const p=document.createElement('p');p.textContent=q.prompt;box.append(p)}
  }else{
    const modes=['الصحابة','السيرة النبوية','الأنبياء'];
    button('جولة متنوعة',()=>start(all.filter(q=>modes.includes(q.group)),'متنوعة')).className='primary';
    for(const g of new Set(all.map(q=>q.group)))button(g,()=>start(all.filter(q=>q.group===g),g));
  }
}
if($('#round')||$('#review'))quiz().catch(()=>($('#round')||$('#review')).textContent='تعذّر تحميل الأسئلة.');

// Rotate the two reading suggestions at midnight in Cairo.
for(const feature of document.querySelectorAll('[data-feature]')){
  const cards=feature.querySelector('template').content.children;
  const slot=feature.querySelector('[aria-live]');
  const today=Math.floor(Date.parse(day())/86400000)%cards.length;
  let at=today;
  function show(){
    const card=cards[at].cloneNode(true);
    if(at!==today)card.querySelector('small').textContent=feature.dataset.feature==='companions'?'من سير الصحابة':'من قصص الأنبياء';
    slot.replaceChildren(card);
  }
  for(const button of feature.querySelectorAll('[data-turn]')){
    button.onclick=()=>{
      at=(at+Number(button.dataset.turn)+cards.length)%cards.length;
      show();
    };
  }
  show();
}
if($('#category')){
  const select=$('#category');
  const chips=document.createElement('div');
  chips.className='chips';
  for(const option of select.options){
    const chip=document.createElement('button');
    chip.textContent=option.text;
    chip.setAttribute('aria-pressed',option.selected);
    chip.onclick=()=>{select.value=option.value;select.dispatchEvent(new Event('change'))};
    chips.append(chip);
  }
  select.tabIndex=-1;
  select.parentElement.setAttribute('aria-hidden','true');
  chips.setAttribute('role','group');
  chips.setAttribute('aria-label','تصفية حسب الفئة');
  select.parentElement.after(chips);
  const category=new URLSearchParams(location.search).get('category');
  if(category && Array.from(select.options).some(o=>o.value===category))select.value=category;
  function applyFilter(){
    const filtered=Boolean(select.value);
    $('.people').classList.toggle('filtered',filtered);
    for(const heading of document.querySelectorAll('.group-label'))heading.hidden=filtered;
    const active=chips.children[select.selectedIndex];
    if(chips.clientWidth)chips.scrollLeft+=active.getBoundingClientRect().left-chips.getBoundingClientRect().left-(chips.clientWidth-active.clientWidth)/2;
    Array.from(chips.children).forEach((chip,i)=>chip.setAttribute('aria-pressed',i===select.selectedIndex));
    for(const el of document.querySelectorAll('[data-tags]')){
      el.hidden=filtered && !el.dataset.tags.split(' ').includes(select.value);
    }
  }
  select.onchange=()=>{
    const page=new URL(location.href);
    if(select.value)page.searchParams.set('category',select.value);
    else page.searchParams.delete('category');
    history.replaceState(null,'',page);
    applyFilter();
  };
  applyFilter();
}
const film=$('.film');
if(film){
  const frames=JSON.parse(film.dataset.frames);
  const picture=film.querySelector('img');
  let at=0;
  const buttons=film.querySelectorAll('[data-skip]');
  function showFrame(){
    const index=Math.max(0,frames.findLastIndex(f=>f.start<=audio.currentTime));
    if(index!==at){
      at=index;picture.src=frames[index].image;
    }
    buttons[0].disabled=at===0&&audio.currentTime<1;
    buttons[1].disabled=at===frames.length-1;
  }
  for(const b of buttons)b.onclick=()=>{
    stopMovie();
    const target=Math.max(0,Math.min(at+Number(b.dataset.skip),frames.length-1));
    audio.currentTime=frames[target].start;
    showFrame();
  };
  for(const event of ['timeupdate','seeked','loadedmetadata']) audio.addEventListener(event,showFrame);
  showFrame();
  const full=$('#screen');
  if(!document.fullscreenEnabled)full.hidden=true;
  full.onclick=()=>{
    if(document.fullscreenElement)return document.exitFullscreen();
    if(activeMovie)return expandMovie(activeMovie.video);
    return film.requestFullscreen();
  };
  document.addEventListener('fullscreenchange',()=>{full.textContent=document.fullscreenElement?'خروج':'ملء الشاشة'});
}

// Only one movie is attached. The original poster stays in its own slot.
let activeMovie=null;
function stopMovie(restoreFocus=false){
  if(!activeMovie)return;
  const {trigger,video,expand,dismiss}=activeMovie;
  activeMovie=null;
  video.pause();
  video.removeAttribute('src');
  video.load();
  video.remove();
  expand.remove();
  dismiss.remove();
  trigger.hidden=false;
  if(restoreFocus)trigger.focus({preventScroll:true});
}
async function expandMovie(video){
  try{
    if(document.fullscreenEnabled && video.requestFullscreen)await video.requestFullscreen();
    else if(video.webkitEnterFullscreen)video.webkitEnterFullscreen();
    else await video.webkitRequestFullscreen();
  }catch{
    // The browser may deny fullscreen. Leave the native player usable.
    video.controls=true;
  }
}
function movieControl(name,label,path){
  const button=document.createElement('button');
  button.type='button';
  button.className='video-tool '+name;
  button.title=label;
  button.setAttribute('aria-label',label);
  button.innerHTML='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="'+path+'"/></svg>';
  return button;
}
audio?.addEventListener('play',()=>stopMovie());
$('#fold')?.addEventListener('click',()=>{
  if($('#tour-film').contains(activeMovie?.video))stopMovie();
});
document.addEventListener('click',event=>{
  const trigger=event.target.closest('[data-video]');
  if(!trigger)return;
  stopMovie();
  audio?.pause();
  const slot=trigger.closest('.video-slot');
  const video=document.createElement('video');
  video.controls=true;
  video.playsInline=true;
  video.preload='none';
  video.setAttribute('aria-label',trigger.dataset.title);
  video.poster=trigger.querySelector('img').src;
  video.src=trigger.dataset.video;
  const expand=movieControl('expand','تكبير الفيديو لملء الشاشة','M9 4H4v5M15 4h5v5M4 15v5h5M20 15v5h-5');
  const dismiss=movieControl('dismiss','إغلاق الفيديو','M6 6l12 12M18 6 6 18');
  expand.hidden=!(document.fullscreenEnabled || video.webkitEnterFullscreen || video.webkitRequestFullscreen);
  expand.onclick=()=>expandMovie(video);
  dismiss.onclick=()=>stopMovie(true);
  activeMovie={trigger,video,expand,dismiss};
  trigger.hidden=true;
  slot.append(video,expand,dismiss);
  if(event.detail===0)video.focus({preventScroll:true});
  video.play().catch(()=>{ /* The native play button can retry. */ });
});
