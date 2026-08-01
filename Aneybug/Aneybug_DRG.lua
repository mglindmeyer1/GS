function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}
    
    -- Fast Cast
    sets.precast.FC = {}
    
    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Jump'] = {}
    sets.precast.JA['High Jump'] = {}
    sets.precast.JA['Spirit Jump'] = {}
    sets.precast.JA['Soul Jump'] = {}
    sets.precast.JA['Angon'] = {}
    sets.precast.JA['Spirit Link'] = {}
    sets.precast.JA['Call Wyvern'] = {}
    sets.precast.JA['Deep Breathing'] = {}
    sets.precast.JA['Spirit Surge'] = {}
    
    -- Weapon Skills
    sets.precast.WS = {}
    
    -- Midcast
    sets.midcast.FastRecast = {}
    
    -- Aftercast / Idle / Engaged
    sets.idle = {}
    sets.engaged = {}
end

function precast(spell)
    if sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif spell.type == "WeaponSkill" then
        equip(sets.precast.WS)
    end
end

function midcast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.midcast.FastRecast)
    end
end

function aftercast(spell)
    if player.status == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end

function status_change(new, old)
    if new == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end

function self_command(command)
    -- Add custom commands here if needed
end
