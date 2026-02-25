# 🐦 FlappyBird — Ready-to-Run Godot 4 Project

## ✅ How to Use This

### Step 1 — Copy these files into your Godot project folder
You already created a Godot project. Find that folder on your computer.
Copy ALL of these files into it:

```
project.godot     ← REPLACE the existing one
main.tscn
pipe.tscn
player.gd
pipe.gd
pipe_spawner.gd
score_area.gd
ui.gd
CLAUDE.md
```

> ⚠️ Replace project.godot when asked — the new one has the right screen size settings.

### Step 2 — Open in Godot
1. Open Godot Engine
2. In the Project Manager, click your FlappyBird project
3. Click "Edit" to open it

### Step 3 — Press Play
Press **F5** (or the ▶ button at the top)

If it asks "Select Main Scene" → choose **main.tscn**

### Step 4 — Play!
- Press **SPACE** to jump
- Fly through the pipes
- Score increases each pipe you pass
- Hit a pipe = Game Over (auto-restarts after 2 seconds)

---

## 🖥️ How to Use with Claude Code

Claude Code is a terminal tool that can edit these files directly.
Open your terminal in this folder and run:

```bash
claude
```

Then tell it things like:
- *"Make the game harder as the score increases"*
- *"Add a high score that saves between sessions"*
- *"Add a start screen before the game begins"*
- *"Make the pipes move faster"*
- *"Add a flapping animation to the bird"*

Claude Code will read CLAUDE.md automatically and understand the project structure.

---

## 📁 File Descriptions

| File | What it does |
|---|---|
| `project.godot` | Project settings: 720×1280 screen, canvas stretch |
| `main.tscn` | The game scene: contains Player, Ground, UI, PipeSpawner |
| `pipe.tscn` | A single pipe obstacle (top pipe + bottom pipe + score zone) |
| `player.gd` | Bird logic: gravity, jumping, game over detection |
| `pipe.gd` | Pipe moves left, deletes itself when off screen |
| `pipe_spawner.gd` | Creates a new pipe every 1.5 seconds at random heights |
| `score_area.gd` | Detects when bird flies through the gap, adds 1 point |
| `ui.gd` | Shows score number and "GAME OVER" message |
| `CLAUDE.md` | Instructions for Claude Code to understand this project |
