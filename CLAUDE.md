# FlappyBird — Claude Code Project Instructions

## Project Structure
```
FlappyBird/
├── project.godot       ← Godot project config (720x1280, canvas_items stretch)
├── main.tscn           ← Main scene (root scene, contains everything)
├── pipe.tscn           ← Pipe obstacle scene (spawned by PipeSpawner)
├── player.gd           ← Bird physics: gravity, jump, game over detection
├── pipe.gd             ← Pipe movement: scrolls left, deletes when off screen
├── pipe_spawner.gd     ← Timer-based pipe spawning at random heights
├── score_area.gd       ← Detects when player passes through pipe gap
├── ui.gd               ← Score display and game over label
└── CLAUDE.md           ← This file
```

## How to Run
Open Godot 4, click "Import", select this folder, then press F5.

## Key Design Decisions
- Screen: 720×1280 portrait, canvas_items stretch (scales to any screen)
- Bird is a CharacterBody2D at position (150, 640)
- Pipes are instanced from pipe.tscn, spawned at x=900, random y=300–950
- Gap between top and bottom pipe is ~200px (top at y-350, bottom at y+350)
- Score area is a thin Area2D strip in the gap — fires `add_score()` via group "ui"
- Game over: bird hits pipe (slide collision) or goes off screen (y > 1400 or y < -100)
- Restart: 2 second delay via `await`, then `reload_current_scene()`

## Scripts Overview

### player.gd
- `gravity = 1200.0` — falls fast, feels snappy
- `jump_force = -400.0` — upward impulse on ui_accept (SPACE/Enter)
- `alive` flag prevents double game-over triggers
- Rotates bird sprite based on velocity.y for visual feedback

### pipe.gd
- Moves left at `speed = 250.0` px/sec
- `queue_free()` when x < -200 (off screen)

### pipe_spawner.gd  
- Timer fires every 1.5 seconds
- `pipe_scene` must be set in Inspector to pipe.tscn
- Random Y keeps game interesting

### score_area.gd
- `scored` flag prevents double-counting
- Calls `get_tree().call_group("ui", "add_score")`

### ui.gd
- In group "ui" — receives `add_score()` and `show_game_over()` calls
- `$ScoreLabel` displays current score
- `$GameOverLabel` hidden until game over

## Common Tasks for Claude Code

### "Make the game harder over time"
In `pipe_spawner.gd`, decrease `SpawnTimer.wait_time` as score increases:
```gdscript
func _on_timer_timeout():
    var pipe = pipe_scene.instantiate()
    pipe.position = Vector2(900, randf_range(300, 950))
    # Speed up pipes as score increases
    pipe.speed = 250.0 + (get_tree().call_group_flags(0, "ui", "get_score") * 5)
    get_parent().add_child(pipe)
    # Slowly decrease spawn interval
    $SpawnTimer.wait_time = max(0.8, $SpawnTimer.wait_time - 0.01)
```

### "Add a high score"
In `ui.gd`, add FileAccess save/load for high score.

### "Add flap sound"
Add AudioStreamPlayer to Player node, call `.play()` in player.gd on jump.

### "Make pipes look nicer"
Replace ColorRect nodes in pipe.tscn with Sprite2D nodes using actual textures.
