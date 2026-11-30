$execute if data storage anything:claimed list."$(ench)"."$(lvl)" run scoreboard players set #is_dup ench_claimed 1
$execute unless data storage anything:claimed list."$(ench)"."$(lvl)" run data modify storage anything:claimed list."$(ench)"."$(lvl)" set value 1b
scoreboard players set #has_any ench_claimed 1
