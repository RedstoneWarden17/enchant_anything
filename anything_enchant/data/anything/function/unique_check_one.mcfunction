scoreboard players set #lvl ench_claimed 0
$execute if data storage anything:unique book_ench."$(ench)" store result score #lvl ench_claimed run data get storage anything:unique book_ench."$(ench)" 1

execute if score #lvl ench_claimed matches 1.. store result storage anything:macro lvl int 1 run scoreboard players get #lvl ench_claimed
execute if score #lvl ench_claimed matches 1.. run function anything:unique_check_lvl with storage anything:macro
