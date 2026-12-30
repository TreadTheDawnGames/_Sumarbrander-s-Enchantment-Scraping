scoreboard objectives add escrape.foreach_enchant dummy
scoreboard objectives setdisplay sidebar escrape.foreach_enchant
scoreboard objectives add escrape.rng dummy
scoreboard objectives add escrape.curse_count dummy


# Stores the known enchant IDs into a list for global use
data modify storage escrape:data supported_curses set value ["minecraft:binding_curse", "minecraft:vanishing_curse", "nova_structures:conductivity_curse"]
# data modify storage escrape:data curse_array set from storage escrape:data supported_curses

function escrape:utils/reset_curse_array_for_iteration

# Initializes the curse count at the total number of supported curses for global use
execute store result storage escrape:data supported_curse_count int 1 run data get storage escrape:data supported_curses

# Subtracts 1 and re-stores the result so supported_curse_count can be properly used as an index
execute store result score #curses escrape.curse_count run data get storage escrape:data supported_curse_count
execute store result storage escrape:data supported_curse_count_as_index int 1 run scoreboard players remove #curses escrape.curse_count 1

tellraw @a {storage:"escrape:data", "nbt":"supported_curse_count_as_index"}


tellraw @a "Loaded eScrape"