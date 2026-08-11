# WarioWare: Garlic Mania 🧄

A fast-paced 2D microgame collection built in Godot Engine 4.3 using GDScript, inspired by classic WarioWare arcade games.

---

## 🎮 How to Play

Start with **5 Garlic Lives** and progress through 4 rapid-fire microgames. Each minigame gives you a limited time to complete a quick objective before moving to the next stage!

### Microgames Rotation
1. **Platformer Garlic Hunt**: Jump across platforms using `A`/`D` (or Arrow Keys) and `Space` to collect 3 floating garlic items.
2. **Garlic Target Clicker**: Click 4 target garlic buttons scattered across the screen as fast as you can.
3. **Space Invaders Garlic Shooter**: Move your cannon horizontally and press `Space` to shoot down 4 moving UFO garlics.
4. **Flappy Garlic**: Tap `Space` or Left Click to flap between pipe obstacles and cross the finish line safely.

---

## ⚡ Special Feature: Time Dilation Hack
Hold the **`H`** key during any minigame to slow down time to **33% speed**! Use this whenever you need extra reaction time to clear a tricky stage.

---

## 🕹️ Controls

| Action | Key / Control |
| :--- | :--- |
| **Move Left / Right** | `A` / `D` or `Left Arrow` / `Right Arrow` |
| **Jump / Flap / Shoot** | `Space` / `W` / `Up Arrow` / `Left Click` |
| **Time Dilation Hack** | `H` |
| **Click Targets / Buttons** | `Left Mouse Button` |

---

## 📁 Project Structure

```text
game/
├── assets/                  # SVG graphics and WAV sound effects
│   ├── garlic_icon.svg
│   ├── player_hero.svg
│   ├── target_garlic.svg
│   ├── ufo_garlic.svg
│   └── sounds/              # Audio effects (pickup, click, win, lose)
├── scenes/                  # Godot scene files (.tscn)
│   ├── title_screen.tscn    # Main menu layout
│   ├── level_scene.tscn     # Stage intermission & countdown
│   ├── minigame_1.tscn      # Platformer Garlic Hunt
│   ├── Minigame_2.tscn      # Target Clicker
│   ├── minigame_3.tscn      # Space Invaders Shooter
│   ├── minigame_4.tscn      # Flappy Garlic
│   ├── themed_timer.tscn    # Reusable countdown timer UI
│   ├── done_screen.tscn     # Victory screen
│   └── game_over_screen.tscn# Game Over screen
├── scripts/                 # Clean GDScript files (.gd)
│   ├── Global.gd            # Autoload singleton for lives & progression
│   ├── player_platformer.gd # 2D platformer movement & jump physics
│   ├── themed_timer.gd      # Timer component with slow-motion mechanics
│   └── ...                  # Individual minigame controller scripts
└── project.godot            # Godot Engine configuration file
```

---

## 🛠️ Running the Project

1. Install **Godot Engine 4.3** (or later).
2. Open Godot and click **Import**.
3. Select `game/project.godot` inside this project directory.
4. Click **Edit & Play** or press `F5` to run!
