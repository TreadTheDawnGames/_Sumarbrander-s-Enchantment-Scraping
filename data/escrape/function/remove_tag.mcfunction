# tellraw @a "removing uncurse tag"
$item modify entity @s container.$(slot) {function:"set_components", components:{"!minecraft:custom_data":{}}}