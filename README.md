# Dungeons Together

> **Project Status:** Godot 4.8 project with a runnable HD-2D cel-shaded co-op sandbox: animated tinted pixel-art player (4 directions, idle/walk/dash), Mossy Ruins courtyard dressing (torches, campfire, ruins, plants), and a Python pixel-art asset pipeline. Design source of truth is `GDD.md`.

**Dungeons Together** is a 1–4 player HD-2D (pixel-art sprites in a cel-shaded, lit 3D world) **Co-op Action-RPG & Cozy Town-Life Sim**. Players live in a shared hub town, build friendships with each other and townsfolk, and delve into bite-sized, team-driven dungeons where cooperation directly powers combat and town growth.

---

## Overview & Core Design

### Design Pillars
- **Better Together:** Cooperation is always rewarded (combo moves, shared buffs, team puzzles, group town projects) and never punished.
- **Cozy Meets Adventure:** Balances relaxed town life (cooking, decorating, chatting, upgrading) with brisk, readable dungeon runs.
- **Friendship as Progression:** Player-to-player Bonds and NPC friendships are primary progression tracks unlocking duo abilities, town upgrades, and cosmetics.
- **Low-Friction, High-Charm:** Drop-in/drop-out co-op, shared/instanced loot (no loot ninjaing), expressive emotes, and forgiving fail states.

### Core Gameplay Loop
1. **Prep in Town:** Chat with NPCs, cook a shared meal for buffs, craft/upgrade gear, and pick a dungeon bounty or town project.
2. **Delve Together:** Run a 10–20 minute multi-room dungeon, chain co-op synergy combos, solve team puzzles, and gather relics.
3. **Return & Celebrate:** Review the **Run Recap** (revives, combos, highlights) and earn **Bond XP** + **Town Renown**.
4. **Grow the World:** Fund shared town restoration projects, customize the **Shared Guildhouse**, and unlock deeper biomes.

### Key Features
- **Combat & Roles (Classless / Gear-Driven):**
  - *Giant Hammer* — Heavy stun & crowd control
  - *Lantern Staff* — Healing & support buffs
  - *Sword & Shield* — Frontline protector
  - *Twin Daggers / Bow* — Fast DPS & status tag applicator
- **Co-op Mechanics:**
  - *Cheer & Revive:* Downed players crawl to safety; high-fiving after a room clear grants a shield.
  - *Synergy Tags:* Elemental/status tags (*Soaked*, *Sparked*, *Marked*) detonated by teammates.
  - *Team Interactions:* Dual pressure plates, multi-player chests, and traversal boosts/tethers.
- **Town & Social Systems:**
  - *Group Cooking & Side Activities:* Shared pot buffs, fishing, foraging, bug-catching, and decorating.
  - *NPC Friendships:* Gifting and requests unlock recipes, discounts, and **Buddy Companions** for solo/duo runs.
  - *Player Bond Tiers (1–4):* Progress from *Acquaintance* (faster revives) to *Buddy* (Duo Combo), *Best Friends* (passive aura & emotes), and *Soulmates / Sworn Crew* (once-per-run Second Wind).

---

## Running the Prototype

### Requirements
- **Godot 4.8+** (Forward+ renderer)

### Run Locally
1. **Clone the repository:**
   ```bash
   git clone https://github.com/Otterdays/dungeons-together.git
   cd dungeons-together
   ```
2. **Open in Godot 4.8:**
   - Import `project.godot` in Godot 4.8 and press **F5** (or run `Godot_v4.8-rc1_linux.x86_64 --path .`).
3. **Controls (Sandbox):**
   - **P1 (Keyboard):** `WASD` / Arrow keys to move, `Space` to dash, `Q` to emote, `Esc` to return to menu.
   - **P2+ (Gamepad):** Left Stick to move, `A` to dash, `RB` to emote.
   - **Online Co-op:** Use **Host Online** and **Join Online** (`127.0.0.1` for local multi-instance testing, port `7777`).

---

## Technicals & Roadmap

### Repository Contents
- `project.godot` — Godot 4.8 configuration (HD-2D nearest-neighbor filtering, Forward+, input map, autoloads)
- `autoload/` — `game_manager.gd`, `input_manager.gd`, `network_manager.gd`
- `scenes/` — `main/` (lobby), `world/` (cel-shaded sandbox courtyard), `player/` (HD-2D character), `camera/` (dynamic co-op camera), `props/` (torch, campfire, crate, barrel, rocks, pillars, ruin walls, plants), `ui/`
- `shaders/` — `cel_toon.gdshader` (stepped toon lighting), `ground_grass.gdshader` (toon ground with procedural mottled grass)
- `resources/materials/` — Shared cel-shaded `.tres` materials (stone, wood, moss, metal, path)
- `resources/player/adventurer.gd` — Generated pixel-art frame data + runtime tinted sprite-sheet builder
- `tools/` — Python/PIL asset generators (`make_player_sprites.py`, `make_plant_sprites.py`); regenerate with `python3 tools/<script>.py`
- `assets/sprites/` — Generated plant & flame PNGs (`plants/`, `flames/`)
- `GDD.md` — Full Game Design Document (high concept, mechanics, art/audio direction, MVP plan)
- `AGENTS.md` — Agent context, locked-in decisions, and development roadmap
- `README.md` — Project overview, run instructions, and roadmap

### Vertical Slice / MVP Scope
- **Dungeon:** 1 complete biome (5–7 rooms + 1 boss) with 1–2 co-op puzzle types
- **Friendship:** Player Bond Tiers 1–2, basic NPC gifting/hearts, and End-of-Run Co-op Recap
- **Multiplayer:** 2–4 player local couch co-op (shared dynamic camera) + online host-and-join co-op
- **Town:** 1 hub town with 4–5 key NPCs (Blacksmith, Cook, Shopkeeper, Guildmaster), 1 customizable Guildhouse, and 2–3 upgrade projects
- **Weapons:** 3–4 starter weapons supporting co-op synergies

### Locked-In Technical Decisions
- **Engine:** Godot 4.8 (`MultiplayerSpawner`/`MultiplayerSynchronizer`, ENet/Steam P2P + local multi-device input)
- **Camera & Art Pipeline:** HD-2D (pixel-art sprites in a cel-shaded, lit 3D world)
- **Day/Night & Stamina:** Relaxed free-roam in town; completing a dungeon run advances the day/evening
- **Combat:** Snappy real-time Zelda-lite action-adventure with forgiving co-op combos

### Next Steps
1. **Flesh out core design systems:** Detail Bond XP/perks, Synergy Tag matrix, *Mossy Ruins* room/puzzle templates, and town loop (NPCs, cooking, Guildhouse upgrades) in `GDD.md`.
2. **Vertical Slice Prototype:** Add Zelda-lite weapon combat (sword swing + hit feedback on the new sprite rig), Synergy Tag combo detonation, and a co-op switch/chest room to `scenes/world/sandbox.tscn`.
3. **Character customization pass:** Hat/outfit dye variants on top of the existing tint pipeline (`resources/player/adventurer.gd`).
