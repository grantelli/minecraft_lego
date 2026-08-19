# Reduce the integer X coordinate modulo 2. Both +1 and -1 are odd remainders;
# moving west one block turns either into the lower/even coordinate of its grid cell.
execute store result score @s lego.math run data get entity @s Pos[0] 1
scoreboard players operation @s lego.math %= #two lego.math
execute if score @s lego.math matches 1 at @s run tp @s ~-1 ~ ~
execute if score @s lego.math matches -1 at @s run tp @s ~-1 ~ ~

# Apply the same calculation on Z, moving north for odd coordinates.
execute store result score @s lego.math run data get entity @s Pos[2] 1
scoreboard players operation @s lego.math %= #two lego.math
execute if score @s lego.math matches 1 at @s run tp @s ~ ~ ~-1
execute if score @s lego.math matches -1 at @s run tp @s ~ ~ ~-1

# Re-anchor execution at the moved marker, build the brick, then remove the helper.
$execute at @s run function lego:build {color:"$(color)"}
kill @s
