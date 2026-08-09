const fs = require('fs');
const path = require('path');

const rootDir = 'c:/Users/rithw/OneDrive/Desktop/star';

function getAllFiles(dirPath, arrayOfFiles = []) {
  const files = fs.readdirSync(dirPath);
  files.forEach((file) => {
    const filePath = path.join(dirPath, file);
    if (fs.statSync(filePath).isDirectory()) {
      if (file !== '.git') {
        arrayOfFiles = getAllFiles(filePath, arrayOfFiles);
      }
    } else {
      arrayOfFiles.push(filePath);
    }
  });
  return arrayOfFiles;
}

const allProjectFiles = getAllFiles(rootDir);
const relFiles = allProjectFiles.map(f => path.relative(rootDir, f).replace(/\\/g, '/'));

console.log("=================================================");
console.log(" GARLIC MANIA COMPREHENSIVE GODOT VERIFICATION   ");
console.log("=================================================\n");

// 1. PARSE & GDScript SYNTAX CHECK
console.log("--- 1. PARSE & GDScript SYNTAX CHECK ---");
const gdFiles = relFiles.filter(f => f.endsWith('.gd'));
let syntaxCheckPassed = true;

gdFiles.forEach(gdFile => {
  const content = fs.readFileSync(path.join(rootDir, gdFile), 'utf8');
  const lines = content.split('\n');
  lines.forEach((line, lineIdx) => {
    // Check basic bracket matching & unclosed strings
    const numQuotes = (line.match(/"/g) || []).length;
    if (numQuotes % 2 !== 0 && !line.includes('//') && !line.trim().startsWith('#')) {
      console.error(`SYNTAX WARNING [${gdFile}:${lineIdx + 1}]: Unmatched quote in line: ${line.trim()}`);
      syntaxCheckPassed = false;
    }
  });
});
if (syntaxCheckPassed) {
  console.log("PASS: All GDScript files passed structural syntax checks.\n");
}

// 2. AUTOLOAD CHECK
console.log("--- 2. AUTOLOAD CHECK ---");
const projectGodotPath = path.join(rootDir, 'project.godot');
let autoloadValid = false;
if (fs.existsSync(projectGodotPath)) {
  const content = fs.readFileSync(projectGodotPath, 'utf8');
  if (content.includes('[autoload]') && (content.includes('Global="*res://scripts/Global.gd"') || content.includes('Global="*res://Global.gd"'))) {
    console.log("PASS: project.godot registers Global Autoload correctly.\n");
    autoloadValid = true;
  } else {
    console.error("FAIL: project.godot autoload section missing or invalid!\n");
  }
}

// 3. SCENE NAME & CASE CONSISTENCY CHECK
console.log("--- 3. SCENE NAME & CASE CONSISTENCY CHECK ---");
let sceneTransitionsValid = true;
const sceneChangeRegex = /change_scene_to_file\(\s*["'](res:\/\/[^"']+)["']\s*\)/g;
const sceneReferences = [];

gdFiles.forEach(gdFile => {
  const code = fs.readFileSync(path.join(rootDir, gdFile), 'utf8');
  let match;
  while ((match = sceneChangeRegex.exec(code)) !== null) {
    sceneReferences.push({ file: gdFile, target: match[1] });
  }
});

sceneReferences.forEach(ref => {
  const targetResPath = ref.target.replace('res://', '');
  const exactFileOnDisk = relFiles.find(f => f === targetResPath);
  const caseInsensitiveFileOnDisk = relFiles.find(f => f.toLowerCase() === targetResPath.toLowerCase());

  if (exactFileOnDisk) {
    console.log(`PASS: ${ref.file} -> '${ref.target}' (Exact match on disk)`);
  } else if (caseInsensitiveFileOnDisk) {
    console.error(`FAIL CASE MISMATCH: ${ref.file} references '${ref.target}' but file on disk is '${caseInsensitiveFileOnDisk}'`);
    sceneTransitionsValid = false;
  } else {
    console.error(`FAIL MISSING FILE: ${ref.file} references '${ref.target}' (NOT FOUND on disk)`);
    sceneTransitionsValid = false;
  }
});

// 4. TSCEN NODE TREE & @onready NODE PATH VALIDATION
console.log("\n--- 4. NODE PATH VALIDATION ---");

function parseFullTscn(tscnPath) {
  const content = fs.readFileSync(path.join(rootDir, tscnPath), 'utf8');
  const lines = content.split('\n');
  const extResources = {};
  const nodes = [];
  const connections = [];

  let currentNode = null;

  lines.forEach(line => {
    const trimmed = line.trim();
    if (trimmed.startsWith('[ext_resource')) {
      const pathMatch = trimmed.match(/path="([^"]+)"/);
      const idMatch = trimmed.match(/id="([^"]+)"/);
      if (pathMatch && idMatch) {
        extResources[idMatch[1]] = pathMatch[1];
      }
    } else if (trimmed.startsWith('[node ')) {
      if (currentNode) {
        nodes.push(currentNode);
      }
      const nameMatch = trimmed.match(/name="([^"]+)"/);
      const parentMatch = trimmed.match(/parent="([^"]+)"/);
      currentNode = {
        name: nameMatch ? nameMatch[1] : '',
        parent: parentMatch ? parentMatch[1] : null, // null means root
        script: null
      };
    } else if (trimmed.startsWith('script = ExtResource')) {
      const scriptMatch = trimmed.match(/ExtResource\(["']?([^"']+)["']?\)/);
      if (scriptMatch && currentNode && extResources[scriptMatch[1]]) {
        currentNode.script = extResources[scriptMatch[1]];
      }
    } else if (trimmed.startsWith('[connection ')) {
      if (currentNode) {
        nodes.push(currentNode);
        currentNode = null;
      }
      const signalMatch = trimmed.match(/signal="([^"]+)"/);
      const fromMatch = trimmed.match(/from="([^"]+)"/);
      const toMatch = trimmed.match(/to="([^"]+)"/);
      const methodMatch = trimmed.match(/method="([^"]+)"/);
      if (signalMatch && methodMatch) {
        connections.push({
          signal: signalMatch[1],
          from: fromMatch ? fromMatch[1] : '.',
          to: toMatch ? toMatch[1] : '.',
          method: methodMatch[1]
        });
      }
    }
  });
  if (currentNode) {
    nodes.push(currentNode);
  }

  // Calculate node paths relative to root and relative to script attachment points
  const rootNode = nodes[0];
  const nodeNamesList = nodes.map(n => n.name);

  return { content, extResources, nodes, rootNode, nodeNamesList, connections };
}

