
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
    sets.precast.JA['Mijin Gakure'] = {legs=""}
    sets.precast.JA['Futae'] = {hands=""}
    sets.precast.JA['Yonin'] = {}
    sets.precast.JA['Innin'] = {}

    -- Ninjutsu Fast Cast
    sets.precast.Ninjutsu = set_combine(sets.precast.FC, {})

    -- Ninjutsu Midcast
    sets.midcast.Ninjutsu = {}

    -- Weaponskills
    sets.precast.WS = {}
    sets.precast.WS['Blade: Hi'] = {}
    sets.precast.WS['Blade: Shun'] = {}

    -- Idle and Engaged
    sets.idle = {}
    sets.engaged = {}
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    elseif spell.type == 'WeaponSkill' and sets.precast.WS[spell.name] then
        equip(sets.precast.WS[spell.name])
    elseif spell.skill == 'Ninjutsu' then
        equip(sets.precast.Ninjutsu)
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    end
end

function midcast(spell)
    if spell.skill == 'Ninjutsu' then
        equip(sets.midcast.Ninjutsu)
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
