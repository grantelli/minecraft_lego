# A brick is intact only while all four base blocks still match its stored color.
scoreboard players set @s lego.state 0
$execute if block ~ ~ ~ minecraft:$(color)_concrete if block ~1 ~ ~ minecraft:$(color)_concrete if block ~1 ~ ~1 minecraft:$(color)_concrete if block ~ ~ ~1 minecraft:$(color)_concrete run scoreboard players set @s lego.state 1
$execute if score @s lego.state matches 0 run function lego:piece/remove {color:"$(color)"}
$execute if score @s lego.state matches 1 if entity @s[tag=lego.covered] run function lego:piece/covered {color:"$(color)"}
$execute if score @s lego.state matches 1 unless entity @s[tag=lego.covered] run function lego:piece/top {color:"$(color)"}
