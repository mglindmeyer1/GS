function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}
    sets.ws = {}

    -- Fast Cast
    sets.precast.FC = {
        head="Herculean Helm", neck="Orunmila's Torque", ear1="Loquacious Earring", ear2="Etiolation Earring",
        body="Dread Jupon", hands="Leyline Gloves", ring1="Kishar Ring", ring2="Prolix Ring",
        waist="Witful Belt"
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Chakra']        = {body="Anch. Cyclas +1", hands="Hes. Gloves +1"}
    sets.precast.JA['Focus']         = {head="Anchor. Crown +1"}
    sets.precast.JA['Dodge']         = {feet="Anch. Gaiters +1"}
    sets.precast.JA['Counterstance'] = {feet="Hes. Gaiters +1"}
    sets.precast.JA['Footwork']      = {feet="Shukuyu Sune-Ate"}
    sets.precast.JA['Boost']         = {hands="Anchor. Gloves +1"}

    -- Weaponskills
    sets.ws = {
        head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Ryuo Tekko +1", 
        legs="Samnuha Tights", feet="Herculean Boots", neck="Fotia Gorget", waist="Fotia Belt",
        ear1="Brutal Earring", ear2="Moonshade Earring", ring1="Niqmaddu Ring", ring2="Epona's Ring",
        back="Segomo's Mantle"
    }

    -- Idle
    sets.idle = {
        head="Malignance Chapeau", body="Malignance Tabard", hands="Malignance Gloves",
        legs="Malignance Tights", feet="Malignance Boots", neck="Loricate Torque +1",
        ear1="Etiolation Earring", ear2="Infused Earring", ring1="Defending Ring", ring2="Gelatinous Ring +1",
        back="Moonlight Cape", waist="Moonbow Belt +1"
    }

    -- Engaged
    sets.engaged = {
        head="Adhemar Bonnet +1", body="Adhemar Jacket +1", hands="Ryuo Tekko +1",
        legs="Samnuha Tights", feet="Herculean Boots", neck="Asperity Necklace",
        ear1="Brutal Earring", ear2="Cessance Earring", ring1="Niqmaddu Ring", ring2="Epona's Ring",
        back="Segomo's Mantle", waist="Windbuffet Belt +1"
    }
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif spell.type == 'WeaponSkill' then
        equip(sets.ws)
    end
end

function midcast(spell)
    -- MNK doesn’t cast much magic, but we leave this hook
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
