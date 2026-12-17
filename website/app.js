window.addEventListener('pageshow', event => {
  if (event.persisted) location.reload();
});
const $ = selector => document.querySelector(selector);
const root = document.documentElement;
const key = 'suhba.web';
let prefs = {};
try { prefs = JSON.parse(localStorage.getItem(key)) || {}; } catch {}
function save() {
  try { localStorage.setItem(key, JSON.stringify(prefs)); }
  catch { $('#save')?.setAttribute('title', 'التخزين غير متاح في المتصفح'); }
}

root.classList.toggle('dark', !!prefs.dark);
const menu=$('.options');
document.addEventListener('click',e=>{if(!menu.contains(e.target))menu.open=false});
document.addEventListener('keydown',e=>{if(e.key==='Escape' && menu.open){menu.open=false;menu.querySelector('summary').focus()}});
$('#theme').setAttribute('aria-pressed',!!prefs.dark);
$('#theme').onclick = () => {
  $('#theme').setAttribute('aria-pressed',!prefs.dark);
  prefs.dark = root.classList.toggle('dark');
  save();
};

const bookmarks = prefs.bookmarks ||= {};
const url = location.pathname;
if ($('#save')) {
  const name = $('h1').textContent;
  const update = () => {
    $('#save').textContent = bookmarks[url] ? 'إلغاء الحفظ' : 'حفظ';
    $('#save').setAttribute('aria-pressed', !!bookmarks[url]);
    root.style.setProperty('--size', prefs.size ? prefs.size + 'px' : '');
  };
  update();
  $('#save').onclick = () => {
    if (bookmarks[url]) delete bookmarks[url];
    else bookmarks[url] = name;
    save();
    update();
  };
  $('#size').onclick = () => {
    prefs.size = ({24:28,28:18,18:21})[prefs.size] || 24;
    save();
    update();
  };
  const positions = prefs.positions ||= {};
  if (location.hash === '#resume' && positions[url]) {
    document.fonts.ready.then(() => window.scrollTo(0, positions[url]));
  }
  prefs.last = { url, name };
  save();
  window.addEventListener('pagehide', () => {
    positions[url] = scrollY;
    save();
  });
}

function makeLink(href, text) {
  const a = document.createElement('a');
  a.className = 'row';
  a.href = href;
  a.textContent = text;
  return a;
}
if ($('#fold')) {
  const button=$('#fold');
  button.onclick=()=>{
    const hidden=$('#tour-film').hidden=!$('#tour-film').hidden;
    button.setAttribute('aria-expanded',!hidden);
    button.setAttribute('aria-label',hidden?'عرض الجولة':'إخفاء الجولة');
    button.textContent=hidden?'+':'×';
  };
}
if ($('#saved')) {
  for (const [path, name] of Object.entries(bookmarks).reverse()) {
    $('#saved').append(makeLink(path + '#resume', name));
  }
  if (!$('#saved').children.length) $('#saved').textContent = 'اضغط على «حفظ» في صفحة القراءة لتجدها هنا.';
}

function normalize(text) {
  return text.normalize('NFKD').replace(/[\p{M}ـ]/gu, '').replace(/ى/g, 'ي').replace(/ة/g, 'ه').replace(/\s+/g, ' ').trim();
}
async function search() {
  const input = $('input');
  const results = $('#results');
  results.textContent = 'جارٍ تحميل المكتبة…';
  const response = await fetch('/index.json');
  const entries = await response.json();
  for (const item of entries) item.words = normalize(item.text);
  input.oninput = () => {
    const query = normalize(input.value);
    results.replaceChildren();
    if (!query) return;
    const hits = entries.filter(e => e.words.includes(query))
      .sort((a,b) => a.words.indexOf(query) - b.words.indexOf(query));
    results.textContent = hits.length ? 'عدد النتائج ' + hits.length.toLocaleString('ar-EG') : 'لا توجد نتائج. جرّب كلمة أخرى.';
    for (const entry of hits) results.append(makeLink(entry.url, entry.title + '، ' + entry.label));
  };
  input.oninput();
}
if ($('#results')) search().catch(() => { $('#results').textContent = 'تعذّر تحميل المكتبة. أعد تحميل الصفحة.'; });

for (const button of document.querySelectorAll('[data-right]')) {
  button.onclick = () => {
    const group = button.closest('fieldset');
    const correct = button.dataset.right === '1';
    group.querySelector('div').textContent = correct ? 'إجابة صحيحة' : 'حاول مرة أخرى';
    group.querySelector('small').hidden = !correct;
    button.disabled = true;
    if (correct) {
      group.querySelectorAll('button').forEach(b => b.disabled = true);
      button.textContent += ' ✓';
    }
  };
}
