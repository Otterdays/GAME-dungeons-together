# Dungeons Together

> **Project Status:** Pre-production / Design Document stage. This repository currently houses the Game Design Document (`GDD.md`) for **Dungeons Together**; no game engine, source code, or playable build exists yet.

**Dungeons Together** is a 1–4 player top-down (2.5D cel-shaded) **Co-op Action-RPG & Cozy Town-Life Sim**. Players live in a shared hub town, build friendships with each other and townsfolk, and delve into bite-sized, team-driven dungeons where cooperation directly powers combat and town growth.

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

## Usage & Installation

Because this repository is currently **design documentation only**, there is no executable application, package, or runtime to install.

### Viewing the Project Locally
1. **Clone the repository:**
   ```bash
   git clone https://github.com/Otterdays/dungeons-together.git
   cd dungeons-together
   ```
2. **Read the Game Design Document:**
   - Open `GDD.md` in any Markdown viewer, IDE, or on GitHub.

### Future Build Setup
- Once a game engine and networking stack are selected, build and run instructions for the vertical-slice prototype will be added here.

---

## Technicals & Roadmap

### Repository Contents
- `.gitignore` — Ignores OS, editor, log, and common game-engine build artifacts
- `GDD.md` — Full Game Design Document (high concept, mechanics, art/audio direction, MVP plan)
- `README.md` — Project overview, usage instructions, and technical roadmap

### Vertical Slice / MVP Scope
- **Dungeon:** 1 complete biome (5–7 rooms + 1 boss) with 1–2 co-op puzzle types
- **Friendship:** Player Bond Tiers 1–2, basic NPC gifting/hearts, and End-of-Run Co-op Recap
- **Multiplayer:** 2–4 player online co-op (host-and-join lobby)
- **Town:** 1 hub town with 4–5 key NPCs (Blacksmith, Cook, Shopkeeper, Guildmaster), 1 customizable Guildhouse, and 2–3 upgrade projects
- **Weapons:** 3–4 starter weapons supporting co-op synergies

### Open Technical Decisions
- **Camera & Art Pipeline:** Full 3D cel-shaded models vs. 2D sprites in a 3D world (HD-2D / *Cult of the Lamb* style)
- **Day/Night & Stamina:** Strict daily clock/stamina vs. relaxed free-roam time where dungeon runs advance the day
- **Engine:** Godot vs. Unity vs. Unreal (Godot or Unity noted as strong fits for 2.5D cel-shaded indie co-op)
- **Networking Model:** Peer-to-peer / Steam lobby vs. dedicated servers
