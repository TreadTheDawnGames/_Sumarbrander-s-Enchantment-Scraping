# tellraw @a "Removing binding"
$item modify entity @s container.$(slot) {function:"minecraft:set_enchantments",enchantments:{"minecraft:binding_curse":-1},add:true}