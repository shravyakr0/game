const fs = require('fs');
const path = require('path');

const assetsDir = 'c:/Users/rithw/OneDrive/Desktop/star/assets';
const soundsDir = path.join(assetsDir, 'sounds');

fs.mkdirSync(assetsDir, { recursive: true });
fs.mkdirSync(soundsDir, { recursive: true });

// Helper to write raw 16-bit mono WAV PCM sound file
function generateWav(filename, sampleRate, durationSec, freqFn) {
  const numSamples = Math.floor(sampleRate * durationSec);
  const dataSize = numSamples * 2;
  const buffer = Buffer.alloc(44 + dataSize);

  // RIFF header
  buffer.write('RIFF', 0);
  buffer.writeUInt32LE(36 + dataSize, 4);
  buffer.write('WAVE', 8);
  buffer.write('fmt ', 12);
  buffer.writeUInt32LE(16, 16); // subchunk1 size
  buffer.writeUInt16LE(1, 20);  // PCM format
  buffer.writeUInt16LE(1, 22);  // mono
  buffer.writeUInt32LE(sampleRate, 24);
  buffer.writeUInt32LE(sampleRate * 2, 28); // byte rate
  buffer.writeUInt16LE(2, 32);  // block align
  buffer.writeUInt16LE(16, 34); // bits per sample

  // data header
  buffer.write('data', 36);
  buffer.writeUInt32LE(dataSize, 40);

  for (let i = 0; i < numSamples; i++) {
    const t = i / sampleRate;
    const sample = freqFn(t, durationSec, i);
    const intSample = Math.max(-32768, Math.min(32767, Math.floor(sample * 32767)));
    buffer.writeInt16LE(intSample, 44 + i * 2);
  }

  fs.writeFileSync(path.join(soundsDir, filename), buffer);
}

// 1. pickup.wav (Happy ascending chime)
generateWav('pickup.wav', 22050, 0.25, (t, dur) => {
  const freq = 440 + t * 2400;
  const env = Math.max(0, 1 - t / dur);
  return Math.sin(2 * Math.PI * freq * t) * env * 0.6;
});

// 2. click.wav (Punchy pop button click)
generateWav('click.wav', 22050, 0.1, (t, dur) => {
  const freq = 800 - t * 4000;
  const env = Math.max(0, 1 - t / dur);
  return (Math.sin(2 * Math.PI * Math.max(100, freq) * t) + (Math.random() - 0.5) * 0.2) * env * 0.7;
});

// 3. win.wav (Fanfare victory chord)
generateWav('win.wav', 22050, 0.6, (t, dur) => {
  const note = Math.floor(t * 8);
  const freqs = [523.25, 659.25, 783.99, 1046.50, 1046.50, 1046.50, 1318.51, 1567.98];
  const f = freqs[Math.min(note, freqs.length - 1)];
  const env = Math.max(0, 1 - (t % 0.075) / 0.075);
  return (Math.sin(2 * Math.PI * f * t) + 0.3 * Math.sin(4 * Math.PI * f * t)) * env * 0.5;
});

// 4. lose.wav (Sad descending tone)
generateWav('lose.wav', 22050, 0.5, (t, dur) => {
  const freq = Math.max(80, 400 - t * 600);
  const env = Math.max(0, 1 - t / dur);
  return (Math.sin(2 * Math.PI * freq * t) + 0.5 * (Math.random() - 0.5)) * env * 0.6;
});

// 5. tick.wav (Mechanical timer tick)
generateWav('tick.wav', 22050, 0.05, (t, dur) => {
  const env = Math.max(0, 1 - t / dur);
  return (Math.sin(2 * Math.PI * 1800 * t) + (Math.random() - 0.5) * 0.5) * env * 0.5;
});

console.log('Audio WAV files generated!');

// SVG Graphics
const garlicIconSvg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <defs>
    <radialGradient id="bgGlow" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#fff7d6" />
      <stop offset="100%" stop-color="#ffd000" stop-opacity="0" />
    </radialGradient>
    <linearGradient id="garlicGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#ffffff" />
      <stop offset="50%" stop-color="#f3f0e6" />
      <stop offset="100%" stop-color="#dcd4c0" />
    </linearGradient>
    <linearGradient id="stemGrad" x1="0%" y1="100%" x2="0%" y2="0%">
      <stop offset="0%" stop-color="#4caf50" />
      <stop offset="100%" stop-color="#81c784" />
    </linearGradient>
  </defs>
  <circle cx="64" cy="64" r="60" fill="url(#bgGlow)" opacity="0.5" />
  <path d="M58,35 C56,20 62,10 64,8 C66,10 72,20 70,35 Z" fill="url(#stemGrad)" stroke="#2e7d32" stroke-width="2" />
  <path d="M64,28 C85,28 106,50 106,76 C106,102 87,116 64,116 C41,116 22,102 22,76 C22,50 43,28 64,28 Z" fill="url(#garlicGrad)" stroke="#5d4037" stroke-width="3" />
  <path d="M64,28 C50,45 42,75 48,114" fill="none" stroke="#bcaaa4" stroke-width="2.5" />
  <path d="M64,28 C78,45 86,75 80,114" fill="none" stroke="#bcaaa4" stroke-width="2.5" />
  <ellipse cx="52" cy="68" rx="4.5" ry="6.5" fill="#2c1e19" />
  <ellipse cx="76" cy="68" rx="4.5" ry="6.5" fill="#2c1e19" />
  <circle cx="50.5" cy="65.5" r="1.8" fill="#ffffff" />
  <circle cx="74.5" cy="65.5" r="1.8" fill="#ffffff" />
  <ellipse cx="44" cy="75" rx="5" ry="3" fill="#ff8a80" opacity="0.7" />
  <ellipse cx="84" cy="75" rx="5" ry="3" fill="#ff8a80" opacity="0.7" />
  <path d="M58,76 Q64,84 70,76" fill="none" stroke="#2c1e19" stroke-width="2.5" stroke-linecap="round" />
