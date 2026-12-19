/* Loja da Prix — Service Worker básico
   Cache do "app shell" (página, manifest e ícones) para abrir rápido e
   funcionar offline depois da primeira visita. Catálogo, capas, descrições
   e prévias de áudio vêm das fontes públicas e exigem internet. */
'use strict';

var CACHE = 'loja-da-prix-v2-grade';
var APP_SHELL = [
  './',
  './index.html',
  './manifest.json',
  './icons/icon-192.png',
  './icons/icon-512.png',
  './icons/icon-maskable-192.png',
  './icons/icon-maskable-512.png',
  './icons/apple-touch-icon.png'
];

self.addEventListener('install', function (event) {
  event.waitUntil(
    caches.open(CACHE)
      .then(function (cache) { return cache.addAll(APP_SHELL); })
      .then(function () { return self.skipWaiting(); })
  );
});

self.addEventListener('activate', function (event) {
  event.waitUntil(
    caches.keys().then(function (keys) {
      return Promise.all(keys.map(function (key) {
        return key === CACHE ? null : caches.delete(key);
      }));
    }).then(function () { return self.clients.claim(); })
  );
});

self.addEventListener('fetch', function (event) {
  var req = event.request;
  if (req.method !== 'GET') return;

  var url = new URL(req.url);

  /* Navegação: rede primeiro (página sempre atual), cache como reserva offline. */
  if (req.mode === 'navigate') {
    event.respondWith(
      fetch(req).catch(function () {
        return caches.match('./index.html');
      })
    );
    return;
  }

  /* Arquivos do próprio site: cache primeiro, rede como reserva. */
  if (url.origin === self.location.origin) {
    event.respondWith(
      caches.match(req).then(function (cached) {
        return cached || fetch(req).then(function (resp) {
          var copy = resp.clone();
          caches.open(CACHE).then(function (cache) { cache.put(req, copy); });
          return resp;
        });
      })
    );
    return;
  }

  /* Fontes externas (Apple, MusicBrainz, Wikipédia, capas, prévias):
     deixa passar direto para a rede, sem cachear áudio. */
});
