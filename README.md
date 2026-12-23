**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

![Screenshot](screenshot.png)

## Türkçe

### Notlar

Bu portun üzerine kurulduğu, Star Wars: X-Wing vs. TIE Fighter oyununun açık kaynak yeniden uygulaması OpenXvT ve kullandığı aeron çatısı için [elyosh](https://github.com/elyosh)'a teşekkürler.

Bu port, X-Wing vs. TIE Fighter'ın 1997 TEMEL OYUNUNU (Balance of Power yok) Vulkan ile aarch64 üzerinde yerel olarak çalıştırır. Oyun verisi dahil DEĞİLDİR — yasal olarak sahip olduğunuz kopyayı kendiniz sağlamalısınız (kurulum talimatları için port.json'a bakın). Balance of Power genişlemesi ayrı bir porttur (volkyxvtbop).

Başlatıcı, ilk çalıştırmada oyun verisini hazırlar: VolkyTolky pilotunu oluşturur, fronttxt.txt'yi düzeltir (enum sıralı, böylece "No text." yerine başlıklar görünür), CAMPAIGN klasörünü oluşturur ve train/combat/melee/tourn/campaign görev listeleri ile battle listesini (Quick Strike / Clean Sweep) yazar.

El konsolunda oynamak için eklenen özellikler:
- Fn (guide) düğmesi ekran görüntüsü alır (conf/TotallyOpen/OpenXvT/ içinde frontscreen / moviescreen / flightscreen BMP'leri)
- Start duraklatır, Select ayarlar menüsünü açar (ve kapatır)
- Uçuş içi ayarlar menüsünden Abort Mission
- D-pad menülerde gezinir; analog çubuklar uçuşta yönlendirir

### Kontroller

| Düğme | Eylem |
|--|--|
| Left / Right analog | Fare imleci / uçuş yönlendirme |
| A | Sol tık / ateş |
| B | Sağ tık |
| X | Space |
| Y | Enter |
| Start | Enter / duraklat |
| Select | Escape / ayarlar menüsü |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Ok tuşları |
| Fn (guide) | Ekran görüntüsü |

### Derleme

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4

## English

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

## Español

### Notas

Gracias a [elyosh](https://github.com/elyosh) por OpenXvT, la reimplementación de código abierto de Star Wars: X-Wing vs. TIE Fighter en la que se basa este port, y por el framework aeron que utiliza.

Este port ejecuta el JUEGO BASE de 1997 de X-Wing vs. TIE Fighter (sin Balance of Power), de forma nativa en aarch64 con Vulkan. Los datos del juego NO están incluidos: debes proporcionar tu propia copia legal (consulta las instrucciones de instalación en port.json). La expansión Balance of Power es un port aparte (volkyxvtbop).

El lanzador prepara los datos del juego en el primer inicio: crea el piloto VolkyTolky, corrige fronttxt.txt (ordenado por enum, para que se vean los encabezados en lugar de "No text."), crea la carpeta CAMPAIGN y escribe las listas de misiones de train/combat/melee/tourn/campaign más la lista battle (Quick Strike / Clean Sweep).

Características añadidas para jugar en portátil:
- El botón Fn (guide) toma capturas (BMP frontscreen / moviescreen / flightscreen en conf/TotallyOpen/OpenXvT/)
- Start pausa, Select abre el menú de ajustes (y lo cierra)
- Abort Mission desde el menú de ajustes en vuelo
- El D-pad navega por los menús; los sticks analógicos dirigen en vuelo

### Controles

| Botón | Acción |
|--|--|
| Left / Right analog | Cursor del ratón / dirección en vuelo |
| A | Clic izquierdo / disparar |
| B | Clic derecho |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menú de ajustes |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de flecha |
| Fn (guide) | Captura de pantalla |

### Compilación

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4

## Português (BR)

### Notas

Obrigado a [elyosh](https://github.com/elyosh) por OpenXvT, a reimplementação de código aberto de Star Wars: X-Wing vs. TIE Fighter na qual este port se baseia, e pelo framework aeron que ele usa.

Este port executa o JOGO BASE de 1997 de X-Wing vs. TIE Fighter (sem Balance of Power), nativamente em aarch64 com Vulkan. Os dados do jogo NÃO estão incluídos — você deve fornecer sua própria cópia legal (veja as instruções de instalação em port.json). A expansão Balance of Power é um port separado (volkyxvtbop).

O lançador prepara os dados do jogo na primeira execução: cria o piloto VolkyTolky, corrige fronttxt.txt (ordenado por enum, para os títulos aparecerem em vez de "No text."), cria a pasta CAMPAIGN e escreve as listas de missões de train/combat/melee/tourn/campaign mais a lista battle (Quick Strike / Clean Sweep).

Recursos adicionados para jogar no portátil:
- O botão Fn (guide) tira capturas (BMPs frontscreen / moviescreen / flightscreen em conf/TotallyOpen/OpenXvT/)
- Start pausa, Select abre o menu de configurações (e o fecha)
- Abort Mission no menu de configurações em voo
- O D-pad navega nos menus; os analógicos direcionam em voo

### Controles

| Botão | Ação |
|--|--|
| Left / Right analog | Cursor do mouse / direção em voo |
| A | Clique esquerdo / atirar |
| B | Clique direito |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menu de configurações |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de seta |
| Fn (guide) | Captura de tela |

### Compilação

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4

## 中文

### 说明

感谢 [elyosh](https://github.com/elyosh) 提供 OpenXvT——本移植所基于的 Star Wars: X-Wing vs. TIE Fighter 开源重新实现——以及它使用的 aeron 框架。

本移植在 aarch64 上使用 Vulkan 原生运行 X-Wing vs. TIE Fighter 的 1997 基础游戏（无 Balance of Power）。游戏数据不包含在内——你必须提供自己合法拥有的副本（安装说明见 port.json）。 Balance of Power 扩展是单独的移植（volkyxvtbop）。

启动器在首次运行时设置游戏数据：创建 VolkyTolky 飞行员，修复 fronttxt.txt（按枚举排序，使标题显示而非 "No text."），创建 CAMPAIGN 文件夹，并写入 train/combat/melee/tourn/campaign 任务列表以及 battle 列表（Quick Strike / Clean Sweep）。

为掌机游玩添加的功能：
- Fn (guide) 按钮可截图（conf/TotallyOpen/OpenXvT/ 中的 frontscreen / moviescreen / flightscreen BMP）
- Start 暂停，Select 打开设置菜单（也可关闭）
- 从飞行中设置菜单 Abort Mission
- D-pad 在菜单中导航；模拟摇杆在飞行中操控

### 操作

| 按钮 | 动作 |
|--|--|
| Left / Right analog | 鼠标光标 / 飞行操控 |
| A | 左键点击 / 开火 |
| B | 右键点击 |
| X | Space |
| Y | Enter |
| Start | Enter / 暂停 |
| Select | Escape / 设置菜单 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 方向键 |
| Fn (guide) | 截图 |

### 编译

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4

## 日本語

### ノート

このポートの基盤である Star Wars: X-Wing vs. TIE Fighter のオープンソース再実装 OpenXvT と、それが使用する aeron フレームワークについて [elyosh](https://github.com/elyosh) に感謝します。

このポートは X-Wing vs. TIE Fighter の1997年ベースゲーム（Balance of Power なし）を Vulkan で aarch64 ネイティブ実行します。ゲームデータは含まれていません — 合法的に所有するコピーを自分で用意してください（インストール手順は port.json を参照）。 Balance of Power 拡張は別ポートです（volkyxvtbop）。

ランチャーは初回起動時にゲームデータをセットアップします：VolkyTolky パイロットを作成し、fronttxt.txt を修正し（enum 順のため "No text." の代わりに見出しが表示されます）、CAMPAIGN フォルダーを作成し、train/combat/melee/tourn/campaign のミッションリストと battle リスト（Quick Strike / Clean Sweep）を書きます。

携帯機でのプレイ用に追加された機能：
- Fn (guide) ボタンでスクリーンショットを撮ります（conf/TotallyOpen/OpenXvT/ 内の frontscreen / moviescreen / flightscreen BMP）
- Start で一時停止、Select で設定メニューを開きます（閉じることもできます）
- 飛行中の設定メニューから Abort Mission
- D-pad でメニューを操作し、アナログスティックで飛行中に操縦します

### 操作

| ボタン | アクション |
|--|--|
| Left / Right analog | マウスカーソル / 飛行操縦 |
| A | 左クリック / 発射 |
| B | 右クリック |
| X | Space |
| Y | Enter |
| Start | Enter / 一時停止 |
| Select | Escape / 設定メニュー |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 矢印キー |
| Fn (guide) | スクリーンショット |

### コンパイル

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4

## 한국어

### 참고 사항

이 포트의 기반인 Star Wars: X-Wing vs. TIE Fighter의 오픈 소스 재구현 OpenXvT과 그것이 사용하는 aeron 프레임워크에 대해 [elyosh](https://github.com/elyosh)에게 감사드립니다.

이 포트는 X-Wing vs. TIE Fighter의 1997 기본 게임(Balance of Power 없음)을 Vulkan으로 aarch64에서 네이티브로 실행합니다. 게임 데이터는 포함되어 있지 않습니다 — 합법적으로 소유한 복사본을 직접 제공해야 합니다(설치 안내는 port.json 참조). Balance of Power 확장팩은 별도 포트입니다(volkyxvtbop).

런처는 첫 실행 시 게임 데이터를 설정합니다: VolkyTolky 파일럿을 만들고, fronttxt.txt를 수정하며(enum 순서라 "No text." 대신 제목이 표시됨), CAMPAIGN 폴더를 만들고 train/combat/melee/tourn/campaign 임무 목록과 battle 목록(Quick Strike / Clean Sweep)을 씁니다.

휴대용 플레이를 위해 추가된 기능:
- Fn (guide) 버튼으로 스크린샷을 찍습니다(conf/TotallyOpen/OpenXvT/ 안의 frontscreen / moviescreen / flightscreen BMP)
- Start는 일시 정지, Select는 설정 메뉴를 열고 닫습니다
- 비행 중 설정 메뉴에서 Abort Mission
- D-pad로 메뉴를 탐색하고, 아날로그 스틱으로 비행 중 조종합니다

### 조작

| 버튼 | 동작 |
|--|--|
| Left / Right analog | 마우스 커서 / 비행 조종 |
| A | 왼쪽 클릭 / 발사 |
| B | 오른쪽 클릭 |
| X | Space |
| Y | Enter |
| Start | Enter / 일시 정지 |
| Select | Escape / 설정 메뉴 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 방향키 |
| Fn (guide) | 스크린샷 |

### 컴파일

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME
cmake --build build --target OpenXvT -j4
