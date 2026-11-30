# Mark this arrow so the initial boost only happens once
tag @s add aa_arrow_init

# Multiply X, Y, and Z velocity by 1.2 (using 1000x scale for decimal precision)
execute store result entity @s Motion[0] double 0.0012 run data get entity @s Motion[0] 1000
execute store result entity @s Motion[1] double 0.0012 run data get entity @s Motion[1] 1000
execute store result entity @s Motion[2] double 0.0012 run data get entity @s Motion[2] 1000
