# AGENTS.md — Dungeons Together

## Project Overview
- **Title:** Dungeons Together
- **Genre:** 1–4 player HD-2D Co-op Action-RPG & Cozy Town-Life Sim
- **Stage:** Godot 4.8 project scaffolded (`GDD.md` is the design source of truth; runnable local/online HD-2D sandbox baseline in place).

## Locked-In Decisions
- **Engine:** Godot 4 (`MultiplayerSpawner`/`MultiplayerSynchronizer`, ENet/Steam P2P for online + local multi-device input).
- **Art Direction:** HD-2D hybrid—pixel-art 2D character/NPC/monster sprites in a cel-shaded, lit 3D world with angled top-down camera and stepped shadows.
- **Multiplayer:** Local couch co-op (dynamic shared camera) + online 2–4 player host-and-join co-op; solo viable with optional NPC Buddy Companion.
- **Time & Town Rhythm:** Relaxed free-roam in town (no strict Stardew clock/stamina pressure); completing a dungeon run advances the day/evening.
- **Combat & Feel:** Snappy real-time Zelda-lite action-adventure with forgiving co-op combos, Synergy Tags, and readable enemy telegraphs.

## Repository Map
- `project.godot` — Godot 4.8 project configuration (Forward+, nearest-neighbor pixel filtering, input map, autoloads).
- `autoload/` — `game_manager.gd` (day/evening phase), `input_manager.gd` (keyboard + per-gamepad couch co-op), `network_manager.gd` (ENet host/join).
- `scenes/main/` — Title & local/online lobby (`main.tscn`, `main.gd`).
- `scenes/world/` — Cel-shaded HD-2D Mossy Ruins courtyard sandbox (`sandbox.tscn`, `sandbox.gd`).
- `scenes/player/` — HD-2D pixel-sprite `CharacterBody3D`: 4-direction idle/walk animation, dash squash + dust puffs, blob shadow, `MultiplayerSynchronizer` (`player.tscn`, `player.gd`).
- `scenes/props/` — Reusable world props: `torch.tscn`/`campfire.tscn` (pixel-flame + flicker light via `fire_light.gd`), `crate`, `barrel`, `rock_mossy`, `pillar_intact/broken/fallen`, `ruin_wall`, `log_bench`, `path_stone`, plant billboards (`bush`, `grass_tuft`, `flower`, `mushroom`).
- `scenes/camera/` — Dynamic shared co-op camera (`coop_camera.tscn`, `coop_camera.gd`).
- `scenes/ui/` — Shared UI scenes.
- `shaders/cel_toon.gdshader` — Stepped toon lighting shader for 3D props and terrain.
- `shaders/ground_grass.gdshader` — Toon ground with procedural mottled grass patches.
- `resources/materials/` — Shared cel-shaded `.tres` materials (stone, stone_dark, wood, wood_dark, moss, metal, path).
- `resources/player/adventurer.gd` — GENERATED pixel-art frame data + runtime tinted sheet builder (do not hand-edit).
- `tools/` — Python/PIL asset generators: `make_player_sprites.py` (player sheet → `adventurer.gd`), `make_plant_sprites.py` (plant/flame PNGs → `assets/sprites/`).
- `assets/sprites/` — Generated PNGs: `plants/`, `flames/`.
- `GDD.md` — Source-of-truth Game Design Document.
- `README.md` — Public project overview, run instructions, and roadmap.
- `AGENTS.md` — Agent context, locked-in decisions, and development next steps.

## Local Tooling
- **Godot 4.8 Binary:** `/home/ryan/Desktop/AI/game-tools/Godot_v4.8-rc1_linux.x86_64`
- **Headless check:** `/home/ryan/Desktop/AI/game-tools/Godot_v4.8-rc1_linux.x86_64 --headless --path /home/ryan/Desktop/AI/dungeons-together --quit-after 2`
- **Headless sandbox check:** same binary + `res://scenes/world/sandbox.tscn --quit-after 4` (loads players + all props)
- **Asset regeneration:** `python3 tools/make_player_sprites.py` then `python3 tools/make_plant_sprites.py`, then `Godot --headless --path . --import` to re-import new PNGs
- **Sprite previews:** generators write contact sheets to `/tmp/opencode/dt_sprites/` for eyeballing without a display

## Next Steps for Development
1. **Flesh out core design systems (Next):** Expand `GDD.md` (or linked design specs) with concrete details for:
   - **Bond System:** XP sources, tier thresholds, exact Duo Combos, and Second Wind rules.
   - **Combat & Synergy Matrix:** Weapon movesets, status/elemental Synergy Tags, and detonation effects.
   - **Dungeon Blueprint:** Room archetypes, co-op puzzle mechanics, campfire events, and first biome (*Mossy Ruins*) enemy/boss roster.
   - **Town Loop:** Core 4–5 NPCs, gifting/heart progression, group cooking recipes, and Guildhouse/town upgrade tree.
2. **Vertical Slice Prototype:** Expand `scenes/world/sandbox.tscn` with basic Zelda-lite weapon combat, Synergy Tag combo detonation, and a simple co-op switch/chest room.

## Working Guidelines for Agents
- Treat `GDD.md` as the single source of truth; keep `AGENTS.md` and `README.md` in sync when major decisions or milestones change.
- Design every feature around the core pillars: **Better Together**, **Cozy Meets Adventure**, **Friendship as Progression**, and **Low-Friction, High-Charm**.
- Avoid loot contention or punishing fail states—all co-op mechanics should reward helping teammates.
- Keep documentation organized, sectioned, and bulleted for quick scanning.
