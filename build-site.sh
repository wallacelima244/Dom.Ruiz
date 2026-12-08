#!/bin/sh
set -eu
mkdir -p dist
cp ./*.html ./*.css ./*.js ./*.jpg ./*.jpeg ./*.svg dist/
cat video-parts/part-*.bin > dist/video-nova-dom-ruiz.mp4
printf '%s\n' '47b77cb0d300bff10d3beb64a42d5e5de6a15d7e48dc04ab477cbf83fa7caae0  dist/video-nova-dom-ruiz.mp4' | sha256sum -c -

# Real portrait poster extracted from the original video.
if command -v ffmpeg >/dev/null 2>&1; then
  FFMPEG=ffmpeg
else
  npm install --no-audit --no-fund --no-save --no-package-lock --prefix /tmp/dom-ruiz-video-tools @ffmpeg-installer/linux-x64@4.1.0
  FFMPEG=/tmp/dom-ruiz-video-tools/node_modules/@ffmpeg-installer/linux-x64/ffmpeg
fi
"$FFMPEG" -nostdin -hide_banner -loglevel error -y -ss 5 -i dist/video-nova-dom-ruiz.mp4 -frames:v 1 -vf "crop=ih*9/16:ih,scale=540:960" -q:v 3 dist/video-capa-dom-ruiz.jpg
test -s dist/video-capa-dom-ruiz.jpg
