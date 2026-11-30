advancement revoke @s only anything:aa_consume
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:aqua_affinity" run function anything:aa_restore_air
