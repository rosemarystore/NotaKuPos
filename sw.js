const CACHE_NAME = 'notaku-pos-v0.4.1-cache';
const ASSETS = ['./','./index.html','./manifest.json','./icon.svg','./icon-192.png','./icon-512.png','./supabase-config.js','./supabase-schema.sql'];
self.addEventListener('install', event => { event.waitUntil(caches.open(CACHE_NAME).then(cache => cache.addAll(ASSETS))); self.skipWaiting(); });
self.addEventListener('activate', event => { event.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(k => k.startsWith('notaku-pos-') && k !== CACHE_NAME).map(k => caches.delete(k))))); self.clients.claim(); });
self.addEventListener('fetch', event => {
  if (event.request.method !== 'GET') return;
  const url = new URL(event.request.url);
  const isNavigation = event.request.mode === 'navigate' || event.request.destination === 'document' || url.pathname.endsWith('index.html');
  if (isNavigation) {
    event.respondWith(fetch(event.request).then(response => { if (response && response.ok) caches.open(CACHE_NAME).then(cache => cache.put(event.request, response.clone())); return response; }).catch(() => caches.match(event.request).then(cached => cached || caches.match('./index.html'))));
    return;
  }
  const isExternalStyleOrScript = url.origin !== self.location.origin && ['script','style','font'].includes(event.request.destination);
  if (isExternalStyleOrScript) {
    event.respondWith(caches.match(event.request).then(cached => cached || fetch(event.request).then(response => { if (response && (response.ok || response.type === 'opaque')) caches.open(CACHE_NAME).then(cache => cache.put(event.request, response.clone())); return response; }).catch(() => cached)));
    return;
  }
  event.respondWith(caches.match(event.request).then(cached => cached || fetch(event.request).then(response => { if (response && (response.ok || response.type === 'opaque')) caches.open(CACHE_NAME).then(cache => cache.put(event.request, response.clone())); return response; }).catch(() => cached)));
});
