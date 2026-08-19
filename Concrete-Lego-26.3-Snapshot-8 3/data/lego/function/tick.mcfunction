# Validate tracked bricks every tick so breaking any one block removes the rest.
execute as @e[type=minecraft:marker,tag=lego.piece] at @s run function lego:piece/validate with entity @s data

# Retry recent placement scans briefly to guarantee conversion across tick timing.
execute as @a[scores={lego.scan_ticks=1..}] at @s align xyz run function lego:scan_placed
scoreboard players remove @a[scores={lego.scan_ticks=1..}] lego.scan_ticks 1