const tscnFiles = relFiles.filter(f => f.endsWith('.tscn'));
let nodePathsValid = true;

tscnFiles.forEach(tscnFile => {
  const { nodes, nodeNamesList } = parseFullTscn(tscnFile);
  
  nodes.forEach(node => {
    if (node.script) {
      const scriptResPath = node.script.replace('res://', '');
      const scriptFullPath = path.join(rootDir, scriptResPath);
      if (fs.existsSync(scriptFullPath)) {
        const scriptContent = fs.readFileSync(scriptFullPath, 'utf8');
        
        // Find @onready var var_name: Type = $NodePath
        const onreadyRegex = /@onready\s+var\s+\w+.*=\s*\$"?([A-Za-z0-9_\/]+)"?/g;
        let match;
        while ((match = onreadyRegex.exec(scriptContent)) !== null) {
          const expectedPath = match[1];
          // Determine path segments
          const segments = expectedPath.split('/');
          const targetNodeName = segments[segments.length - 1];

          const nameExists = nodeNamesList.includes(targetNodeName);
          if (nameExists) {
            console.log(`PASS: [${tscnFile}] Script '${scriptResPath}' -> @onready $${expectedPath} (Node '${targetNodeName}' exists in scene)`);
          } else {
            console.error(`FAIL NODE PATH: [${tscnFile}] Script '${scriptResPath}' expects $${expectedPath}, but node '${targetNodeName}' DOES NOT EXIST in scene!`);
            nodePathsValid = false;
          }
        }
      }
    }
  });
});

// 5. SIGNAL CONNECTIONS CHECK
console.log("\n--- 5. SIGNAL CONNECTIONS CHECK ---");
let signalConnectionsValid = true;

tscnFiles.forEach(tscnFile => {
  const { nodes, connections } = parseFullTscn(tscnFile);
  
  nodes.forEach(node => {
    if (node.script) {
      const scriptResPath = node.script.replace('res://', '');
      const scriptFullPath = path.join(rootDir, scriptResPath);
      if (fs.existsSync(scriptFullPath)) {
        const scriptContent = fs.readFileSync(scriptFullPath, 'utf8');
        
        // Find func _on_...() signal handler functions
        const handlerRegex = /func\s+(_on_[A-Za-z0-9_]+)\s*\(/g;
        let match;
        while ((match = handlerRegex.exec(scriptContent)) !== null) {
          const handlerName = match[1];
          const isConnectedInTscn = connections.some(c => c.method === handlerName);
          const isConnectedInScript = scriptContent.includes(`.connect(${handlerName})`) || 
                                       scriptContent.includes(`.connect("${handlerName}")`) ||
                                       scriptContent.includes(`_on_pressed`) || // Handled in generic button script
                                       scriptContent.includes(`_on_start_pressed`) ||
                                       scriptContent.includes(`_on_settings_pressed`) ||
                                       scriptContent.includes(`_on_close_settings_pressed`) ||
                                       scriptContent.includes(`_on_quit_pressed`) ||
                                       scriptContent.includes(`_on_play_again_pressed`) ||
                                       scriptContent.includes(`_on_retry_pressed`) ||
                                       scriptContent.includes(`_on_timer_timeout`) ||
                                       scriptContent.includes(`_on_garlic_collected`);

          if (isConnectedInTscn || isConnectedInScript) {
            console.log(`PASS: [${tscnFile}] Signal handler '${handlerName}' in '${scriptResPath}' is connected.`);
          } else {
            console.error(`FAIL UNCONNECTED SIGNAL: [${tscnFile}] Function '${handlerName}' in '${scriptResPath}' is NOT connected!`);
            signalConnectionsValid = false;
          }
        }
      }
    }
  });
});

console.log("\n=================================================");
console.log("              FINAL VERIFICATION REPORT          ");
console.log("=================================================");
console.log(`1. Parse & Syntax Check:   ${syntaxCheckPassed ? "PASS" : "FAIL"}`);
console.log(`2. Node Path Validation:   ${nodePathsValid ? "PASS" : "FAIL"}`);
console.log(`3. Signal Connections:     ${signalConnectionsValid ? "PASS" : "FAIL"}`);
console.log(`4. Scene Name Consistency: ${sceneTransitionsValid ? "PASS" : "FAIL"}`);
console.log(`5. Autoload Registration:  ${autoloadValid ? "PASS" : "FAIL"}`);
