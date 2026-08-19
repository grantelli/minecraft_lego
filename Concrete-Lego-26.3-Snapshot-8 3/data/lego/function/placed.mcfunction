# Let this hidden advancement trigger again on the player's next concrete placement.
advancement revoke @s only lego:placed_concrete

# Scan the full placement-reach area immediately. Brief tick retries cover any edge
# case where the block update and advancement reward resolve in different phases.
scoreboard players set @s lego.scan_ticks 3
execute at @s align xyz run function lego:scan_placed
