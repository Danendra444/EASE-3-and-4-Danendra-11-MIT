# Slime Platformer — EASE Project

A simple 2D platformer game built with Godot Engine 4.6 for the EASE Project assignment (STEAM).

## How to Play

- **A / D** or the **left/right arrow keys** — move left and right
- **W** or the **up arrow** — jump. Press it again in mid-air for a *double jump*
- **R** — restart the level

Goal: cross the platforms, avoid the slimes, and touch the flag at the end of the level. Complete all 3 levels to win.

## Features

- Character with WASD controls
- 3 levels with TileMapLayer-based platforms
- Double jump
- Camera that follows the character
- Slime enemies that move back and forth
- A win screen after all levels are completed

## Project Structure

| Folder / file | Contents |
|---|---|
| `levels/` | The 3 level scenes (`level_1` … `level_3`) |
| `player/` | Character scene & script |
| `enemy/` | Slime scene & script |
| `goal/` | End-of-level flag scene & script |
| `win.tscn` | Win screen |
| `terrain.tres` | TileSet for the platforms |
| `assets/` | Images |

## Running the Game

Open this folder in Godot Engine 4.6, then press the **Play** button. The main scene is `levels/level_1.tscn`.

## Assets

The images come from the Kenney asset pack (kenney.nl), licensed under CC0 — free to use.
