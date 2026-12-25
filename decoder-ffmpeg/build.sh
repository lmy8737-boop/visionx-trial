#!/bin/sh
# FFmpeg with nothing but audio decoders, linked with Media3's own JNI into one library. LGPL parts only.
set -eu
cd "$(dirname "$0")"
version=6.0.1
sum=9b16b8731d78e596b4be0d720428ca42df642bb2d78342881ff7f5bc29fc9623
decoders="ac3 eac3 dca mlp truehd flac alac mp3 vorbis opus"
archive="$HOME/.local/visionx-ffmpeg/ffmpeg-$version.tar.xz"
if [ ! -f "$archive" ]; then
  mkdir -p "$(dirname "$archive")"
  curl -fsSL "https://ffmpeg.org/releases/ffmpeg-$version.tar.xz" -o "$archive.part"
  mv "$archive.part" "$archive"
fi
echo "$sum  $archive" | shasum -a 256 -c - >/dev/null
native="$PWD/native"
# The caller names the folder: an app that takes these modules in keeps their output apart from this project's.
out="${1:-$PWD/build/mobile}"
case "$out" in */mobile) ;; *) echo "unexpected output folder: $out" >&2; exit 1 ;; esac
rm -rf "$out"
mkdir -p "$out/jni/arm64-v8a" "$out/assets" "$out/src"
tar xf "$archive" -C "$out/src" --strip-components 1
bin="$(ls -d "$ANDROID_NDK"/toolchains/llvm/prebuilt/*/bin)"
cc="$bin/aarch64-linux-android35-"
# A path with a space in it breaks FFmpeg's own makefiles, so it is built in place with relative paths.
cd "$out/src"
enable=""
for name in $decoders; do enable="$enable --enable-decoder=$name"; done
# shellcheck disable=SC2086
./configure --target-os=android --arch=aarch64 --cpu=armv8-a --cross-prefix="$cc" \
  --nm="$bin/llvm-nm" --ar="$bin/llvm-ar" --ranlib="$bin/llvm-ranlib" --strip="$bin/llvm-strip" \
  --enable-static --disable-shared --enable-pic --disable-doc --disable-programs --disable-everything \
  --disable-avdevice --disable-avformat --disable-swscale --disable-postproc --disable-avfilter \
  --disable-symver --disable-network --disable-autodetect --disable-v4l2-m2m --disable-vulkan \
  --enable-swresample $enable > configure.log
grep -q "^License: LGPL" configure.log
make -j2 > make.log 2>&1
# On a disk that ignores case this file would answer for the C++ header <version>.
rm VERSION
"${cc}clang++" -std=c++17 -O2 -fPIC -shared -static-libstdc++ -I. "$native/ffmpeg_jni.cc" -o "$out/jni/arm64-v8a/libffmpegJNI.so" \
  libswresample/libswresample.a libavcodec/libavcodec.a libavutil/libavutil.a -landroid -llog -lm \
  -Wl,-Bsymbolic -Wl,--exclude-libs,ALL -Wl,--gc-sections -Wl,-z,max-page-size=16384 -s
{
  echo "FFmpeg $version, https://ffmpeg.org/releases/ffmpeg-$version.tar.xz"
  echo "Audio decoders only: $decoders. Built with decoder-ffmpeg/build.sh."
  cat LICENSE.md COPYING.LGPLv2.1
} > "$out/assets/ffmpeg-licenses.txt"
rm -rf "$out/src"
