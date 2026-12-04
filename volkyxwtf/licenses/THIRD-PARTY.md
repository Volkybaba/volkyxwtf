Third-party components bundled with this port
================================================

- OpenXvT (reimplementation of Star Wars: X-Wing vs. TIE Fighter) — GPLv3
  See OpenXvT-LICENSE. Source: https://github.com/elyosh/OpenXvT
  Volkyport fork (main branch — this port's source): https://github.com/Volkybaba/OpenXvT/tree/main
  Note: build variant: build-xvtf -DXVT_BASE_GAME
- aeron (rendering/input framework used by OpenXvT) — GPLv3
  See aeron-LICENSE. Source: https://github.com/elyosh/aeron
  Volkyport fork (openxvt branch — this port's aeron): https://github.com/Volkybaba/Aeron/tree/openxvt
- SDL3 (libSDL3.so.0) — zlib license
  https://github.com/libsdl-org/SDL
- FFmpeg libraries (libavcodec, libavformat, libavutil, libswresample,
  libswscale) — LGPL 2.1+ (libavformat rebuilt with the OGG demuxer)
  https://ffmpeg.org
- libcurl (libcurl.so.4) — curl license
  https://curl.se
- zstd (libzstd.so.1) — BSD license
  https://github.com/facebook/zstd
- gptokeyb (gamepad-to-keyboard mapper, provided by PortMaster) — GPLv3
  https://github.com/PortsMaster/gptokeyb

No Star Wars / X-Wing vs. TIE Fighter game data is included in this
port. The user must provide their own legally owned game data (1997
X-Wing vs. TIE Fighter base game, no Balance of Power) in
volkyxwtf/gamedata.
