#!/bin/bash

# imgtool – ImageMagick helper for single-image tasks
#
# Usage:
# imgtool --dimensions photo.jpg
# Output: 📏 Dimensions of photo.jpg: 1920x1080

# imgtool --resize-in-place photo.jpg 1200
# Creates photo_resized.jpg

# imgtool --compress photo.jpg 85
# Creates photo_compressed.jpg

# imgtool --resize-compress photo.jpg 1200 85 ./output
# Creates ./output/photo_resized_compressed.jpg
#
# Options:
# imgtool --resize-in-place photo.jpg 1200 --overwrite
# → photo.jpg (overwritten)

# imgtool --compress photo.jpg 85 --overwrite
# → photo.jpg (overwritten)

# imgtool --resize-compress photo.jpg 1200 85 ./output --overwrite
# → ./output/photo.jpg (overwritten)

usage() {
  echo "Usage:"
  echo "  imgtool --dimensions <image>"
  echo "  imgtool --resize-in-place <image> <max_width> [--overwrite]"
  echo "  imgtool --compress <image> <quality> [--overwrite]"
  echo "  imgtool --resize-compress <image> <max_width> <quality> <output_dir> [--overwrite]"
  exit 1
}

get_dimensions() {
  local image=$1
  dims=$(magick identify -format "%wx%h" "$image")
  echo "📏 Dimensions of $(basename "$image"): $dims"
}

resize_in_place() {
  local image=$1
  local max_width=$2
  local overwrite=$3

  local filename=$(basename "$image")
  local name="${filename%.*}"
  local ext="${filename##*.}"
  local out="$image"

  if [ "$overwrite" != "--overwrite" ]; then
    out="${name}_resized.${ext}"
  fi

  echo "🔄 Resizing $image → $out (max width: $max_width px)"
  magick "$image" -resize "${max_width}x>" "$out"
  echo "✅ Done: $out"
}

# Helper function to format file sizes
format_file_size() {
  local bytes=$1
  local units=("B" "KiB" "MiB" "GiB" "TiB")
  local unit_index=0
  
  while [ $bytes -ge 1024 ] && [ $unit_index -lt 4 ]; do
    bytes=$((bytes / 1024))
    unit_index=$((unit_index + 1))
  done
  
  echo "${bytes}${units[$unit_index]}"
}

compress_image() {
  local image=$1
  local quality=$2
  local overwrite=$3

  local filename=$(basename "$image")
  local name="${filename%.*}"
  local ext="${filename##*.}"
  local out="$image"

  if [ "$overwrite" != "--overwrite" ]; then
    out="${name}_compressed.${ext}"
  fi

  # Get original file size
  local original_size=$(stat -f%z "$image" 2>/dev/null || stat -c%s "$image" 2>/dev/null)
  
  echo "🗜️ Compressing $image → $out (quality: $quality)"
  magick "$image" -strip -interlace Plane -quality "$quality%" "$out"
  
  # Get new file size
  local new_size=$(stat -f%z "$out" 2>/dev/null || stat -c%s "$out" 2>/dev/null)
  
  # Calculate size difference
  local size_diff=$((new_size - original_size))
  local size_diff_abs=${size_diff#-}
  local size_reduction=$((original_size - new_size))
  local reduction_percent=$((size_reduction * 100 / original_size))
  
  # Format file sizes for display
  local original_size_formatted=$(format_file_size $original_size)
  local new_size_formatted=$(format_file_size $new_size)
  local size_diff_formatted=$(format_file_size $size_diff_abs)
  
  echo "✅ Done: $out"
  echo "📊 File size: $original_size_formatted → $new_size_formatted"
  if [ $size_diff -lt 0 ]; then
    echo "💾 Size reduction: $size_diff_formatted (${reduction_percent}%)"
  else
    echo "📈 Size increase: $size_diff_formatted"
  fi
}

resize_and_compress() {
  local image=$1
  local max_width=$2
  local quality=$3
  local output_dir=$4
  local overwrite=$5

  mkdir -p "$output_dir"

  local filename=$(basename "$image")
  local name="${filename%.*}"
  local ext="${filename##*.}"
  local out="$output_dir/${name}_resized_compressed.${ext}"

  if [ "$overwrite" == "--overwrite" ]; then
    out="$output_dir/$filename"
  fi

  # Get original file size
  local original_size=$(stat -f%z "$image" 2>/dev/null || stat -c%s "$image" 2>/dev/null)

  echo "🎯 Resize + Compress $image → $out (width: $max_width, quality: $quality)"
  magick "$image" -resize "${max_width}x>" -strip -interlace Plane -quality "$quality%" "$out"
  
  # Get new file size
  local new_size=$(stat -f%z "$out" 2>/dev/null || stat -c%s "$out" 2>/dev/null)
  
  # Calculate size difference
  local size_diff=$((new_size - original_size))
  local size_diff_abs=${size_diff#-}
  local size_reduction=$((original_size - new_size))
  local reduction_percent=$((size_reduction * 100 / original_size))
  
  # Format file sizes for display
  local original_size_formatted=$(format_file_size $original_size)
  local new_size_formatted=$(format_file_size $new_size)
  local size_diff_formatted=$(format_file_size $size_diff_abs)
  
  echo "✅ Done: $out"
  echo "📊 File size: $original_size_formatted → $new_size_formatted"
  if [ $size_diff -lt 0 ]; then
    echo "💾 Size reduction: $size_diff_formatted (${reduction_percent}%)"
  else
    echo "📈 Size increase: $size_diff_formatted"
  fi
}

# ---- Command Dispatcher ----
case "$1" in
  --dimensions)
    [ $# -eq 2 ] || usage
    get_dimensions "$2"
    ;;
  --resize-in-place)
    [ $# -ge 3 ] && [ $# -le 4 ] || usage
    resize_in_place "$2" "$3" "$4"
    ;;
  --compress)
    [ $# -ge 3 ] && [ $# -le 4 ] || usage
    compress_image "$2" "$3" "$4"
    ;;
  --resize-compress)
    [ $# -ge 5 ] && [ $# -le 6 ] || usage
    resize_and_compress "$2" "$3" "$4" "$5" "$6"
    ;;
  *)
    usage
    ;;
esac
