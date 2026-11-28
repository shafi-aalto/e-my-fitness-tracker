MY FITNESS TRACKER — PWA FILES

Files:
- index.html: the tracker app
- manifest.webmanifest: installable app metadata
- sw.js: offline caching service worker
- icon.svg: app icon

IMPORTANT:
A Progressive Web App must be served from an HTTPS website for Chrome's
"Install app" / "Add to Home screen" functionality and service worker to work.
Opening index.html directly from Downloads (file://) will still open the tracker,
but will not enable full PWA installation/offline caching.

After hosting these files at an HTTPS address:
1. Open the website in Chrome on Android.
2. Open Chrome menu (⋮).
3. Tap "Install app" or "Add to Home screen".
4. Confirm.

The tracker currently stores entries in browser local storage. Export backups
from the app's Progress tab regularly. Clearing Chrome site data can erase them.
