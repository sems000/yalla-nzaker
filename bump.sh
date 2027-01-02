#!/bin/sh
# Cache-bust every asset reference on deploy: GitHub Pages caches assets for a long time.
# One timestamp for every file the app loads plus version.txt, which the page compares
# against BUILD in v2.js: if the two ever drift apart a phone keeps the old bundle.
V=$(date +%Y%m%d%H%M)
sed -i -E "s/(\.\/(app|viewer)\.js)\?v=[A-Za-z0-9]+/\1?v=$V/g; s/(\.\/style\.css)(\?v=[A-Za-z0-9]+)?/\1?v=$V/g; s/(\.\/redesign\.css)(\?v=[A-Za-z0-9]+)?/\1?v=$V/g" index.html
sed -i -E "s/(\.\/(v2|viewer|config)\.js)\?v=[A-Za-z0-9]+/\1?v=$V/g; s/(\.\/v2\.css)\?v=[A-Za-z0-9]+/\1?v=$V/g" index.html v2.html
sed -i -E "s/var BUILD = '[A-Za-z0-9]+';/var BUILD = '$V';/" v2.js
printf '%s' "$V" > version.txt
echo "assets bumped to $V"
