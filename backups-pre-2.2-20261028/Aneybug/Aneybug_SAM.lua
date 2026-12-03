function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    --------------------------------------
    -- Precast sets
    --------------------------------------
    -- Fast Cast for spells
    sets.precast.FC = {
        head="Carmine Mask +1", neck="Voltsurge Torque", ear1="Loquacious Earring", ear2="Etiolation Earring",
        body="Sacro Breastplate", hands="Leyline Gloves", ring1="Kishar Ring", ring2="Prolix Ring",
        back="Moonlight Cape", waist="Flume Belt +1", legs="Arjuna Breeches", feet="Carmine Greaves +1"
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Meditate'] = {head="Wakido Kabuto +3", hands="Sakonji Kote +3", back="Smertrios's Mantle"}
    sets.precast.JA['Sekkanoki'] = {hands="Kasuga Kote +2"}
    sets.precast.JA['Meikyo Shisui'] = {feet="Sakonji Sune-Ate +3"}
    sets.precast.JA['Hasso'] = {hands="Wakido Kote +3"}
    sets.precast.JA['Seigan'] = {head="Kasuga Kabuto +2"}

    -- Weapon Skills
    sets.precast.WS = {
        head="Flamma Zucchetto +2", neck="Fotia Gorget", ear1="Moonshade Earring", ear2="Thrud Earring",
        body="Wakido Domaru +3", hands="Kasuga Kote +2", ring1="Epaminondas's Ring", ring2="Niqmaddu Ring",
        back="Smertrios's Mantle", waist="Fotia Belt", legs="Wakido Haidate +3", feet="Flamma Gambieras +2"
    }

    -- Specific WS examples
    sets.precast.WS['Tachi: Fudo'] = set_combine(sets.precast.WS, {
        head="Mpaca's Cap", body="Sakonji Domaru +3", hands="Sakonji Kote +3"
    })

    sets.precast.WS['Tachi: Shoha'] = set_combine(sets.precast.WS, {
        head="Kasuga Kabuto +2", legs="Mpaca's Hose"
    })

    --------------------------------------
    -- Midcast sets
    --------------------------------------
    sets.midcast.FastRecast = sets.precast.FC

    --------------------------------------
    -- Aftercast sets
    --------------------------------------
    sets.idle = {
        head="Wakido Kabuto +3", body="Sacro Breastplate", hands="Nyame Gauntlets",
        legs="Nyame Flanchard", feet="Nyame Sollerets", neck="Loricate Torque +1",
        ring1="Defending Ring", ring2="Shadow Ring", back="Moonlight Cape"
    }

    sets.engaged = {
        head="Flamma Zucchetto +2", neck="Sam. Nodowa +2", ear1="Cessance Earring", ear2="Brutal Earring",
        body="Kasuga Domaru +2", hands="Wakido Kote +3", ring1="Chirich Ring +1", ring2="Niqmaddu Ring",
        back="Smertrios's Mantle", waist="Ioskeha Belt +1", legs="Kasuga Haidate +2", feet="Flamma Gambieras +2"
    }
end

function precast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif spell.type == 'WeaponSkill' then
        if sets.precast.WS[spell.english] then
            equip(sets.precast.WS[spell.english])
        else
            equip(sets.precast.WS)
        end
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
