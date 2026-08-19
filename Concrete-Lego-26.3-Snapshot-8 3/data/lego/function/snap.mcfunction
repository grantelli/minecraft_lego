# A block placed directly over a LEGO stair is a stack operation: move the new base
# down one block so it replaces the previous brick's studs. Otherwise keep its Y level.
kill @e[type=minecraft:marker,tag=lego.grid_marker,distance=..8]
execute if block ~ ~-1 ~ #lego:concrete_stairs positioned ~ ~-1 ~ align xyz run summon minecraft:marker ~ ~ ~ {Tags:["lego.grid_marker"]}
execute unless block ~ ~-1 ~ #lego:concrete_stairs align xyz run summon minecraft:marker ~ ~ ~ {Tags:["lego.grid_marker"]}

# The marker carries the prospective base position while it is snapped to the 2x2 grid.
$execute as @e[type=minecraft:marker,tag=lego.grid_marker,sort=nearest,limit=1,distance=..3] at @s run function lego:snap_to_grid {color:"$(color)"}