</svg>`;

const playerHeroSvg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <defs>
    <linearGradient id="bodyGrad" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="#ffffff" />
      <stop offset="100%" stop-color="#e0e0e0" />
    </linearGradient>
    <linearGradient id="headbandGrad" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#ff1744" />
      <stop offset="100%" stop-color="#d50000" />
    </linearGradient>
  </defs>
  <path d="M64,20 C88,20 108,45 108,74 C108,102 88,118 64,118 C40,118 20,102 20,74 C20,45 40,20 64,20 Z" fill="url(#bodyGrad)" stroke="#212121" stroke-width="4" />
  <path d="M22,50 Q64,42 106,50 L108,62 Q64,54 20,62 Z" fill="url(#headbandGrad)" stroke="#8e0000" stroke-width="2" />
  <path d="M104,56 L124,48 L116,66 L126,80 L106,64 Z" fill="#d50000" stroke="#8e0000" stroke-width="2" />
  <polygon points="42,66 58,70 44,74" fill="#212121" />
  <polygon points="86,66 70,70 84,74" fill="#212121" />
  <circle cx="50" cy="70" r="2" fill="#fff" />
  <circle cx="78" cy="70" r="2" fill="#fff" />
  <path d="M56,86 Q64,82 72,86" fill="none" stroke="#212121" stroke-width="3" stroke-linecap="round" />
  <ellipse cx="44" cy="118" rx="12" ry="7" fill="#37474f" stroke="#212121" stroke-width="2" />
  <ellipse cx="84" cy="118" rx="12" ry="7" fill="#37474f" stroke="#212121" stroke-width="2" />
</svg>`;

const targetGarlicSvg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <circle cx="64" cy="64" r="60" fill="#ff5722" opacity="0.2" />
  <circle cx="64" cy="64" r="52" fill="none" stroke="#ff5722" stroke-width="4" stroke-dasharray="10 6" />
  <path d="M64,28 C85,28 104,48 104,74 C104,100 86,114 64,114 C42,114 24,100 24,74 C24,48 43,28 64,28 Z" fill="#fff8e1" stroke="#e65100" stroke-width="3.5" />
  <circle cx="64" cy="70" r="16" fill="#ff3d00" />
  <circle cx="64" cy="70" r="8" fill="#ffffff" />
</svg>`;

const ufoGarlicSvg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="128" height="128">
  <path d="M40,64 C40,36 88,36 88,64 Z" fill="#00e676" opacity="0.8" stroke="#00a152" stroke-width="3" />
  <path d="M64,42 C72,42 78,52 78,64 C78,72 70,76 64,76 C58,76 50,72 50,64 C50,52 56,42 64,42 Z" fill="#ffffff" />
  <ellipse cx="64" cy="68" rx="60" ry="18" fill="#7c4dff" stroke="#3f1dcb" stroke-width="4" />
  <circle cx="24" cy="68" r="5" fill="#ffeb3b" />
  <circle cx="44" cy="74" r="5" fill="#00e5ff" />
  <circle cx="64" cy="76" r="5" fill="#ff4081" />
  <circle cx="84" cy="74" r="5" fill="#00e5ff" />
  <circle cx="104" cy="68" r="5" fill="#ffeb3b" />
</svg>`;

const platformTileSvg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 64" width="128" height="64">
  <rect x="0" y="0" width="128" height="64" rx="8" fill="#303f9f" stroke="#7986cb" stroke-width="4" />
  <rect x="8" y="8" width="112" height="14" rx="4" fill="#5c6bc0" />
  <line x1="32" y1="22" x2="32" y2="64" stroke="#1a237e" stroke-width="3" />
  <line x1="64" y1="22" x2="64" y2="64" stroke="#1a237e" stroke-width="3" />
  <line x1="96" y1="22" x2="96" y2="64" stroke="#1a237e" stroke-width="3" />
  <line x1="0" y1="42" x2="128" y2="42" stroke="#1a237e" stroke-width="3" />
</svg>`;

fs.writeFileSync(path.join(assetsDir, 'garlic_icon.svg'), garlicIconSvg);
fs.writeFileSync(path.join(assetsDir, 'player_hero.svg'), playerHeroSvg);
fs.writeFileSync(path.join(assetsDir, 'target_garlic.svg'), targetGarlicSvg);
fs.writeFileSync(path.join(assetsDir, 'ufo_garlic.svg'), ufoGarlicSvg);
fs.writeFileSync(path.join(assetsDir, 'platform_tile.svg'), platformTileSvg);

console.log('SVG Vector Graphic Assets created!');
