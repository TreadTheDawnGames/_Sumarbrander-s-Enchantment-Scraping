# tellraw @a "extracting enchants"
# Get the item
data modify storage escrape:extract item set from entity @s Inventory[{components:{"minecraft:custom_data":{extract:true}}}]
# create the args storage location
data modify storage escrape:extract args set value {ench:{}}
# store the item's current slot in the args component
data modify storage escrape:extract args.slot set from storage escrape:extract item.Slot

# List enchantments so they can be applied to a new book
data modify storage escrape:extract args.ench set from storage escrape:extract item.components."minecraft:enchantments"

#replace the item in the slop with a book with all the enchantments
function escrape:convert with storage escrape:extract args

# run a command to add a curse to the book
function escrape:enchant_with_curse with storage escrape:extract args