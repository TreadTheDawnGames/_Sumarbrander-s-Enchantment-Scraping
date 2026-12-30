# If the item in $(slot) has $(enchant_id): remove $(enchant_id) and STOP; else return fail
$execute if items entity @s container.$(slot) *[minecraft:stored_enchantments~[{enchantments:"$(enchant_id)"}]] run return run function escrape:enchant/remove/provided_enchant {slot:$(slot), enchant_id:"$(enchant_id)"}
# $tellraw @a "$(slot) | $(enchant_id)"
return fail
# else run this with the next index



