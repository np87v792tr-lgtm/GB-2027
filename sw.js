// Caches only the public page files, never your entries or photos.
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||(u.origin!==location.origin&&u.hostname!=='cdn.jsdelivr.net'))return;
e.respondWith(fetch(e.request).then(r=>{const c=r.clone();if(r.ok)caches.open('gb3').then(x=>x.put(e.request,c));return r}).catch(()=>caches.match(e.request,{ignoreSearch:true})))});
