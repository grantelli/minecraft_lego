# Finished bricks and the baseplate have stairs or another brick immediately above
# their concrete. Only exposed, unprocessed concrete reaches dispatch. Scanning from
# high to low ensures the newly placed exposed block is handled before its support.
scoreboard players set @s lego.state 0
execute if block ~ ~1 ~ #lego:concrete_stairs run scoreboard players set @s lego.state 1
execute if block ~ ~1 ~ #lego:concrete run scoreboard players set @s lego.state 1
execute if score @s lego.state matches 0 run function lego:dispatch
