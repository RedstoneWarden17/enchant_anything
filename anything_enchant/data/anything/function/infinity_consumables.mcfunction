# --- STEP A: Store current hotbar slot to prevent duplication when scrolling slots ---
execute as @a store result score @s cur_slot run data get entity @s SelectedItemSlot 1

# --- STEP B: Restore ONLY when actually consumed/placed/thrown ---
# 1. Ender Pearls & Wind Charges (single item OR stack of 2+ -> both work identically!)
execute as @a[tag=had_inf_main,scores={used_pearl=1..}] at @s run function anything:give_from_main
execute as @a[tag=had_inf_off,scores={used_pearl=1..}] at @s run function anything:give_from_off

execute as @a[tag=had_inf_main,scores={used_wc=1..}] at @s run function anything:give_from_main
execute as @a[tag=had_inf_off,scores={used_wc=1..}] at @s run function anything:give_from_off

# 2. Foods & Cake (slot became empty without scrolling hotbar)
execute as @a[tag=had_inf_food_main] if score @s cur_slot = @s prev_slot unless items entity @s weapon.mainhand * at @s run function anything:give_from_main
execute as @a[tag=had_inf_food_off] unless items entity @s weapon.offhand * at @s run function anything:give_from_off


# 3. Suspicious Stew & Milk Bucket (replace bowl/bucket first, then refund exact item!)
execute as @a[tag=had_inf_food_main,scores={used_stew=1..}] if items entity @s weapon.mainhand minecraft:bowl run item replace entity @s weapon.mainhand with minecraft:air
execute as @a[tag=had_inf_food_main,scores={used_stew=1..}] at @s unless items entity @s weapon.mainhand * run function anything:give_from_main
execute as @a[tag=had_inf_food_off,scores={used_stew=1..}] if items entity @s weapon.offhand minecraft:bowl run item replace entity @s weapon.offhand with minecraft:air
execute as @a[tag=had_inf_food_off,scores={used_stew=1..}] at @s unless items entity @s weapon.offhand * run function anything:give_from_off

execute as @a[tag=had_inf_food_main,scores={used_milk=1..}] if items entity @s weapon.mainhand minecraft:bucket run item replace entity @s weapon.mainhand with minecraft:air
execute as @a[tag=had_inf_food_main,scores={used_milk=1..}] at @s unless items entity @s weapon.mainhand * run function anything:give_from_main
execute as @a[tag=had_inf_food_off,scores={used_milk=1..}] if items entity @s weapon.offhand minecraft:bucket run item replace entity @s weapon.offhand with minecraft:air
execute as @a[tag=had_inf_food_off,scores={used_milk=1..}] at @s unless items entity @s weapon.offhand * run function anything:give_from_off

# Reset scores & tags
scoreboard players reset @a[scores={used_cake=1..}] used_cake
scoreboard players reset @a[scores={used_milk=1..}] used_milk
scoreboard players reset @a[scores={used_stew=1..}] used_stew
scoreboard players reset @a[scores={used_wc=1..}] used_wc
tag @a remove had_inf_main
tag @a remove had_inf_off
tag @a remove had_inf_food_main
tag @a remove had_inf_food_off

# --- STEP C: Save snapshot to storage for next tick ---
execute as @a store result score @s prev_slot run data get entity @s SelectedItemSlot 1

# Foods & Cake
execute as @a[limit=1] if items entity @s weapon.mainhand *[minecraft:consumable,minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_food_main
execute as @a[limit=1] if items entity @s weapon.mainhand minecraft:cake[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_food_main
execute as @a[limit=1] if items entity @s weapon.offhand *[minecraft:consumable,minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_food_off
execute as @a[limit=1] if items entity @s weapon.offhand minecraft:cake[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_food_off

# Ender Pearls & Wind Charges
execute as @a[limit=1] if items entity @s weapon.mainhand minecraft:wind_charge[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_main
execute as @a[limit=1] if items entity @s weapon.mainhand minecraft:ender_pearl[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_main
execute as @a[limit=1] if items entity @s weapon.offhand minecraft:wind_charge[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_off
execute as @a[limit=1] if items entity @s weapon.offhand minecraft:ender_pearl[minecraft:enchantments~[{enchantment:"minecraft:infinity"}]] run function anything:save_inf_off
