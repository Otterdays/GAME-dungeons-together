# Dungeons Together — Game Design Document (GDD)

## 1. High Concept
- **Title:** Dungeons Together
- **Genre:** Top-down Co-op Action-RPG / Cozy Town-Life Sim
- **Players:** 1–4 players (local couch co-op with shared camera + online co-op; solo viable with optional NPC companion)
- **Visual Style:** HD-2D hybrid—crisp pixel-art character and enemy sprites set inside a charming, cel-shaded 3D lit world with angled top-down camera, soft stepped shadows, and warm storybook lighting.
- **Engine:** Godot 4
- **Elevator Pitch:** A cozy, cel-shaded world where you and your friends live in a bustling town and delve into playful, team-driven dungeons—where helping each other, hanging out, and building friendships directly powers your adventures and grows the town.

---

## 2. Design Pillars
- **Better Together:** Every core system rewards cooperation—combo moves, shared buffs, team puzzles, and group town projects—never punishing players for bringing friends.
- **Cozy Meets Adventure:** Seamlessly balance relaxed town life (cooking, decorating, chatting, upgrading) with brisk, readable top-down dungeon delves.
- **Friendship as Progression:** Relationships—both between players and with townsfolk—are a primary progression track, unlocking duo abilities, town upgrades, and cosmetics.
- **Low-Friction, High-Charm:** Drop-in/drop-out co-op, generous loot sharing, expressive emotes, and forgiving fail states keep sessions light and joyful.

---

## 3. Core Gameplay Loop
1. **Prep in Town:** Chat with townsfolk, cook a shared meal for buffs, craft/upgrade gear, and pick a dungeon bounty or town project.
2. **Delve Together:** Explore a multi-room dungeon, fight enemies using co-op combos, solve light team puzzles, and gather materials and relics.
3. **Return & Celebrate:** Bring loot back to town, trigger a quick "Run Recap" (highlighting co-op moments like revives and combos), and earn **Bond XP** + **Town Renown**.
4. **Grow the World:** Spend resources on shared town upgrades, unlock new NPC shops/hangouts, customize your shared Guildhouse, and open deeper dungeon biomes.

---

## 4. World Structure

### The Overworld & Town (Hub)
- **Central Hub Town:** A lively, explorable town with shops, a blacksmith, a tavern/kitchen, a bounty board, and a customizable **Shared Guildhouse**.
- **Relaxed Day Cycle:** Free-roam in town with no strict clock or stamina pressure; completing a dungeon run advances the day/evening, refreshing shops, NPC schedules, and town events.
- **Living Schedule:** Townsfolk shift routines between day and evening, offer quests, react to town growth, and host milestone festivals.
- **Co-op Town Activities:**
  - **Group Cooking:** Players toss ingredients into a shared pot; timing or ingredient combos boost dungeon buffs.
  - **Town Restoration Projects:** Collective resource donations repair bridges, unlock gardens, open new shops, and visually transform the town.
  - **Cozy Side Activities:** Fishing, foraging, bug-catching, and decorating—each grants small bonus yields when done near a friend.

### Dungeons
- **Structure:** Bite-sized runs (10–20 minutes) built from hand-crafted room templates arranged into branching paths (combat rooms, treasure vaults, puzzle shrines, rest campfires, boss arena).
- **Biomes (Examples):**
  - *Mossy Ruins* (sunlit overgrown stone, slimes, vine puzzles)
  - *Lantern Caverns* (glowing crystals, bats, light-mirror mechanics)
  - *Clockwork Bakery / Sunken Mill* (whimsical hazards, gear switches)
- **Rest Campfires:** Mid-dungeon safe rooms where players heal, swap trinkets, eat snacks, and trigger quick campfire banter/emotes for a temporary morale buff.

---

## 5. Co-op & Friendship Systems (Core Hook)

### Player-to-Player Bond System
- **Bond XP:** Earned automatically by fighting near each other, reviving allies, landing combo attacks, sharing food, gifting items, and completing runs together.
- **Bond Perks (Unlockable Tiers):**
  - *Tier 1 (Acquaintance):* Faster revives + proximity movement speed boost.
  - *Tier 2 (Buddy):* Unlock **Duo Combo**—charging a shared meter lets two players trigger a flashy team attack or shield burst.
  - *Tier 3 (Best Friends):* Shared passive aura (e.g., bonus crit or regen when nearby) + unique high-five/dance emotes.
  - *Tier 4 (Soulmates / Sworn Crew):* Custom Guildhouse banner, matching outfit dye, and a once-per-run "Second Wind" auto-save if a bonded partner is close.

### Co-op Mechanics in Dungeons
- **Synergy Tags:** Attacks apply simple elemental/status tags (e.g., *Soaked*, *Sparked*, *Marked*); a teammate hitting a tagged enemy detonates a bonus effect.
- **Team Interactions:** Dual pressure plates, heavy treasure chests that open faster with 2+ players, and boost-tosses or tether mechanics for light traversal puzzles.
- **Cheer & Revive:** Downed players can crawl to safety; teammates revive them by holding interact (or tossing a healing snack). High-fiving after a room clear grants a small shield.
- **Generous Loot:** All materials and currency are shared or instanced per player—zero loot ninjaing.

