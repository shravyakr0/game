# 🧄 Garlic Mania

Garlic Mania is a small collection of fast-paced minigames I made in Godot 4 for the Hack Club Stardance Challenge.

I wanted to make something inspired by WarioWare, where you're given a few seconds to figure out what the game wants you to do and then actually do it before time runs out.

## 🎮 How to Play

You start with **5 garlic lives**. If you fail a minigame, you lose one garlic.

Try to make it through all the minigames before running out of garlic.

### Controls

* **Arrow keys** — move
* **Space** — jump / flap
* **Mouse** — click targets and interact with buttons

## 🕹️ The Minigames

There are currently four minigames:

### 1. Garlic Platformer

Move around the level and collect 3 garlic before the timer runs out.

### 2. Garlic Clicker

Find and click all 4 garlic targets as quickly as you can.

### 3. Space Garlic Invaders

Control the cannon and shoot down the UFOs before time runs out.

### 4. Flappy Garlic

Keep the garlic in the air, avoid the pipes, and make it to the finish.

## 🛠️ How I Made It

The game was made with **Godot 4** and **GDScript**.

I created the visual assets as SVGs and used WAV files for the sound effects.

The project is roughly organized like this:

```text
scenes/      Game scenes
scripts/     GDScript files
assets/      Images and sounds
exports/     Web build
```

## ▶️ Running the Game

You'll need **Godot 4** to run the project locally.

1. Clone the repository.
2. Open Godot.
3. Import `project.godot`.
4. Press **F5** to run the game.

You can also open individual scenes and press **F6** if you want to test a minigame on its own.

## 🌐 Web Version

There's also a Web export of the game.

The export configuration is stored in `export_presets.cfg`. If you want to create another web build in Godot:

**Project → Export → Web → Export Project**

The exported files can be placed in the `exports` folder.

## 💭 What I Worked On

A big part of this project was figuring out how to make several completely different minigames work together as one game.

I worked with timers, player movement, clicking targets, collisions, shooting, lives, scene changes, and the different game states needed to move from one minigame to the next.

Making four different minigames also gave me a chance to experiment with different parts of Godot instead of building everything around one type of gameplay.

## 🤖 AI Tools

I used AI tools during development for some scaffolding, scripting help, and asset generation. I still put the project together in Godot and tested the game myself.

## 📝 Credits

Made by **Shravya** for the Hack Club Stardance Challenge's **"Make a WarioWare Game"** mission.

[Hack Club Stardance](https://stardance.hackclub.com/missions/wario-ware)
