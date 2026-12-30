data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
# Forces conductivity, binding, and vanishing curses onto the item held in currentSlot
execute store result score @s escrape.foreach_enchant run data get storage escrape:data supported_curse_count_plus_one
function escrape:loops/add_all_curses with storage escrape:debug currentSlot