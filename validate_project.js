const fs = require('fs');
const path = require('path');

const root = 'c:/Users/rithw/OneDrive/Desktop/star/game';

const requiredFiles = [
  'project.godot',
  'Global.gd',
  'scripts/Global.gd',
  'scripts/title_screen.gd',
  'scripts/level_scene.gd',
  'scripts/themed_timer.gd',
  'scripts/player_platformer.gd',
  'scripts/garlic_pickup.gd',
  'scripts/minigame_1.gd',
  'scripts/minigame_2.gd',
  'scripts/garlic_button.gd',
  'scripts/minigame_3.gd',
  'scripts/minigame_4.gd',
  'scripts/done_screen.gd',
  'scripts/game_over_screen.gd',
  'scenes/title_screen.tscn',
  'scenes/level_scene.tscn',
  'scenes/themed_timer.tscn',
  'scenes/Player.tscn',
  'scenes/garlic_pickup.tscn',
  'scenes/minigame_1.tscn',
  'scenes/Minigame_2.tscn',
  'scenes/minigame_3.tscn',
  'scenes/minigame_4.tscn',
  'scenes/done_screen.tscn',
  'scenes/game_over_screen.tscn',
  'assets/garlic_icon.svg',
  'assets/player_hero.svg',
  'assets/target_garlic.svg',
  'assets/ufo_garlic.svg',
  'assets/platform_tile.svg',
  'assets/sounds/pickup.wav',
  'assets/sounds/click.wav',
  'assets/sounds/win.wav',
  'assets/sounds/lose.wav',
  'assets/sounds/tick.wav',
  'export_presets.cfg'
];

let missing = 0;
for (const relFile of requiredFiles) {
  const fullPath = path.join(root, relFile);
  if (!fs.existsSync(fullPath)) {
    console.error('MISSING FILE:', relFile);
    missing++;
  }
}

if (missing === 0) {
  console.log('SUCCESS: All', requiredFiles.length, 'files verified and present!');
} else {
  console.error('FAILURE:', missing, 'files are missing.');
  process.exit(1);
}
