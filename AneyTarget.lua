local packets = require('packets')

function sync_target_if_needed(spell)
    if type(spell.target.raw) == "number" then
        local player = windower.ffxi.get_player()
        packets.inject(packets.new('incoming', 0x058, {
            ['Player'] = player.id,
            ['Target'] = spell.target.raw,
            ['Player Index'] = player.index,
        }))
        cancel_spell()
        return true
    end
    return false
end