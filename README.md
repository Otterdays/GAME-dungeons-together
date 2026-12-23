<div align="center">

<img src="./assets/hero-banner.svg" alt="Dungeons Together — 1–4 player HD-2D cel-shaded co-op action-RPG and cozy town-life sim" width="100%" />

# Dungeons Together

**A 1–4 player HD-2D cel-shaded co-op action-RPG and cozy town-life sim built in Godot 4.8 — pixel-art adventurers in a lit 3D world where friendship drives progression.**

[![Godot](https://img.shields.io/badge/Godot-4.8_Forward%2B-38BDF8?style=for-the-badge&labelColor=0F172A&logo=godotengine&logoColor=white)](./project.godot)
[![Players](https://img.shields.io/badge/Players-1--4_Co--op-10B981?style=for-the-badge&labelColor=0F172A)](#core-gameplay-loop)
[![Style](https://img.shields.io/badge/Style-HD--2D_Cel-F5C454?style=for-the-badge&labelColor=0F172A)](#highlights)
[![Stars](https://img.shields.io/github/stars/Otterdays/GAME-dungeons-together?style=for-the-badge&labelColor=0F172A&color=E87873&logo=github&logoColor=white)](https://github.com/Otterdays/GAME-dungeons-together/stargazers)
[![Last Commit](https://img.shields.io/github/last-commit/Otterdays/GAME-dungeons-together?style=for-the-badge&labelColor=0F172A&color=948FE3)](https://github.com/Otterdays/GAME-dungeons-together/commits)

<p align="center">
  <a href="#highlights">Highlights</a> &nbsp;·&nbsp;
  <a href="#core-gameplay-loop">Core Loop</a> &nbsp;·&nbsp;
  <a href="#quick-start">Quick Start</a> &nbsp;·&nbsp;
  <a href="#controls">Controls</a> &nbsp;·&nbsp;
  <a href="#project-structure">Structure</a> &nbsp;·&nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

</div>

---

## Highlights

> [!NOTE]
> **Current Status:** Runnable Godot 4.8 HD-2D cel-shaded co-op sandbox featuring animated tinted pixel-art players, a dynamic shared camera, local & ENet online lobby flow, Mossy Ruins courtyard props, and a Python/PIL sprite pipeline. Design source of truth lives in [`GDD.md`](./GDD.md).

| Pillar | What It Means in Play |
| :--- | :--- |
| **Better Together** | Cooperation is always rewarded through Synergy Tag combos, cheer/revive mechanics, shared buffs, and team puzzles — never punished. |
| **Cozy Meets Adventure** | Relaxed free-roam town life (cooking, decorating, gifting) paired with brisk 10–20 minute multi-room dungeon runs. |
| **Friendship as Progression** | Player Bond Tiers (1–4) and NPC friendships unlock Duo Combos, passive auras, recipes, town upgrades, and Buddy Companions. |
| **Low-Friction, High-Charm** | Drop-in/drop-out co-op, shared/instanced loot with zero loot ninjaing, expressive emotes, and forgiving fail states. |
| **HD-2D Cel-Shaded Pipeline** | Nearest-neighbor pixel-art sprites inside a lit, stepped-toon 3D world with procedural mottled grass and flickering pixel flames. |
| **Local + Online Multiplayer** | Couch co-op via keyboard + per-gamepad input (`InputManager`) and ENet host/join co-op on port `7777` (`NetworkManager`). |

---

## Core Gameplay Loop

```mermaid
flowchart LR
    A["Prep in Town"] --> B["Delve Together"]
    B --> C["Run Recap & Bonds"]
    C --> D["Grow the Guildhouse"]
    D --> A
```

1. **Prep in Town:** Chat with NPCs, cook a shared meal for buffs, upgrade gear, and pick a dungeon bounty or town project.
2. **Delve Together:** Run a 10–20 minute dungeon, chain co-op **Synergy Tags** (*Soaked*, *Sparked*, *Marked*), solve dual pressure-plate puzzles, and gather relics.
3. **Return & Celebrate:** Review the **Run Recap** (revives, combos, highlights) and earn **Bond XP** + **Town Renown**.
4. **Grow the World:** Fund shared town restoration projects, customize the **Shared Guildhouse**, and unlock deeper biomes.

### Planned Weapon Roles (Classless / Gear-Driven)

- **Giant Hammer** — Heavy stun and crowd control.
- **Lantern Staff** — Healing and support buffs.
- **Sword & Shield** — Frontline protector.
- **Twin Daggers / Bow** — Fast DPS and status-tag applicator.

---

## Quick Start

### Prerequisites

- **Godot 4.8+** (Forward+ renderer)
- **Python 3** with Pillow (`PIL`) — *only needed to regenerate pixel-art sprites*

### Run the Sandbox

```bash
git clone https://github.com/Otterdays/GAME-dungeons-together.git
cd GAME-dungeons-together
```

Open `project.godot` in **Godot 4.8** and press **F5** to launch the title/lobby scene (`res://scenes/main/main.tscn`).

<details>
<summary><strong>CLI Launch &amp; Asset Regeneration</strong></summary>

```bash
# Run directly from the command line
Godot_v4.8-rc1_linux.x86_64 --path .

# Headless smoke check of the sandbox scene
Godot_v4.8-rc1_linux.x86_64 --headless --path . res://scenes/world/sandbox.tscn --quit-after 4

# Regenerate player, plant, and flame pixel-art sprites
python3 tools/make_player_sprites.py
python3 tools/make_plant_sprites.py
Godot_v4.8-rc1_linux.x86_64 --headless --path . --import
```

</details>

---

## Controls

| Action | Keyboard (P1) | Gamepad (P2+) |
| :--- | :--- | :--- |
| **Move** | `WASD` / Arrow Keys | Left Stick |
| **Dash** | `Space` | `A` |
| **Emote** | `Q` | `RB` |
| **Attack / Skill** *(mapped)* | `J` / LMB · `K` / RMB | — |
| **Interact** *(mapped)* | `E` | — |
| **Menu / Back** | `Esc` | — |

> [!TIP]
> **Testing Online Co-op Locally:** Launch two instances, choose **Host Online** on one, and **Join Online** pointing to `127.0.0.1` (default ENet port `7777`, up to 4 players).

---

## Project Structure

```text
GAME-dungeons-together/
├── assets/
│   ├── audio/                        # Audio assets placeholder
│   ├── hero-banner.svg               # GitHub-safe SVG hero banner
│   ├── models/                       # 3D model assets placeholder
│   └── sprites/
│       ├── flames/                   # Generated pixel-flame PNG frames (flame_0–2)
│       └── plants/                   # Generated plant PNGs (bush, flower, grass, mushroom)
├── autoload/
│   ├── game_manager.gd               # Day/evening phase & local player count state
│   ├── input_manager.gd              # Keyboard + per-gamepad couch co-op routing
│   └── network_manager.gd            # ENet host/join session manager (port 7777)
├── resources/
│   ├── bonds/                        # Bond system resources placeholder
│   ├── materials/                    # Shared cel-shaded .tres materials
│   ├── npcs/                         # NPC data placeholder
│   ├── player/
│   │   └── adventurer.gd             # Generated pixel frame data & runtime tint builder
│   └── weapons/                      # Weapon resources placeholder
├── scenes/
│   ├── camera/                       # Dynamic shared co-op camera (coop_camera)
│   ├── main/                         # Title & local/online lobby screen
│   ├── player/                       # HD-2D CharacterBody3D rig & MultiplayerSynchronizer
│   ├── props/                        # Mossy Ruins props (torch, campfire, ruins, plants)
│   ├── ui/                           # Shared UI scenes placeholder
│   └── world/                        # Cel-shaded sandbox courtyard (sandbox.tscn)
├── shaders/
│   ├── cel_toon.gdshader             # Stepped toon lighting shader for 3D props
│   └── ground_grass.gdshader         # Procedural mottled toon grass ground shader
├── tools/
│   ├── make_plant_sprites.py         # Python/PIL plant & flame sprite generator
│   └── make_player_sprites.py        # Python/PIL player sprite sheet generator
├── AGENTS.md                         # Agent context, locked-in decisions & tooling notes
├── GDD.md                            # Source-of-truth Game Design Document
├── icon.svg                          # Godot project icon
├── project.godot                     # Godot 4.8 Forward+ config, input map & autoloads
└── README.md                         # Project overview & quick start
```

---

## Roadmap

- **Vertical Slice Dungeon:** 1 complete *Mossy Ruins* biome (5–7 rooms + 1 boss) with co-op switch/chest puzzles.
- **Combat & Synergies:** Zelda-lite weapon swings, hit feedback, and elemental Synergy Tag detonations in `scenes/world/sandbox.tscn`.
- **Friendship & Town Loop:** Player Bond Tiers 1–2, 4–5 hub NPCs with gifting/hearts, group cooking buffs, and Guildhouse upgrades.
- **Customization Pass:** Hat and outfit dye variants layered on top of `resources/player/adventurer.gd`.

See [`GDD.md`](./GDD.md) for the full design specification and [`AGENTS.md`](./AGENTS.md) for locked-in technical decisions.

---

<div align="center">

<sub>No license file is currently included in this repository. &nbsp;·&nbsp; <a href="#dungeons-together">Back to top</a></sub>

</div>
