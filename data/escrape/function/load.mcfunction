scoreboard objectives add escrape.foreach_enchant dummy
scoreboard objectives add escrape.rng dummy
scoreboard objectives add escrape.curse_count dummy
scoreboard objectives setdisplay sidebar escrape.curse_count


# Stores the known enchant IDs into a list for global use
data modify storage escrape:data supported_curses set value ["minecraft:binding_curse", "minecraft:vanishing_curse", "nova_structures:conductivity_curse"]

# Initializes the curse count at the total number of supported curses for global use
execute store result storage escrape:data supported_curse_count int 1 run data get storage escrape:data supported_curses

# Subtracts 1 and re-stores the result so supported_curse_count can be properly used as an index
execute store result score #curses escrape.curse_count run data get storage escrape:data supported_curse_count
execute store result storage escrape:data supported_curse_count int 1 run scoreboard players remove #curses escrape.curse_count 1

tellraw @a "Loaded eScrape"