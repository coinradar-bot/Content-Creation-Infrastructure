#!/usr/bin/env bash
# render_vertical.sh — فيديو رأسي 1080x1920 مع كابشن محروق
# الاستخدام:
#   bash render_vertical.sh <broll.mp4> <voice.wav> <subs.srt> <out.mp4>
# مفيش أي مفاتيح أو أسرار. كل الأدوات مفتوحة المصدر: FFmpeg.
set -euo pipefail

IN_VIDEO="${1:?broll video path}"
IN_AUDIO="${2:?voice over path}"
IN_SUBS="${3:?srt path}"
OUT="${4:-output/final.mp4}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg not found. install it first (e.g. apt-get install -y ffmpeg)" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT")"

# فيديو رأسي: قص من المنتصف لمقاس 9:16، ثم كابشن محروق من SRT، ثم الصوت.
# ملحوظة عن الكابشن: libass بيقرا أرقام force_style بمقاس الـSRT الافتراضي 384x288
# مش بمقاس الفيديو. يعني Fontsize=9 بيطلع حوالي 60 بكسل على 1080x1920،
# وMarginV=14 بيطلع حوالي 93 بكسل من تحت. لو غيّرت مقاس الفيديو غيّر الأرقام بنفس النسبة.
ffmpeg -y -i "$IN_VIDEO" -i "$IN_AUDIO" \
  -filter_complex "\
[0:v]scale=1080:1920:force_original_aspect_ratio=increase,\
crop=1080:1920,setsar=1,fps=30[v];\
[v]subtitles='${IN_SUBS}':force_style='Fontsize=9,Outline=0.6,Shadow=0,MarginV=14'[vs]" \
  -map "[vs]" -map 1:a \
  -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
  -c:a aac -b:a 96k -ar 48000 -shortest \
  -movflags +faststart "$OUT"

echo "done: $OUT"
