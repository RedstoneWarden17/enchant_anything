data modify entity @s Item.components."minecraft:enchantments" merge value {}
$data modify entity @s Item.components."minecraft:enchantments"."$(ench)" set value $(final_lvl)
