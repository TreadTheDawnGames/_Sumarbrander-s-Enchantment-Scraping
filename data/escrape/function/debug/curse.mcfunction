data modify storage escrape:debug currentSlot.slot set from entity @s SelectedItemSlot
# Forces conductivity, binding, and vanishing curses onto the item held in currentSlot
function escrape:debug/force_enchant/add/conductivity with storage escrape:debug currentSlot
function escrape:debug/force_enchant/add/binding with storage escrape:debug currentSlot
function escrape:debug/force_enchant/add/vanishing with storage escrape:debug currentSlot