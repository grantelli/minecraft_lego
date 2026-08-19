# Concrete LEGO

Minecraft Java Edition 26.3 Snapshot 8 datapack.

## LEGO Superflat world

This pack adds a `lego:lego_superflat` world preset. Its Overworld has a bedrock and stone foundation, a green-concrete surface at Y=0, and a seamless layer of green LEGO studs at Y=1. The world generates only the green baseplate; no random LEGO pieces are scattered across it.

To create the world:

1. Open **Create New World**, then add this ZIP from the **Data Packs** screen before creating the world.
2. In the world settings, cycle **World Type** until `lego:lego_superflat` appears.
3. Create the world. The Nether and End still use their normal generators.

The pack also adds `lego:lego_baseplate` to the regular Superflat preset list as an alternative. World generation affects new chunks only; it does not rebuild chunks in an existing world.

Place any colored concrete block. In the same game tick, it becomes a 2x2 LEGO-style brick made from:

- four matching concrete blocks for the base;
- four matching concrete stairs on top, arranged inward.

Every brick snaps to the same world-aligned 2x2 grid: X and Z coordinates are grouped into `0–1`, `2–3`, `4–5`, and so on (with equivalent pairs on the negative side). This keeps every brick aligned no matter which of its four grid positions you click.

To stack bricks, place a concrete block on top of any stair stud. The new concrete base replaces the old brick's four stairs, and four new stair studs appear one block higher.

Every placed brick is tracked as one LEGO piece. Breaking any one of its four concrete base blocks or four stair studs removes the rest of that brick. When the top brick in a stack is removed, the covered studs of the brick beneath it are restored automatically. Removing a bottom brick from the LEGO superflat also restores the green baseplate studs it covered.

## Install

Copy this folder into the world's `datapacks` folder, then run `/reload`. The pack should announce that Concrete LEGO is enabled.

## Notes

- All 16 concrete colors are supported.
- Placement scans the complete player-reach area immediately and retries briefly, so concrete blocks cannot remain as missed normal blocks while the pack is enabled.
- Whole-piece breaking applies to bricks placed with this version of the pack; the generated green baseplate remains independently breakable.
- Building the expanded 2x2 footprint replaces blocks occupying that footprint.
- The 2x2 grid is aligned to the world's X=0 and Z=0 axes.
- Breaking a brick uses normal Minecraft block breaking; it does not remove the whole brick at once.
