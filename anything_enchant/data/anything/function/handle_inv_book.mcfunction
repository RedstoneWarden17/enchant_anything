data modify storage anything:unique book_ench set from storage anything:unique temp_item.components."minecraft:stored_enchantments"
data modify storage anything:unique queue set from storage anything:anvil all_enchants
scoreboard players set #is_dup ench_claimed 0
scoreboard players set #has_any ench_claimed 0
function anything:unique_loop

execute if score #is_dup ench_claimed matches 0 if score #has_any ench_claimed matches 1.. run function anything:mark_player_books

execute if score #is_dup ench_claimed matches 1.. run function anything:remove_dup_book
execute if score #is_dup ench_claimed matches 1.. at @s run function anything:spawn_book_bomb
