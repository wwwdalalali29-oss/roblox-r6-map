# Roblox R6 Adventure Map 🎮

A fun Roblox-style adventure map with R6 character rigging, collectible coins, and platforms to explore!

## Features 🌟

- **R6 Character Rig** - Authentic Roblox-style humanoid with proper joints and animations
- **Adventure Map** - Terrain with grass hills, water, and platforms
- **Collectible Coins** - Golden coins spinning around the map
- **Spawn System** - Safe spawn platform to start your adventure
- **Player Stats** - Track coins, score, and level progression

## Map Elements 🗺️

### Terrain
- Grass ground area (100x100 studs)
- Rock hills for scenic landscape
- Water areas for atmosphere

### Structures
- **Spawn Platform** - Main starting area (30x30 studs)
- **Obstacle Platforms** - 4 platforms to jump across
- **Collectible Coins** - 10 golden coins scattered across the map

## R6 Character Parts 🧑

| Part | Size | Color |
|------|------|-------|
| Head | 2x1x1 | Peach |
| Torso | 2x2x1 | Blue |
| Left Arm | 1x2x1 | Peach |
| Right Arm | 1x2x1 | Peach |
| Left Leg | 1x2x1 | Dark Gray |
| Right Leg | 1x2x1 | Dark Gray |

## How to Use

### In Roblox Studio:
1. Create a new Roblox place
2. Copy the contents of `map.lua` into ServerScriptService
3. Copy `R6Character.lua` and `GameLogic.lua` as modules
4. Run the game!

### Scripts Included:

**map.lua** - Creates the terrain and map structures
- Generates grass ground and hills
- Places spawn platform and obstacle platforms
- Spawns collectible coins

**R6Character.lua** - R6 humanoid rig creation
- Creates proper R6 body structure
- Sets up joints (Motor6D) for animation
- Customizable colors and sizes

**GameLogic.lua** - Game mechanics and player management
- Coin collection system
- Player statistics tracking
- Coin rotation animation

## Gameplay Tips 💡

- Collect all 10 coins to maximize your score
- Jump between platforms carefully
- Avoid falling into the water (adds challenge!)
- Player stats are displayed in the leaderboard

## Customization 🎨

Feel free to modify:
- Map size and terrain
- Platform positions and sizes
- Character colors in `PART_COLORS`
- Coin count and positions
- Spawn location

## Future Improvements 🚀

- [ ] Leaderboard system
- [ ] Power-ups and boosters
- [ ] Enemy NPCs
- [ ] Level progression
- [ ] Sound effects
- [ ] Particle effects for coins
- [ ] Mobile touch controls

## License

Free to use and modify for your Roblox projects!
