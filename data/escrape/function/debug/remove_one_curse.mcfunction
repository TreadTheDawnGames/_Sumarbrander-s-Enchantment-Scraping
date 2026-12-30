data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
# Forces conductivity, binding, and vanishing curses onto the item held in currentSlot
execute store result score @s escrape.foreach_enchant run data get storage escrape:data supported_curse_count
function escrape:loops/remove_one_present_curse with storage escrape:debug currentSlot