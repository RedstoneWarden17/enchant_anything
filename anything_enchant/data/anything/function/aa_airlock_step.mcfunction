# The condition is kept in a dedicated step function so every ray sample uses the same block tag.
execute if block ~ ~ ~ #anything:airlock_blocks align xyz run function anything:aa_do_airlock
execute positioned ~ ~1 ~ if block ~ ~ ~ #anything:airlock_blocks align xyz run function anything:aa_do_airlock
execute positioned ~ ~-1 ~ if block ~ ~ ~ #anything:airlock_blocks align xyz run function anything:aa_do_airlock
