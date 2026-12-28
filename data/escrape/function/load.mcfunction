scoreboard objectives add escrape.foreach_enchant dummy
scoreboard objectives setdisplay sidebar escrape.foreach_enchant
scoreboard objectives add escrape.rng dummy
scoreboard objectives setdisplay sidebar escrape.rng

# data modify storage escrape:enchants supported_curses set value {all_curses:["minecraft:binding_curse", "minecraft:vanishing_curse", "nova_structures:conductivity_curse"]}

tellraw @a "Loaded eScrape"