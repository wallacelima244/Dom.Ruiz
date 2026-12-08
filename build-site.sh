#!/bin/sh
set -eu
mkdir -p dist
cp ./*.html ./*.css ./*.js ./*.jpg ./*.jpeg ./*.svg dist/
cat video-parts/part-*.bin > dist/video-nova-dom-ruiz.mp4
printf '%s\n' '47b77cb0d300bff10d3beb64a42d5e5de6a15d7e48dc04ab477cbf83fa7caae0  dist/video-nova-dom-ruiz.mp4' | sha256sum -c -