### Townspeople Friendships
- **Gifting & Requests:** Bring dungeon relics or crafted goods to NPCs to raise friendship hearts.
- **Friendship Rewards:** New crafting recipes, shop discounts, town cosmetic unlocks, and the option to invite an NPC as a **Buddy Companion** (especially helpful for solo or duo players).

---

## 6. Combat & Character Progression
- **Combat Feel:** Snappy real-time action-adventure (Zelda-lite) with crisp hit feedback, readable enemy telegraphs, and forgiving co-op combos.
- **Controls:** Responsive top-down movement, primary attack, dash/dodge, weapon skill, and interact/emote (full gamepad + keyboard/mouse support for couch and online play).
- **Classless / Gear-Driven Roles:** Swapping weapons changes your role on the fly so friends can easily complement each other:
  - *Sword & Shield* (Frontline / Protector)
  - *Lantern Staff* (Healer / Support buffs)
  - *Twin Daggers / Bow* (Fast DPS / Tag applicator)
  - *Giant Hammer* (Heavy stun / Crowd control)
- **Horizontal + Cozy Progression:** Gear upgrades, equippable **Charms/Trinkets** (build variety), cooked meal buffs, and Bond perks—avoiding bloated stat sheets.

---

## 7. Art Direction & Audio
- **Visuals (HD-2D Cel-Shaded):**
  - Pixel-art 2D character, NPC, and monster sprites (with crisp pixel lighting/normals) placed inside 3D environments.
  - Cel-shaded 3D terrain, buildings, and props with stepped toon shadows, subtle outlines, and warm dynamic lighting.
  - Angled top-down/low-FOV 3D camera with smooth dynamic framing for local couch co-op (zooming smoothly to keep all players visible).
  - Expressive pixel silhouettes with customizable hats, outfits, and color palettes.
- **Audio:**
  - Warm acoustic/folk-inspired town soundtrack (subtle variations by time of day).
  - Upbeat, rhythmic adventure themes in dungeons.
  - Tactile, joyful SFX: snappy combo chimes, cozy campfire crackles, cheerful emote jingles.

---

## 8. Technical & Scope Plan (MVP)
- **Tech Stack:** Godot 4.8 (`MultiplayerSpawner`/`MultiplayerSynchronizer` + ENet/Steam P2P for online; local multi-device input handling + dynamic shared camera for couch co-op).
- **Target Scope for Vertical Slice / MVP:**
  - **Multiplayer:** 2–4 player local couch co-op (shared screen) + online host-and-join co-op.
  - **Town:** 1 cozy hub town with 4–5 key NPCs (Blacksmith, Cook, Shopkeeper, Guildmaster), 1 customizable Guildhouse, and 2–3 town upgrade projects.
  - **Dungeon:** 1 complete biome (5–7 room run + 1 boss) with 1–2 light co-op puzzle types.
  - **Weapons:** 3–4 starter weapons supporting clear co-op synergies.
  - **Friendship:** Player Bond Tiers 1–2 + basic NPC gifting/hearts + End-of-Run Co-op Recap.

---

## 9. Locked-In Decisions & Next Steps
- **Engine:** Godot 4.8 (scaffolded with HD-2D cel-shaded sandbox, dynamic shared camera, local couch co-op input, and ENet host/join lobby)
- **Visuals:** HD-2D (pixel-art sprites in a cel-shaded, lit 3D world)
- **Multiplayer:** Local couch co-op (shared screen) + online co-op
- **Time System:** Relaxed town free-roam; dungeon runs advance day/evening
- **Combat:** Snappy real-time Zelda-lite action-adventure with forgiving co-op combos
- **Completed Baseline:**
  - Godot 4.8 project scaffold (`project.godot`, `autoload/`, `shaders/cel_toon.gdshader`, `scenes/main/`, `scenes/world/sandbox.tscn`, `scenes/player/`, `scenes/camera/coop_camera.tscn`).
  - Animated HD-2D player: generated 16x24 pixel-art sheet (4 directions x idle/walk), per-player tinting at runtime, dash squash + dust puffs, blob shadow, replicated anim state (`resources/player/adventurer.gd`, `tools/make_player_sprites.py`).
  - Mossy Ruins courtyard dressing: torches/campfire with flickering pixel flames, ruins (arch, broken/fallen pillars, walls), crates/barrels/rocks, pixel-plant billboards, mottled toon ground (`scenes/props/`, `resources/materials/`, `shaders/ground_grass.gdshader`).
- **Next Steps:**
  1. **Flesh out core systems in the GDD:** Detail the Bond perk/XP economy, Synergy Tag matrix, dungeon room templates & co-op puzzles, and town loop (NPC schedules, cooking recipes, Guildhouse upgrades).
  2. **Expand the Vertical Slice Prototype:** Add Zelda-lite weapon combat (sword swing frames on the existing sprite rig), Synergy Tag combo detonation, and a co-op switch/chest room inside `scenes/world/sandbox.tscn`.
