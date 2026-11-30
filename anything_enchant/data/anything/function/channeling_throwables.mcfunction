# 1. If player threw a Channeling Ender Pearl last tick (used_pearl=1..), mark their origin & link the nearby pearl!
execute as @a[tag=had_chan_pearl,scores={used_pearl=1..}] at @s as @e[type=ender_pearl,tag=!chan_pearl_init,distance=..4,limit=1,sort=nearest] at @p run function anything:pearl_mark_origin
scoreboard players reset @a[scores={used_pearl=1..}] used_pearl
tag @a remove had_chan_pearl
execute as @a if items entity @s weapon.* minecraft:ender_pearl[minecraft:enchantments~[{enchantment:"minecraft:channeling"}]] run tag @s add had_chan_pearl

# 2. Tag newly spawned wind charges if thrown by a player holding a Channeling Wind Charge
execute as @e[type=wind_charge,tag=!wc_checked] at @s if entity @p[distance=..3] if items entity @p weapon.* minecraft:wind_charge[minecraft:enchantments~[{enchantment:"minecraft:channeling"}]] run tag @s add chan_wc
tag @e[type=wind_charge,tag=!wc_checked] add wc_checked

# 3. Summon lightning on all Channeling projectiles
execute as @e[type=snowball,nbt={LeftOwner:1b,Item:{components:{"minecraft:enchantments":{"minecraft:channeling":1}}}}] at @s run summon minecraft:lightning_bolt
execute as @e[type=egg,nbt={LeftOwner:1b,Item:{components:{"minecraft:enchantments":{"minecraft:channeling":1}}}}] at @s run summon minecraft:lightning_bolt
execute as @e[type=splash_potion,nbt={LeftOwner:1b,Item:{components:{"minecraft:enchantments":{"minecraft:channeling":1}}}}] at @s run summon minecraft:lightning_bolt
execute as @e[type=lingering_potion,nbt={LeftOwner:1b,Item:{components:{"minecraft:enchantments":{"minecraft:channeling":1}}}}] at @s run summon minecraft:lightning_bolt
execute as @e[type=wind_charge,tag=chan_wc,nbt={LeftOwner:1b}] at @s run summon minecraft:lightning_bolt

# 4. Check if any marked Channeling Ender Pearl has landed
execute as @e[type=marker,tag=pearl_origin] at @s run function anything:pearl_check_landed
