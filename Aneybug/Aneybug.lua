-- WAR GearSwap Basic Template
function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    -- Fast Cast
    sets.precast.FC = {
        
    }

    -- Job Abilities
    sets.precast.JA = {}
    
    -- Weaponskills
    sets.precast.WS = {
   
    }

    -- Idle Set
    sets.idle = {


    }

    -- Engaged Set
    sets.engaged = {

    }
end

function precast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif spell.type == "WeaponSkill" then
        equip(sets.precast.WS)
    end
end

function midcast(spell)
    -- Warrior generally doesn't midcast anything, unless you're subbing for spells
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
