#!/bin/sh
set -eu
mkdir -p dist
cp ./*.html ./*.css ./*.js ./*.jpg ./*.jpeg ./*.svg dist/
cat video-parts/part-*.bin > dist/video-nova-dom-ruiz.mp4
printf '%s\n' '47b77cb0d300bff10d3beb64a42d5e5de6a15d7e48dc04ab477cbf83fa7caae0  dist/video-nova-dom-ruiz.mp4' | sha256sum -c -

# Normalize the original sideways recording, then extract its actual upright poster.
if command -v ffmpeg >/dev/null 2>&1; then
  FFMPEG=ffmpeg
else
  npm install --no-audit --no-fund --no-save --no-package-lock --prefix /tmp/dom-ruiz-video-tools @ffmpeg-installer/linux-x64@4.1.0
  FFMPEG=/tmp/dom-ruiz-video-tools/node_modules/@ffmpeg-installer/linux-x64/ffmpeg
fi
"$FFMPEG" -nostdin -hide_banner -loglevel error -y -i dist/video-nova-dom-ruiz.mp4 -map 0:v:0 -map "0:a?" -vf "transpose=1,setsar=1" -c:v libx264 -preset fast -crf 20 -pix_fmt yuv420p -c:a copy -movflags +faststart dist/video-dom-ruiz-corrigido.mp4
"$FFMPEG" -nostdin -hide_banner -loglevel error -y -ss 5 -i dist/video-dom-ruiz-corrigido.mp4 -frames:v 1 -q:v 3 dist/video-capa-corrigida.jpg
test -s dist/video-dom-ruiz-corrigido.mp4
test -s dist/video-capa-corrigida.jpg
