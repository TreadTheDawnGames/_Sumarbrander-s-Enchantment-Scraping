# Forces curse of conductivity to be added to the held item
data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
data modify storage escrape:debug currentSlot.enchant_id set value "nova_structures:conductivity_curse"

function escrape:add_enchant/provided_enchant with storage escrape:debug currentSlot