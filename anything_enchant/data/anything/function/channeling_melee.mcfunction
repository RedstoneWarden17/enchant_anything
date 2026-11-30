advancement revoke @s only anything:channeling_hit

execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:channeling" unless items entity @s weapon.mainhand minecraft:trident at @s run function anything:lightning_ring
