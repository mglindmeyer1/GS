TH_mode = 'Tag' -- Default to Tag mode
tagged_mob = false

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
    sets.precast.JA['Sneak Attack'] = {hands=""}
    sets.precast.JA['Trick Attack'] = {hands=""}
    sets.precast.JA['Flee'] = {feet=""}
    sets.precast.JA['Despoil'] = {legs="", feet=""}

    -- Treasure Hunter Set
    sets.TreasureHunter = {
        hands="Plunderer's Armlets" -- Replace with your best TH gear
    }

    -- Weaponskills
    sets.precast.WS = {
        head="Adhemar Bonnet", body="Adhemar Jacket", hands="Meg. Gloves +2",
        legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Asperity Necklace", waist="Sailfi Belt",
        ear1="Ishvara Earring", ear2="Skulker's Earring",
        ring1="Petrov Ring", ring2="Rajas Ring",
        back="Toutatis's Cape"
    }
    sets.precast.WS['Evisceration'] = set_combine(sets.precast.WS,{body="Meghanada Cuirie +2",hands="Mummu Wrists +2"})
    sets.precast.WS["Rudra's Storm"] = set_combine(sets.precast.WS,{})
    sets.precast.WS['Exenterator'] = set_combine(sets.precast.WS,{})

    -- Idle and Engaged
    sets.idle = {
        head="Meghanada Visor +2", body="Meg. Cuirie +2", hands="Meg. Gloves +2",
        legs="Meg. Chausses +2", feet="Jute Boots +1",
        neck="Loricate Torque +1", waist="flume Belt",
        ear1="Eabani Earring", ear2="Infused Earring",
        ring1="Paguroidea Ring", ring2="Meghanada Ring",
        back="Solemnity Cape"
    }

    sets.engaged = {
        head="Adhemar Bonnet", body="Adhemar Jacket", hands="Adhemar Wristbands",
        legs="Meg. Chausses +2", feet="Herculean Boots",
        neck="Asperity Necklace", waist="Patentia Sash",
        ear1="Brutal Earring", ear2="Skulker's Earring",
        ring1="Petrov Ring", ring2="Rajas Ring",
        back="Toutatis's Cape"
    }
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
        if TH_mode == 'SATA' and (spell.name == 'Sneak Attack' or spell.name == 'Trick Attack') then
            equip(sets.TreasureHunter)
        end

    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)

    elseif spell.type == 'WeaponSkill' then
        if sets.precast.WS[spell.name] then
            equip(sets.precast.WS[spell.name])
        else
            equip(sets.precast.WS)
        end
        if TH_mode == 'Tag' then
            equip(sets.TreasureHunter)
        end
    end
end

function midcast(spell)
end

function aftercast(spell)
    if player.status == 'Engaged' then
        if TH_mode == 'Fulltime' then
            equip(set_combine(sets.engaged, sets.TreasureHunter))
        else
            equip(sets.engaged)
        end
    else
        equip(sets.idle)
    end

    if TH_mode == 'Tag' then
        TH_mode = 'Tag' -- Reset to Tag again (loop)
        
    end
end

function status_change(new, old)
    if new == 'Engaged' then
        if TH_mode == 'Fulltime' then
            equip(set_combine(sets.engaged, sets.TreasureHunter))
        else
            equip(sets.engaged)
        end
    else
        equip(sets.idle)
    end
end

function self_command(command)
    if command == 'th' then
        if TH_mode == 'Tag' then
            TH_mode = 'SATA'
        elseif TH_mode == 'SATA' then
            TH_mode = 'Fulltime'
        else
            TH_mode = 'Tag'
        end
        
    end
end
