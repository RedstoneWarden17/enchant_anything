execute as @a store result score @s fall_dist run data get entity @s fall_distance 100

execute as @a if items entity @s weapon.mainhand *[!minecraft:enchantable] run item modify entity @s weapon.mainhand anything:make_enchantable
execute as @a if items entity @s weapon.offhand *[!minecraft:enchantable] run item modify entity @s weapon.offhand anything:make_enchantable

execute as @e[type=item,nbt={Item:{id:"minecraft:enchanted_book"}}] at @s if block ~ ~-0.2 ~ #minecraft:anvil as @e[type=item,distance=..1,limit=1,nbt=!{Item:{id:"minecraft:enchanted_book"}}] run function anything:anvil_prep_stack

function anything:infinity_consumables

execute as @e[type=#anything:throwables,tag=!inf_checked] at @s run function anything:infinity_throwables
execute as @e[type=trident,tag=!inf_checked] at @s run function anything:infinity_trident

function anything:channeling_arrows
function anything:channeling_throwables

execute as @a if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:fire_aspect"}]] at @s run function anything:auto_smelt
execute as @a if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:flame"}]] at @s run function anything:auto_smelt
execute as @e[type=arrow,nbt={inGround:1b}] at @s run function anything:loyalty_arrows

function anything:unique_enchants_tick
execute as @a run function anything:apply_prot_components

function anything:batch1_tick
