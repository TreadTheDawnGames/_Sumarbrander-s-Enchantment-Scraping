# tellraw @a "adding curse enchant"
$item modify entity @s container.$(slot) {function:"minecraft:enchant_randomly", only_compatible:false, options:"#minecraft:curse"}

# execute store result score @s escrape.rng run random value 1..10