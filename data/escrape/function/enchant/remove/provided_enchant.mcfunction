# tellraw @a "Removing binding"
$item modify entity @s container.$(slot) {function:"minecraft:set_enchantments",enchantments:{"$(enchant_id)":-1},add:true}