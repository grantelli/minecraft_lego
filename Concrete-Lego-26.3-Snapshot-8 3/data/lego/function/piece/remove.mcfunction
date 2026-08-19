# The block the player actually broke supplies the normal drop. Remove the remaining
# matching blocks silently so one placed concrete never duplicates into extra drops.
$fill ~ ~ ~ ~1 ~ ~1 minecraft:air replace minecraft:$(color)_concrete
$fill ~ ~1 ~ ~1 ~1 ~1 minecraft:air replace minecraft:$(color)_concrete_stairs

# A bottom brick on the LEGO superflat replaces one baseplate stud cell. Restore
# that cell after removal; the dirt check prevents this on player-made platforms.
execute if block ~ ~-1 ~ minecraft:green_concrete if block ~1 ~-1 ~ minecraft:green_concrete if block ~1 ~-1 ~1 minecraft:green_concrete if block ~ ~-1 ~1 minecraft:green_concrete if block ~ ~-2 ~ minecraft:dirt run function lego:piece/restore_baseplate
kill @s
