# Dungeons Together — Game Design Document (GDD)

## 1. High Concept
- **Title:** Dungeons Together
- **Genre:** Top-down Co-op Action-RPG / Cozy Town-Life Sim
- **Players:** 1–4 players (designed co-op first; solo viable with optional NPC companion)
- **Visual Style:** Charming top-down 3D/2D hybrid (2.5D camera) with crisp cel-shaded characters, props, and environments; warm storybook palette in town, vibrant high-contrast palettes in dungeons.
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
- **Central Hub Town:** A lively, explorable town (Stardew-style daily rhythm) with shops, a blacksmith, a tavern/kitchen, a bounty board, and a customizable **Shared Guildhouse**.
- **Living Schedule:** Townsfolk follow simple daily routines, offer quests, react to town growth, and host seasonal/milestone festivals.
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
- **Controls:** Simple, responsive top-down movement, primary attack, dash/dodge, class/weapon skill, and interact/emote.
- **Classless / Gear-Driven Roles:** Swapping weapons changes your role on the fly so friends can easily complement each other:
  - *Sword & Shield* (Frontline / Protector)
  - *Lantern Staff* (Healer / Support buffs)
  - *Twin Daggers / Bow* (Fast DPS / Tag applicator)
  - *Giant Hammer* (Heavy stun / Crowd control)
- **Horizontal + Cozy Progression:** Gear upgrades, equippable **Charms/Trinkets** (build variety), cooked meal buffs, and Bond perks—avoiding bloated stat sheets.

---

## 7. Art Direction & Audio
- **Visuals:**
  - Top-down 3D environments with angled orthographic/low-FOV perspective (classic 2.5D charm).
  - Cel-shaded toon shader with crisp outlines, soft stepped shadows, and hand-painted textures.
  - Expressive, readable character silhouettes with customizable hats, outfits, and accessories.
- **Audio:**
  - Warm acoustic/folk-inspired town soundtrack (subtle variations by time of day).
  - Upbeat, rhythmic adventure themes in dungeons.
  - Tactile, joyful SFX: snappy combo chimes, cozy campfire crackles, cheerful emote jingles.

---

## 8. Technical & Scope Plan (MVP)
- **Target Scope for Vertical Slice / MVP:**
  - **Multiplayer:** 2–4 player online co-op (host-and-join lobby).
  - **Town:** 1 cozy hub town with 4–5 key NPCs (Blacksmith, Cook, Shopkeeper, Guildmaster), 1 customizable Guildhouse, and 2–3 town upgrade projects.
  - **Dungeon:** 1 complete biome (5–7 room run + 1 boss) with 1–2 light co-op puzzle types.
  - **Weapons:** 3–4 starter weapons supporting clear co-op synergies.
  - **Friendship:** Player Bond Tiers 1–2 + basic NPC gifting/hearts + End-of-Run Co-op Recap.

---

## 9. Open Questions to Decide Next
- **Engine:** Godot, Unity, or Unreal? (Godot or Unity both fit cel-shaded 2.5D indie co-op well.)
- **Camera & Art Pipeline:** Full 3D cel-shaded models, or 2D sprites in a 3D cel-shaded world (HD-2D / *Cult of the Lamb* style)?
- **Networking Model:** Peer-to-peer / Steam lobby (easy for co-op) vs. dedicated servers?
- **Day/Night & Stamina:** Strict Stardew-style day clock and stamina bar, or relaxed free-roam time with dungeon runs advancing the day?
