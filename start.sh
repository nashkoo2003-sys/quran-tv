#!/bin/bash
pkill -f Xvfb
pkill -f chrome
pkill -f ffmpeg
rm -rf live/*
mkdir -p live

export DISPLAY=:99
Xvfb :99 -screen 0 1280x720x24 -ac &
sleep 3

google-chrome \
  --no-sandbox \
  --disable-setuid-sandbox \
  --disable-dev-shm-usage \
  --disable-gpu \
  --window-size=1280,720 \
  --window-position=0,0 \
  --kiosk \
  --autoplay-policy=no-user-gesture-required \
  https://live-quran.pages.dev/ &
sleep 6

ffmpeg -y -f x11grab -video_size 1280x720 -framerate 25 -i :99 \
  -f lavfi -i anullsrc=channel_layout=stereo:sample_rate=44100 \
  -c:v libx264 -preset veryfast -pix_fmt yuv420p -g 50 \
  -c:a aac -b:a 128k \
  -f hls -hls_time 4 -hls_list_size 5 -hls_flags delete_segments \
  live/stream.m3u8 &

python3 -m http.server 8080
