# We can access the current array item with "storage minecraft:example ExampleArray[0]"

execute if score @s escrape.foreach_enchant matches 0 run return run say foreach failed: index = 0

# Send the current array element to chat
tellraw @a {"nbt":"curse_array[0]","storage":"escrape:data"}
tellraw @a {"nbt":"supported_curses[0]","storage":"escrape:data"}
$data modify storage escrape:data enchant_args set value {slot:"$(slot)", enchant_id:""}
data modify storage escrape:data enchant_args.enchant_id set from storage escrape:data curse_array[0]

tellraw @a {"storage":"escrape:data", "nbt":"enchant_args"}


execute store result storage escrape:data did_remove byte 1 run function escrape:enchant/remove/provided_and_return_success with storage escrape:data enchant_args
# execute if data storage escrape:data did_remove run return 1

# Copy the current element to the end of the array then remove the current element (so the loop will work)
data modify storage escrape:data curse_array append from storage escrape:data curse_array[0]
data remove storage escrape:data curse_array[0]

# Decrease the length score
scoreboard players remove @s escrape.foreach_enchant 1

# If there are still items left (length is not 0), run the loop again
$execute if score @s escrape.foreach_enchant matches 1.. unless data storage escrape:data {did_remove:true} run function escrape:loops/remove_one_present_curse {slot:$(slot)}
execute if data storage escrape:data {did_remove:true} run scoreboard players set @s escrape.foreach_enchant 0
execute if data storage escrape:data {did_remove:true} run function escrape:utils/reset_curse_array_for_iteration