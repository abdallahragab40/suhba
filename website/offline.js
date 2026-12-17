// Retire the previous Flutter shell without clearing readers' personal data.
self.addEventListener('install',event=>event.waitUntil(self.skipWaiting()));
self.addEventListener('activate',event=>event.waitUntil((async()=>{
  for(const key of await caches.keys()) if(/^suhba-[0-9a-f]{16}$/.test(key)) await caches.delete(key);
  await self.clients.claim();
  await self.registration.unregister();
  for(const client of await self.clients.matchAll({type:'window'})){
    const url=new URL(client.url);
    if(url.pathname==='/ar/') await client.navigate('/ar/');
  }
})()));
