# stores a random value from 0 to supported_curse_count so set_chosen_curse can set the escrape:data.args.chosen_curse to a random value from escrape:data supported_curses
$execute store result storage escrape:random random int 1 run random value 0..$(supported_curse_count_as_index)

# Init args so the provided enchant has arguments
data modify storage escrape:data args set value {}

# Set escrape:data.args.chosen_curse
function escrape:utils/set_chosen_curse with storage escrape:random

# Sets the slot number so an enchant can be added to the held item
$data modify storage escrape:data args.slot set value "$(slot)"
#from entity @s SelectedItemSlot

# Forces an enchant to be added to the held item
function escrape:enchant/add/provided_enchant with storage escrape:data args


