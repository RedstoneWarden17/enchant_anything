scoreboard objectives add fall_dist dummy
scoreboard objectives add density_lvl dummy
scoreboard objectives add exact_dmg dummy
scoreboard objectives add book_lvl dummy
scoreboard objectives add item_lvl dummy
scoreboard objectives add prot_lvl dummy
scoreboard objectives add used_cake minecraft.used:minecraft.cake
scoreboard objectives add used_milk minecraft.used:minecraft.milk_bucket
scoreboard objectives add used_stew minecraft.used:minecraft.suspicious_stew
scoreboard objectives add used_wc minecraft.used:minecraft.wind_charge
scoreboard objectives add used_pearl minecraft.used:minecraft.ender_pearl
scoreboard objectives add pearl_id dummy
scoreboard objectives add cur_slot dummy
scoreboard objectives add prev_slot dummy
scoreboard objectives add ench_claimed dummy
scoreboard objectives add bomb_timer dummy
scoreboard objectives add dup_victim minecraft.custom:minecraft.deaths
scoreboard objectives add aa_pieces dummy
scoreboard objectives add breach_dash_cd dummy
scoreboard objectives add breach_guard_cd dummy
scoreboard objectives add prev_hp dummy
scoreboard objectives add cur_hp dummy
scoreboard objectives add sneak_time minecraft.custom:minecraft.sneak_time

data modify storage anything:anvil all_enchants set value ["minecraft:protection","minecraft:fire_protection","minecraft:feather_falling","minecraft:blast_protection","minecraft:projectile_protection","minecraft:respiration","minecraft:aqua_affinity","minecraft:thorns","minecraft:depth_strider","minecraft:frost_walker","minecraft:binding_curse","minecraft:soul_speed","minecraft:swift_sneak","minecraft:sharpness","minecraft:smite","minecraft:bane_of_arthropods","minecraft:knockback","minecraft:fire_aspect","minecraft:looting","minecraft:sweeping_edge","minecraft:efficiency","minecraft:silk_touch","minecraft:unbreaking","minecraft:fortune","minecraft:power","minecraft:punch","minecraft:flame","minecraft:infinity","minecraft:luck_of_the_sea","minecraft:lure","minecraft:loyalty","minecraft:impaling","minecraft:riptide","minecraft:channeling","minecraft:multishot","minecraft:quick_charge","minecraft:piercing","minecraft:density","minecraft:breach","minecraft:wind_burst","minecraft:mending","minecraft:vanishing_curse"]

tellraw @a {"text":"[Anything Enchants] Datapack Loaded!","color":"green"}
