data modify storage anything:macro ench set from storage anything:anvil queue[0]
function anything:anvil_check_ench with storage anything:macro
data remove storage anything:anvil queue[0]
execute if data storage anything:anvil queue[0] run function anything:anvil_loop
