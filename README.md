# 🥷 Night Ronin

**Samurai vs Demona: Fight for Honor** — a 2D side-view fighting game written entirely in **Intel 8086 Assembly** (TASM), running in VGA graphics mode 12h (640×480, 16 colors).

> Course: **Assembly** · Faculty of Computers and Information Science, **Mansoura University** · Instructor: **Dr. Sara El-Metwally**
> Team: **Manar Abdel Hady Mohamed**, **Wesam Mohamed El-Sayed** ,**Nada Momtaz Mohamed**

---

## 🎮 Play the game (no setup needed)

1. Open the **[Releases](../../releases)** page (or the `NightRonin_Game/` folder in this repo).
2. Download and extract the game folder.
3. Double-click **`PLAY.bat`**.

That's it. You do **not** need DOS, TASM or TLINK. The game is a real 16-bit DOS program, so the folder already includes **DOSBox Staging** (an emulator) and launches it for you automatically.

> ⚠️ Do **not** double-click `NIGHTRON.EXE` directly. It is a DOS program and Windows 64-bit will say *"This app can't run on your PC"*. Always use `PLAY.bat`.
>
> If Windows Defender removes `NIGHTRON.EXE` (it's an old unsigned DOS program), restore it from *Protection history* or add the folder to the exclusions.

If the game closes immediately, run `PLAY_DEBUG.bat` to see the error.

### Controls

| Key | Action |
|---|---|
| ← / → | Move |
| Space | Jump (press again in the air for a double jump) |
| Z / X / Ctrl | Sword attack |
| Enter / Esc | Menu selection / back |
| Mouse (optional) | Click buttons on the Win, Game Over and How-To screens |

### Gameplay

- Fight the demon boss. Both fighters start with **9 health blocks**.
- The game has **9 levels**. On every level the boss moves faster and recovers faster between attacks.
- Hitting the boss makes **coins** drop; collect them during the fight.
- Blood effects appear on hits, and blood pools stay on the ground after a death.
- Win by clearing level 9, lose when your health reaches zero.

---

## 🧠 Technical overview (for evaluation)

| Item | Details |
|---|---|
| Language | Intel 8086 Assembly (real mode, 16-bit) |
| Assembler / Linker | Borland Turbo Assembler (`TASM /m9`) and `TLINK` |
| Target | MS-DOS (tested through DOSBox Staging 0.83.1) |
| Video | VGA mode 12h: 640×480, 16 colors, custom 6-bit DAC palette |
| Size | About 25,000 lines of assembly across 5 modules |
| Output | `NIGHTRON.EXE` (DOS truncates the 10-character name `NIGHTRONIN` to 8 characters) |

### Modules

| File | Purpose |
|---|---|
| `MAIN.ASM` | Game engine: background layers, sprites, input, physics, boss AI, combat, coins, HUD, main loop |
| `MENU.ASM` | Main menu screen |
| `HOWTO.ASM` | "How to play" screen |
| `WIN.ASM` | "You win" screen (with coin count and level) |
| `LOSE.ASM` | "Game over" screen |
| `BUILD.BAT` | Assembles the 5 modules and links them into one EXE |

The modules are separate `.ASM` files linked together; `MAIN.ASM` declares the screens as `EXTRN ... :FAR` procedures (`MenuScreen`, `HowScreen`, `WinScreen`, `LoseScreen`).

### Main techniques used

- **Parallax background:** 8 layers (sky, moon, clouds, far hills, mid hills, fog, left/right trees) built from a 1440×480 panorama stored as 16-pixel-wide strips and scrolled at different speeds.
- **Custom keyboard handler:** `KbdISR` replaces the keyboard interrupt, reads port `60h` directly, keeps a table of key states and raises one-shot flags for jump and attack, so several keys work at once and holding a key does not repeat an attack.
- **Frame timing:** `WaitVBlank` synchronizes drawing with the vertical retrace to reduce flicker and keep the speed steady.
- **Sprite rendering:** packed sprites decoded in `DrawPackedSprite`; the background layers use palette entry 0 as the transparent key.
- **Frame composition:** the background is captured once (`SnapshotBackground`, `SnapshotHUD`), then characters, coins, blood and health bars are composed on top and presented (`ComposeFrame`, `PresentFrame`).
- **Game logic:** state machines for the samurai (normal, attack, hurt, dead) and the boss, hit detection (`SamuraiStrike`, `BossStrike`, `SamuraiTakeHit`, `BossTakeHit`), cooldowns that shrink with the level (`SetLevelSpeed`), coin spawning and collection.
- **Mouse support:** optional DOS mouse driver (INT 33h) on the Win, Game Over and How-To screens, with keyboard as a fallback.

---

## 🛠️ Build from source

Requirements: `TASM.EXE`, `TLINK.EXE` and `DPMI16BI.OVL` (Borland tools, **not included** in this repo because of their license) and DOSBox.

```
C:\TASM\TASM.EXE
C:\TASM\TLINK.EXE
C:\TASM\DPMI16BI.OVL
C:\TASM\FINAL\   <- put the contents of the Source/ folder here
```

Inside DOSBox:

```
MOUNT C C:\TASM
C:
CD FINAL
BUILD
```

When you see `BUILD SUCCESSFUL`, the game is created as `NIGHTRON.EXE`. To run it the traditional way inside DOS/DOSBox, just type:

```
NIGHTRONIN
```

(DOS keeps only the first 8 characters of a file name, so `NIGHTRONIN` and `NIGHTRON` start the same file.)

To play it through `PLAY.bat` instead, copy `NIGHTRON.EXE` to `NightRonin_Game/GAME/`.

---

## 📁 Repository structure

```
Night-Ronin/
├── NightRonin_Game/        <- ready to play (extract and run PLAY.bat)
│   ├── PLAY.bat
│   ├── PLAY_DEBUG.bat
│   ├── dosbox.conf
│   ├── debug.conf
│   ├── GET_DOSBOX.bat      <- optional: re-downloads DOSBox if the folder is missing it
│   ├── GET_DOSBOX.ps1
│   ├── DOSBox/             <- DOSBox Staging (portable)
│   └── GAME/
│       └── NIGHTRON.EXE
├── Source/                 <- assembly source code
│   ├── MAIN.ASM
│   ├── MENU.ASM
│   ├── HOWTO.ASM
│   ├── WIN.ASM
│   ├── LOSE.ASM
│   └── BUILD.BAT
└── README.md
```

---

## 📜 Credits and licenses

- Game design and code: **Manar Abdel Hady Mohamed**, **Wesam Mohamed El-Sayed**, **Nada Momtaz Mohamed**
- Emulator: [DOSBox Staging](https://dosbox-staging.github.io/), distributed under the GNU GPL. Its license files are kept inside the `DOSBox/` folder.
- Borland TASM / TLINK are **not** distributed here.

---

## 🇪🇬 نبذة سريعة

مشروع مادة **Assembly** – كلية الحاسبات والمعلومات، جامعة المنصورة – إشراف د. سارة المتولي.
فريق العمل: منار عبد الهادي محمد، وسام محمد السيد ، ندى ممتاز محمد الضبع .

**Night Ronin** لعبة قتال جانبية (ساموراي ضد شيطانة) مكتوبة بالكامل بلغة **Assembly 8086** وتعمل في وضع الرسوميات VGA 640×480. اللعبة فيها 9 مستويات، وكل مستوى بيكون فيه العدو أسرع، مع عملات وتأثيرات دم وشاشات فوز وخسارة وشرح اللعب.

**للتشغيل:** حمّل فولدر اللعبة من **Releases** وفُك الضغط واضغط مرتين على `PLAY.bat`. مش محتاج تثبّت أي حاجة، لأن الفولدر فيه DOSBox جاهز.
