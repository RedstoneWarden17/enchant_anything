tag @s add inf_checked
execute if data entity @s Item.components."minecraft:enchantments"."minecraft:infinity" run function anything:restore_throwable
