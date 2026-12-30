# We can access the current array item with "storage minecraft:example ExampleArray[0]"

execute if score @s escrape.foreach_enchant matches 0 run return run say foreach failed: index = 0

# Send the current array element to chat
tellraw @a {"nbt":"supported_curses[0]","storage":"escrape:data"}
$data modify storage escrape:data enchant_args set value {slot:"$(slot)", enchant_id:""}
data modify storage escrape:data enchant_args.enchant_id set from storage escrape:data supported_curses[0]

tellraw @a {"storage":"escrape:data", "nbt":"enchant_args"}


function escrape:enchant/add/provided_enchant with storage escrape:data enchant_args

# Copy the current element to the end of the array then remove the current element (so the loop will work)
data modify storage escrape:data supported_curses append from storage escrape:data supported_curses[0]
data remove storage escrape:data supported_curses[0]

# Decrease the length score
scoreboard players remove @s escrape.foreach_enchant 1

# If there are still items left (length is not 0), run the loop again
$execute if score @s escrape.foreach_enchant matches 1.. run function escrape:loops/add_all_curses {slot:$(slot)}