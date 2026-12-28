# tellraw @a "Removing curses"

data modify storage escrape:cursed_extract cursed_item set from entity @s Inventory[{components:{"minecraft:custom_data":{remove_curse:true}}}]
# store the item's current slot in the args component
data modify storage escrape:cursed_extract cursed_args.slot set from storage escrape:cursed_extract cursed_item.Slot
#Remove all (supported) enchants
# tellraw @a {storage:"escrape:cursed_extract", "nbt":"cursed_item"}
# tellraw @a {storage:"escrape:cursed_extract", "nbt":"cursed_args"}

function escrape:remove_enchant/single_curse with storage escrape:cursed_extract cursed_args



#make sure this only runs once by flipping the remove_curse flag to false
function escrape:remove_tag with storage escrape:cursed_extract cursed_args