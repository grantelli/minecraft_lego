# This may report that the objective already exists after /reload; that is harmless.
scoreboard objectives add lego.math dummy
scoreboard objectives add lego.scan_ticks dummy
scoreboard objectives add lego.state dummy
scoreboard players set #two lego.math 2

tellraw @a [{"text":"[Concrete LEGO] ","color":"yellow","bold":true},{"text":"Enabled — concrete always forms complete bricks; breaking one part removes the brick.","color":"green"}]
