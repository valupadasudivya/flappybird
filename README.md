# Flappy Bird — by Divya Valapadasu

A premium Flappy Bird game built with **Godot Engine 4.3+**, featuring fully procedural graphics, synth audio, difficulty scaling, and persistent high scores — all in a clean, zero-dependency project.

## Features

- **Procedural Graphics** — Gradient sky, parallax clouds, metallic gradient pipes with caps, animated bird with wing flap
- **Synth Audio** — Flap chirp, score ding, and death buzz generated from code (no audio files needed)
- **Start Screen** — Title, creator credit, best score display, and START GAME button
- **Game Over Screen** — Score, best score, medal system (Bronze → Platinum), PLAY AGAIN button
- **Difficulty Scaling** — Pipes speed up and gap narrows as your score increases
- **Persistent High Score** — Best score saved to disk between sessions
- **Screen Shake** — Camera shake on death for game feel
- **Score Pop Animation** — Score label bounces on each point earned

## Controls

| Input | Action |
|-------|--------|
| **Space** | Flap (during gameplay) |
| **Left Click** | Flap (during gameplay) |
| **START GAME** button | Begin playing |
| **PLAY AGAIN** button | Restart after game over |

## How to Run

1. Install [Godot Engine 4.3+](https://godotengine.org/download)
2. Open Godot → **Import** → Select this project folder
3. Press **F5** to play

## How to Export

1. **Project → Export** → Add preset (Windows / macOS / Linux / Web)
2. Download export templates if prompted
3. Click **Export Project**

## Medal System

| Medal | Score Required |
|-------|---------------|
| **Platinum** | 40+ |
| **Gold** | 20+ |
| **Silver** | 10+ |
| **Bronze** | 5+ |

## Project Structure

```
├── project.godot       # Engine configuration
├── main.tscn           # Main scene (all nodes)
├── main.gd             # Game coordinator
├── bird.gd             # Bird physics, input, drawing
├── pipe.gd             # Pipe movement, collision, drawing
├── pipe.tscn           # Pipe scene (collision + score area)
├── ui.gd               # UI controller (menus, scoring, medals)
├── background.gd       # Gradient sky + parallax clouds
├── camera.gd           # Screen shake on death
├── audio_manager.gd    # Synth audio generation
└── README.md           # This file
```

## Credits

Created by **Divya Valapadasu**
