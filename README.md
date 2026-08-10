# 🧄 Garlic Mania

Garlic Mania is a small collection of fast-paced minigames I made in Godot 4 for the Hack Club Stardance Challenge.

The idea was to make something inspired by WarioWare, where each minigame gives you a short amount of time to figure out what to do and complete it.

## 🎮 How to Play

You start with **5 garlic lives**. Each time you fail a minigame, you lose one garlic.

The goal is to get through all of the minigames without losing all of your lives.

### Controls

* **Arrow keys** — move
* **Space** — jump / flap
* **Mouse** — click and interact with targets and buttons

## 🕹️ The Minigames

There are four minigames in the current version:

### 1. Garlic Platformer

Move around the level and collect 3 garlic before the timer reaches zero.

### 2. Garlic Clicker

Click all 4 garlic targets as quickly as possible.

### 3. Space Garlic Invaders

Control the cannon and shoot the UFOs before the timer runs out.

### 4. Flappy Garlic

Keep the garlic in the air and get through the pipes to reach the finish.

## 🛠️ How I Made It

The game was made in **Godot 4** using **GDScript**.

I also made the game's visual assets as SVGs and used WAV files for the sound effects.

The main folders in the project are:

```text
scenes/      game scenes
scripts/     GDScript files
assets/      images and sounds
exports/     web build
```

## ▶️ Running the Game

You'll need Godot 4 installed.

1. Clone this repository.
2. Open Godot.
3. Import the `project.godot` file.
4. Press **F5** to start the game.

You can also open individual scenes and use **F6** to test them separately.

## 🌐 Web Version

The project also has a Web export.

The export settings are stored in `export_presets.cfg`. To make a new web build in Godot, open:

**Project → Export → Web → Export Project**

and export it to the `exports` folder.

## 💭 What I Worked On

Most of the project was about getting the individual minigames working and then making them fit together into one game.

I had to work with things like timers, player movement, clicking targets, collision with obstacles, shooting, lives, and switching between different scenes.

Making several completely different minigames was also a good way for me to practice different parts of Godot instead of building one large level.

## 🤖 AI Tools

I used AI tools during development for some scaffolding, scripting help, and asset generation. I still put the project together and tested the game in Godot myself.

## 📝 Credits

Made by **[Shravya]** for the Hack Club Stardance Challenge's **"Make a WarioWare Game"** mission.

Hack Club Stardance: https://stardance.hackclub.com/missions/wario-ware
