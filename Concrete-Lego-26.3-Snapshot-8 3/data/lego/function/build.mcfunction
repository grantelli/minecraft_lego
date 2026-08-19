# The marker is the northwest/lower-coordinate corner of the world-aligned 2x2 cell.
# A stacked brick covers the lower brick's studs; remember that so removing the
# upper brick can restore the lower brick's matching studs.
execute positioned ~ ~-1 ~ as @e[type=minecraft:marker,tag=lego.piece,distance=..0.1] run tag @s add lego.covered
kill @e[type=minecraft:marker,tag=lego.piece,distance=..0.1]

$fill ~ ~ ~ ~1 ~ ~1 minecraft:$(color)_concrete

# Four clockwise stairs face toward the center of the brick.
$setblock ~ ~1 ~ minecraft:$(color)_concrete_stairs[facing=east,half=bottom,shape=outer_right,waterlogged=false]
$setblock ~1 ~1 ~ minecraft:$(color)_concrete_stairs[facing=south,half=bottom,shape=outer_right,waterlogged=false]
$setblock ~1 ~1 ~1 minecraft:$(color)_concrete_stairs[facing=west,half=bottom,shape=outer_right,waterlogged=false]
$setblock ~ ~1 ~1 minecraft:$(color)_concrete_stairs[facing=north,half=bottom,shape=outer_right,waterlogged=false]

# Marker data identifies this exact brick, allowing whole-piece breaking without
# confusing its concrete base with the green concrete beneath the baseplate.
$summon minecraft:marker ~ ~ ~ {Tags:["lego.piece"],data:{color:"$(color)"}}
