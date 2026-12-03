function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    -- Fast Cast
    sets.precast.FC = {
        head="Nahtirah Hat", 
        neck="Orunmila's Torque", 
        ear1="Loquacious Earring",
        ring1="Prolix Ring",
        -- add more FC gear here
    }

    -- Midcast: Elemental Magic
    sets.midcast['Elemental Magic'] = {
        main="Lathi", sub="Niobid Strap",
        ammo="Pemphredo Tathlum",
        head="Merlinic Hood", body="Amalric Doublet",
        hands="Amalric Gages", legs="Amalric Slops", feet="Amalric Nails",
        neck="Mizu. Kubikazari", waist="Refoccilation Stone",
        left_ear="Regal Earring", right_ear="Barkaro. Earring",
        left_ring="Shiva Ring +1", right_ring="Freke Ring",
        back="Taranus's Cape",
    }

    -- Midcast: Elemental Magic (Magic Burst)
    sets.midcast.MagicBurst = set_combine(sets.midcast['Elemental Magic'], {
        head="Ea Hat +1",
        body="Ea Houppelande +1",
        legs="Ea Slops +1",
        feet="Ea Pigaches +1",
        ring2="Mujin Band", -- Magic Burst bonus
        -- keep main/offhand/staff if they’re better for burst
    })

    -- Midcast: Elemental Magic (Enmity Down set)
    sets.midcast.LowEnmity = set_combine(sets.midcast['Elemental Magic'], {
        neck="Warder's Charm +1",
        waist="Acuity Belt +1",
        left_ring="Fenrir Ring +1",
        right_ring="Peace Ring",
        -- add any -enmity gear you have
    })

    -- Midcast: Dark Magic
    sets.midcast['Dark Magic'] = {
        head="Pixie Hairpin +1",
        neck="Erra Pendant",
        body="Merlinic Jubbah",
        hands="Amalric Gages",
        legs="Psycloth Lappas",
        feet="Merlinic Crackows",
        ring1="Evanescence Ring",
        ring2="Archon Ring",
        waist="Fucho-no-Obi",
        back="Bane Cape",
    }

    -- Idle
    sets.idle = {
        main="Bolelabunga", sub="Genmei Shield",
        ammo="Homiliary",
        head="Befouled Crown", body="Shamash Robe",
        hands="Serpentes Cuffs", legs="Assiduity Pants +1", feet="Herald's Gaiters",
        neck="Loricate Torque +1", waist="Fucho-no-Obi",
        left_ring="Defending Ring", right_ring="Shneddick Ring",
        back="Moonlight Cape",
    }

    -- Engaged (melee, rare but just in case)
    sets.engaged = {
        head="Blistering Sallet +1",
        body="Jhakri Robe +2",
        hands="Jhakri Cuffs +2",
        legs="Jhakri Slops +2",
        feet="Jhakri Pigaches +2",
    }
end

function precast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    end
end

function midcast(spell)
    if spell.skill == 'Elemental Magic' then
        -- Prioritize Magic Burst if timing is right
        if spell.name:startswith('Thunder') or spell.name:startswith('Blizzard')
            or spell.name:startswith('Fire') or spell.name:startswith('Water')
            or spell.name:startswith('Stone') or spell.name:startswith('Aero') then
            
            -- If Magic Burst mode is toggled
            if state.MagicBurst.value then
                equip(sets.midcast.MagicBurst)
            elseif state.LowEnmity.value then
                equip(sets.midcast.LowEnmity)
            else
                equip(sets.midcast['Elemental Magic'])
            end
        end
    elseif spell.skill == 'Dark Magic' then
        equip(sets.midcast['Dark Magic'])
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

-- Optional: Mode toggles for MB and Enmity Down
function self_command(command)
    if command == 'toggle MB' then
        state.MagicBurst = not state.MagicBurst
        add_to_chat(122,'Magic Burst mode: '..tostring(state.MagicBurst))
    elseif command == 'toggle LowEnmity' then
        state.LowEnmity = not state.LowEnmity
        add_to_chat(122,'Low Enmity mode: '..tostring(state.LowEnmity))
    end
end

-- Initialize states
state = {}
state.MagicBurst = false
state.LowEnmity = false
