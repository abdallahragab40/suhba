// Only aggregate counters leave the browser. No content IDs or query strings.
const db = 'https://suhba-251db-default-rtdb.europe-west1.firebasedatabase.app';
const fmt = n => n.toLocaleString('ar-EG');
const day = (ago=0) => {
  const date = new Intl.DateTimeFormat('sv-SE',{timeZone:'Africa/Cairo'}).format(new Date());
  const d = new Date(date+'T12:00:00Z');
  d.setUTCDate(d.getUTCDate()-ago);
  return d.toISOString().slice(0,10);
};
const area = location.pathname.split('/')[2] || 'home';
const enabled = ['suhba-ar.web.app','suhba-ar.firebaseapp.com'].includes(location.hostname)
  && area !== 'admin' && !document.querySelector('meta[name=robots]') && !navigator.webdriver && !navigator.globalPrivacyControl && navigator.doNotTrack !== '1';
const increment = {'.sv':{increment:1}};

async function update(metrics, visit=false) {
  if (!enabled) return;
  const data = {};
  if (visit) data['public/visits'] = increment;
  for (const m of metrics) data['daily/'+day()+'/'+m] = increment;
  const res = await fetch(db+'/.json',{method:'PATCH',keepalive:true,body:JSON.stringify(data)});
  if (!res.ok) throw Error('stats');
}

function count() {
  const metrics = ['page_'+area];
  let visit = true, newDay = true;
  try {
    newDay = localStorage.getItem('suhba.countedDay') !== day();
    visit = newDay || Date.now()-Number(sessionStorage.getItem('suhba.visit'))>1800000;
    sessionStorage.setItem('suhba.visit', String(Date.now()));
  } catch {}
  if (visit) {
    const device = Math.min(screen.width,screen.height)<600 ? 'phone' :
      matchMedia('(pointer: coarse)').matches ? 'tablet':'desktop';
    const host = document.referrer ? new URL(document.referrer).hostname : '';
    const source = !host || host===location.hostname ? 'direct' :
      /(^|\.)(google|bing|duckduckgo|yahoo|yandex)\./.test(host) ? 'search' :
      /(^|\.)(facebook|instagram|t|twitter|x|linkedin|whatsapp|telegram|tiktok|youtube|reddit|snapchat|wa|youtu)\./.test(host) ? 'social':'other';
    metrics.push('visits','device_'+device,'src_'+source);
  }
  if (newDay) metrics.push('visitors');
  update(metrics,visit).then(()=>{
    if (newDay) localStorage.setItem('suhba.countedDay',day());
    return refresh();
  }).catch(()=>{});
  document.addEventListener('click',e=>{
    const metric=e.target.closest('[data-count]')?.dataset.count;
    if(metric) update(['click_'+metric]).catch(()=>{});
  });
  document.querySelector('audio')?.addEventListener('play',()=>update(['click_listen']).catch(()=>{}),{once:true});
  // An ephemeral random mark lives only while the tab is visible.
  const id = crypto.randomUUID().replaceAll('-','');
  const endpoint=db+'/presence/'+id+'.json';
  function heartbeat(leave=false) {
    fetch(endpoint,leave ? {method:'DELETE',keepalive:true} :
      {method:'PUT',body:JSON.stringify({'.sv':'timestamp'})}).catch(()=>{});
  }
  addEventListener('pagehide',()=>heartbeat(true));
  document.addEventListener('visibilitychange',()=>heartbeat(document.hidden));
  setInterval(()=>{if(!document.hidden) heartbeat()},60000);
  if(!document.hidden) heartbeat();
}

async function publicStats() {
  const [visits,presence] = await Promise.all(['public/visits.json','presence.json?orderBy=%22$value%22&startAt='+(Date.now()-180000)].map(async path=>{
    const r=await fetch(db+'/'+path,{cache:'no-store'});
    if(!r.ok) throw Error('offline');
    return r.json();
  }));
  return {visits:visits||0,online:Object.keys(presence||{}).length};
}
async function refresh() {
  if(document.hidden) return;
  try {
    const {visits,online}=await publicStats();
    document.querySelectorAll('[data-total]').forEach(n=>n.textContent=fmt(visits));
    document.querySelectorAll('[data-online]').forEach(n=>n.textContent=fmt(online));
  } catch {}
}
if(enabled) count();
refresh();
setInterval(refresh,60000);
