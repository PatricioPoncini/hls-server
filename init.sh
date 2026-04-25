#!/bin/sh

mkdir -p hls_output
ffmpeg -i video.mp4 \
  -codec:v libx264 -codec:a aac \
  -map 0 \
  -f hls \
  -hls_time 6 \
  -hls_playlist_type vod \
  -hls_segment_filename "hls_output/seg_%03d.ts" \
  hls_output/index.m3u8

go run .