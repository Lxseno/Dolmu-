const C="dolmus-v1",F=["./","index.html","three.min.js","manifest.json","icon-180.png","icon-512.png"];
self.oninstall=e=>e.waitUntil(caches.open(C).then(c=>c.addAll(F)));
self.onfetch=e=>e.respondWith(caches.match(e.request).then(r=>r||fetch(e.request)));
