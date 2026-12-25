# 第三方代码与素材

## Reality NAS Player · MIT

Copyright (c) 2026 The Reality Team — https://github.com/jason-jm/reality-nas-player

> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions: The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software. THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Google Brotli 解码器 · MIT

Copyright (c) 2009, 2010, 2013-2016 by the Brotli Authors.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

## 实验性立体画面

- [MiDaS v2.1 small](https://github.com/isl-org/MiDaS/releases/tag/v2_1)，Copyright (c) 2019 Intel ISL (Intel Intelligent Systems Lab)，[MIT License](https://github.com/isl-org/MiDaS/blob/master/LICENSE)。从原发布页按需下载未修改的 model_opt.tflite。APK 不包含权重，内附MIT 许可全文。
- [LiteRT](https://github.com/google-ai-edge/LiteRT)，Google 和 TensorFlow 贡献者，[Apache License 2.0](https://github.com/google-ai-edge/LiteRT/blob/main/LICENSE)。播放器使用 1.4.2 的解释器、GPU delegate 和相关 Java API。APK 内附Apache 许可全文。早期离屏实验用 TensorFlow Lite 2.14.0，未随应用分发。

## FFmpeg 与 AndroidX Media3 音频扩展

DTS、DTS-HD、TrueHD 等音轨由 [FFmpeg](https://ffmpeg.org) 6.0.1 解码，按 LGPL 2.1 或更新版本使用。只编入音频解码器，未启用 GPL 或非自由组件，以独立动态库 `libffmpegJNI.so` 随应用分发。源码：<https://ffmpeg.org/releases/ffmpeg-6.0.1.tar.xz>（SHA-256 `9b16b8731d78e596b4be0d720428ca42df642bb2d78342881ff7f5bc29fc9623`），未作修改，构建脚本为 `decoder-ffmpeg/build.sh`。许可全文随 APK 放在 assets/ffmpeg-licenses.txt。

`decoder-ffmpeg` 的 Java 与 JNI 部分来自 [AndroidX Media3](https://github.com/androidx/media) 1.8.0 的 `decoder_ffmpeg`，Apache License 2.0，去掉了其中的视频部分，其余未改。许可见 `decoder-ffmpeg/LICENSE`。

## 沉浸背景

全景来自 [Poly Haven](https://polyhaven.com/license)，CC0。
