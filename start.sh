#!/bin/bash
mkdir -p live
export DISPLAY=:99
Xvfb :99 -screen 0 1280x720x24 &
sleep 2
chromium-browser --no-sandbox --disable-gpu --kiosk "https://live-quran.pages.dev/" &
sleep 5
ffmpeg -f x11grab -video_size 1280x720 -framerate 25 -i :99.0 \
-f lavfi -i anullsrc=channel_layout=stereo:sample_rate=44100 \
-c:v libx264 -preset veryfast -b:v 1500k -maxrate 1500k -bufsize 3000k -g 50 \
-c:a aac -b:a 128k \
-f hls -hls_time 4 -hls_list_size 5 -hls_flags delete_segments \
live/stream.m3u8 &
python3 -m http.server 8080
