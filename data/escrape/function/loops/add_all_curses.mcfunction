# We can access the current array item with "storage minecraft:example ExampleArray[0]"

# Send the current array element to chat
tellraw @a {"nbt":"all_curses[0]","storage":"escrape:enchants"}
$function escrape:add_enchant/provided_enchant {slot:"$(slot)", enchantment_id:""$(curse)"}

# Replace the current array element with "Iterated"
data modify storage escrape:enchants all_curses[0] set value "Iterated"

# Copy the current element to the end of the array then remove the current element (so the loop will work)
data modify storage escrape:enchants all_curses append from storage escrape:enchants all_curses[0]
data remove storage escrape:enchants all_curses[0]

# Decrease the length score
scoreboard players remove @s escrape.foreach_enchant 1

# If there are still items left (length is not 0), run the loop again
execute if score @s escrape.foreach_enchant matches 1.. run function escrape:loops/add_all_curses
