tellraw @a "Cursing book"
$function escrape:enchant/add/random_curse {slot:$(slot)}
scoreboard players remove @s escrape.foreach_enchant 1
$execute if score @s escrape.foreach_enchant matches 1.. run function escrape:loops/curse_once_for_each_enchant {slot:$(slot)}