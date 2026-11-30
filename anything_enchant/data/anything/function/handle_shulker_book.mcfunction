data modify storage anything:unique book_ench set from entity @s Inventory[].components."minecraft:container"[].item{id:"minecraft:enchanted_book"}.components."minecraft:stored_enchantments"
data modify storage anything:unique queue set from storage anything:anvil all_enchants
scoreboard players set #is_dup ench_claimed 0
scoreboard players set #has_any ench_claimed 0
function anything:unique_loop

execute if score #is_dup ench_claimed matches 1.. at @s run function anything:strip_shulker_book
