'use strict';
const apiKey='AIzaSyDaQBKoFxIQtS06oG4GYGvRVK1Cxx3a7bU';
const authForm=$('#login');
const statusLine=$('#message');
const names={
 device_phone:'هاتف',device_desktop:'حاسوب',device_tablet:'جهاز لوحي',
 src_search:'محركات البحث',src_social:'مواقع التواصل',src_direct:'مباشر',src_other:'مواقع أخرى',
 click_apple:'App Store',click_android:'Google Play',click_share:'المشاركة',click_listen:'الاستماع',
 home:'الرئيسية',seerah:'السيرة',companions:'الصحابة',prophets:'الأنبياء',journeys:'الرحلات',
 family:'الصغار',stories:'القصص',topics:'من هديه',saved:'مكتبتي',search:'البحث',quiz:'الاختبار',
 relations:'الصلات والأنساب',events:'الأحداث',places:'الأماكن',visuals:'الرسوم',review:'المراجعة',
 settings:'الإعدادات',plan:'خطة القراءة',sources:'المصادر',glossary:'المعجم',explore:'استكشف',visit:'الزيارة',history:'السجل',about:'عن صحبة'
};
let daily={}, token=sessionStorage.getItem('suhba.owner');
function logout(){
 token=null;daily={};sessionStorage.removeItem('suhba.owner');
 location.replace('/ar/admin/');
}
async function auth(action,data){
 const res=await fetch('https://identitytoolkit.googleapis.com/v1/accounts:'+action+'?key='+apiKey,{
   method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(data)
 });
 if(!res.ok)throw Error();
 return res.json();
}
$('#resetPassword').onclick=async()=>{
 const email=authForm.elements.email;
 if(!email.reportValidity())return;
 statusLine.textContent='جارٍ الطلب…';
 try{
   await auth('sendOobCode',{requestType:'PASSWORD_RESET',email:email.value.trim()});
   statusLine.textContent='راجع بريدك واتبع رابط تعيين كلمة المرور.';
 }catch{statusLine.textContent='تعذّر إرسال الرابط. تأكد من البريد وحاول لاحقًا.'}
};
authForm.onsubmit=async e=>{
 e.preventDefault();
 statusLine.textContent='جارٍ تسجيل الدخول…';
 try{
   const data=await auth('signInWithPassword',{...Object.fromEntries(new FormData(authForm)),returnSecureToken:true});
   authForm.reset();token=data.idToken;
   await loadDashboard();
 }catch{statusLine.textContent='تعذّر تسجيل الدخول. تأكد من البريد وكلمة المرور.'}
};
async function loadDashboard(){
 try{
   const res=await fetch(db+'/daily.json?auth='+encodeURIComponent(token),{cache:'no-store'});
   if(!res.ok){
     if(res.status===401||res.status===403){
        sessionStorage.removeItem('suhba.owner');token=null;
        $('#dashboard').hidden=true;$('#auth').hidden=false;
        statusLine.textContent='انتهت الجلسة أو الحساب غير مخوّل. سجّل الدخول بحساب المالك.';return;
     }
     throw Error();
   }
   daily=(await res.json())||{};
   sessionStorage.setItem('suhba.owner',token);
   $('#auth').hidden=true;$('#dashboard').hidden=false;
   statusLine.textContent='';render();refresh();
 }catch{statusLine.textContent='تعذّر تحديث الأرقام. تحقّق من الاتصال وحاول مرة أخرى.'}
}
function render(){
 const range=Number($('#range').value);
 const rows=Array.from({length:range*2},(_,i)=>({date:day(i),...daily[day(i)]}));
 const current=rows.slice(0,range);
 const sum=arr=>arr.reduce((n,row)=>n+(row.visits||0),0);
 const total=sum(current),before=sum(rows.slice(range));
 $('#today').textContent=fmt(rows[0].visits||0);
 $('#yesterday').textContent=fmt(rows[1].visits||0);
 $('#visitors').textContent=fmt(rows[0].visitors||0);
 $('#sum').textContent='زيارات الفترة '+fmt(total);
 $('#delta').textContent=before?'التغيّر عن الفترة السابقة '+fmt(Math.round(100*(total-before)/before))+'٪':'لا توجد زيارات مسجّلة في الفترة السابقة.';
 const max=Math.max(1,...current.map(r=>r.visits||0));
 $('#graph').replaceChildren();$('#days').replaceChildren();
 for(const row of current){
   const bar=document.createElement('div');
   bar.style.height=Math.max(1,(row.visits||0)*100/max)+'%';
   bar.title=row.date+' — '+fmt(row.visits||0);
   if(range===7)bar.dataset.value=fmt(row.visits||0);
   $('#graph').append(bar);
   const tr=document.createElement('tr');
   for(const value of [row.date,fmt(row.visits||0),fmt(row.visitors||0)]){
     const td=document.createElement('td');td.textContent=value;tr.append(td);
   }
   $('#days').append(tr);
 }
 $('#groups').replaceChildren();
 for(const [prefix,label] of Object.entries({device_:'الأجهزة',src_:'مصادر الزيارات',page_:'مشاهدات الأقسام',click_:'النقرات'})){
   const totals={};
   for(const row of current)for(const [k,v] of Object.entries(row)){
     if(k.startsWith(prefix))totals[k]=(totals[k]||0)+v;
   }
   const box=document.createElement('section'),title=document.createElement('h2');
   title.textContent=label;box.append(title);
   if(!Object.keys(totals).length)box.append('لا توجد بيانات بعد.');
   for(const [k,v] of Object.entries(totals).sort((a,b)=>b[1]-a[1])){
     const line=document.createElement('p');line.textContent=(names[k]||names[k.slice(prefix.length)]||k)+' — '+fmt(v);box.append(line);
   }
   $('#groups').append(box);
 }
}
$('#range').onchange=render;$('#reload').onclick=loadDashboard;$('#logout').onclick=logout;
if(token)loadDashboard();
