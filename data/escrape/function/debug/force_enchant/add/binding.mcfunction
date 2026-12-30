# Forces curse of binding to be added to the held item
data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
data modify storage escrape:debug currentSlot.enchant_id set value "minecraft:binding_curse"

function escrape:add_enchant/provided_enchant with storage escrape:debug currentSlot