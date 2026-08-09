# 🧄 Garlic Mania

A WarioWare-style minigame collection game built in **Godot 4** (GDScript), made for the Hack Club Stardance Challenge.

Play through a series of fast, timed minigames. Lose a life if you don't complete one in time — run out of lives and it's game over. Clear all the minigames to win!

## 🎮 How to Play

- **Lives**: You start with 5 garlic (lives). Fail a minigame's timer and you lose one.
- **Goal**: Clear every minigame before your garlic run out.
- **Controls**:
  - Arrow keys — move
  - Space — jump / flap
  - Mouse click — interact with buttons/targets

## 🕹️ Minigames

1. **Garlic Platformer** — Collect 3 floating garlic before the timer runs out.
2. **Garlic Clicker** — Tap all 4 garlic targets before time's up.
3. **Space Garlic Invaders** — Shoot down 4 UFOs with your cannon.
4. **Flappy Garlic** — Flap through pipe obstacles to reach the finish line.

## 🛠️ Built With

- [Godot Engine 4](https://godotengine.org/) (GDScript)
- Custom vector (SVG) art assets
- Custom-generated sound effects

## 📦 Project Structure

```
scenes/         # All .tscn scene files
scripts/        # All .gd GDScript files
assets/         # Art (SVG) and sound (WAV) files
exports/        # Web/HTML5 export build output
```

## 🚀 Running Locally

1. Install [Godot 4](https://godotengine.org/download/).
2. Open Godot → **Import** → select `project.godot` from this repo.
3. Press **F5** to run the full game, or **F6** to run the currently open scene.

## 🌐 Web Export

This project is configured for HTML5/Web export via `export_presets.cfg`.

To rebuild the web export:
1. **Project → Export...**
2. Select the **Web** preset.
3. Click **Export Project...** and save into the `exports/` folder as `index.html`.

## 📝 Credits

Built by [your name] as part of the [Hack Club Stardance Challenge](https://stardance.hackclub.com/missions/wario-ware) "Make a WarioWare Game" mission.

Development assisted by AI tooling (Antigravity) for scaffolding, scripting, and asset generation.

## 📄 License

*(Add your license here — e.g. MIT, or leave unlicensed if just for the challenge.)*
