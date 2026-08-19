# Wait while any part of the upper brick's concrete base remains. Once it is gone,
# restore the lower brick's studs in their original color.
$execute unless block ~ ~1 ~ #lego:concrete unless block ~1 ~1 ~ #lego:concrete unless block ~1 ~1 ~1 #lego:concrete unless block ~ ~1 ~1 #lego:concrete run function lego:piece/restore {color:"$(color)"}
