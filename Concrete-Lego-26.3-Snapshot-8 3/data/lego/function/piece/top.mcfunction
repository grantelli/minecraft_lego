# For an uncovered brick, breaking any one of its four studs breaks the whole brick.
scoreboard players set @s lego.state 0
$execute if block ~ ~1 ~ minecraft:$(color)_concrete_stairs if block ~1 ~1 ~ minecraft:$(color)_concrete_stairs if block ~1 ~1 ~1 minecraft:$(color)_concrete_stairs if block ~ ~1 ~1 minecraft:$(color)_concrete_stairs run scoreboard players set @s lego.state 1
$execute if score @s lego.state matches 0 run function lego:piece/remove {color:"$(color)"}
