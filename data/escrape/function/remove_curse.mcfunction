tellraw @a "Removing curses"

data modify storage escrape:cursed_extract cursed_item set from entity @s Inventory[{components:{"minecraft:custom_data":{remove_curse:true}}}]
# store the item's current slot in the args component
data modify storage escrape:cursed_extract cursed_args.slot set from storage escrape:cursed_extract cursed_item.Slot


execute store result score @s escrape.foreach_enchant run data get storage escrape:data supported_curse_count
function escrape:loops/remove_one_present_curse with storage escrape:cursed_extract cursed_args



#make sure this only runs once by flipping the remove_curse flag to false
function escrape:remove_tag with storage escrape:cursed_extract cursed_args