# Forces curse of vanishing to be added to the held item
data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
data modify storage escrape:debug currentSlot.enchant_id set value "minecraft:vanishing_curse"

function escrape:enchant/add/provided_enchant with storage escrape:debug currentSlot