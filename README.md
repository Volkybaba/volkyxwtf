**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenXvT, the open-source
reimplementation of Star Wars: X-Wing vs. TIE Fighter that this port is
built on, and for the aeron framework it uses.

This port runs the 1997 BASE GAME of X-Wing vs. TIE Fighter (no Balance
of Power), natively on aarch64 with Vulkan. Game data is NOT included —
you must provide your own legally owned copy (see the install
instructions in port.json). The Balance of Power expansion is a separate
port (volkyxvtbop).

The launcher sets up the game data on first run: it creates the
VolkyTolky pilot, fixes fronttxt.txt (enum-ordered, so headings show
instead of "No text."), creates the CAMPAIGN folder and writes the
mission lists for train/combat/melee/tourn/campaign plus the battle
list (Quick Strike / Clean Sweep).

Features added for handheld play:
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenXvT/)
- Start pauses, Select opens the settings menu (and closes it)
- Abort Mission from the in-flight settings menu
- D-pad navigates menus; analog sticks steer in flight

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor / flight steering |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4
