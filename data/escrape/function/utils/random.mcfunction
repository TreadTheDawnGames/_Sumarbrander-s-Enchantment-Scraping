execute store result storage escrape:random random int 1 run random value 0..2

# execute store result score * escrape.foreach_enchant run data get storage escrape:enchants supported_curses
# execute run random roll 0..3
# data modify storage test:thinging blah set value 
# tellraw @a {storage:"escrape:random", nbt:"random"}

data modify storage escrape:enchants args set value {}


function escrape:utils/set_chosen_curse with storage escrape:random


data modify storage escrape:enchants args.slot set from entity @s SelectedItemSlot
tellraw @a {storage:"escrape:enchants", nbt:"slot"}
tellraw @a {storage:"escrape:enchants", nbt:"enchant_id"}
tellraw @a {storage:"escrape:enchants", nbt:"args"}

function escrape:add_enchant/provided_enchant with storage escrape:enchants args

#slot enchant_id
# data modify storage escrape:enchants enchant_id set value ""

