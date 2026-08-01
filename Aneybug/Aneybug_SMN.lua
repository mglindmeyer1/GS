function get_sets()
    -- Tables for different gear phases
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}

    -----------------------------------
    -- Fast Cast for all spells
    -----------------------------------
    sets.precast.FC = {
        head="Atrophy Chapeau +3", neck="Voltsurge Torque", ear1="Loquacious Earring",
        body="Viti. Tabard +3", hands="Leyline Gloves", ring1="Kishar Ring", ring2="Rahab Ring",
        back="Sucellos's Cape", waist="Witful Belt", legs="Ayanmo Cosciales +2", feet="Carmine Greaves +1"
    }

    -----------------------------------
    -- Midcast sets
    -----------------------------------
    sets.midcast.Enfeebling = {
        main="Contemplator +1", sub="Enki Strap", ammo="Regal Gem",
        head="Viti. Chapeau +3", neck="Duelist's Torque +2", ear1="Regal Earring", ear2="Snotra Earring",
        body="Lethargy Sayon +3", hands="Kaykaus Cuffs +1", ring1="Stikini Ring +1", ring2="Kishar Ring",
        back="Sucellos's Cape", waist="Obstin. Sash", legs="Chironic Hose", feet="Vitiation Boots +3"
    }

    sets.midcast.Enhancing = {
        main="Colada", sub="Ammurapi Shield",
        head="Telchine Cap", neck="Duelist's Torque +2",
        body="Viti. Tabard +3", hands="Atrophy Gloves +3",
        waist="Embla Sash", legs="Carmine Cuisses +1", feet="Lethargy Houseaux +3"
    }

    sets.midcast.Healing = {
        main="Daybreak", sub="Ammurapi Shield",
        head="Vanya Hood", neck="Incanter's Torque", ear1="Mendi. Earring", ear2="Meili Earring",
        body="Viti. Tabard +3", hands="Kaykaus Cuffs +1", ring1="Defending Ring", ring2="Sirona's Ring",
        back="Sucellos's Cape", waist="Bishop's Sash", legs="Atrophy Tights +3", feet="Vanya Clogs"
    }

    sets.midcast.Elemental = {
        main="Bunzi's Rod", sub="Ammurapi Shield", ammo="Pemphredo Tathlum",
        head="Lethargy Chappel +3", neck="Sibyl Scarf", ear1="Regal Earring", ear2="Malignance Earring",
        body="Amalric Doublet +1", hands="Amalric Gages +1", ring1="Freke Ring", ring2="Metamor. Ring +1",
        back="Sucellos's Cape", waist="Refoccilation Stone", legs="Amalric Slops +1", feet="Amalric Nails +1"
    }

    -----------------------------------
    -- Idle and Engaged
    -----------------------------------
    sets.idle = {
        main="Daybreak", sub="Ammurapi Shield",
        head="Viti. Chapeau +3", neck="Loricate Torque +1", ear1="Etiolation Earring", ear2="Odnowa Earring +1",
        body="Shamash Robe", hands="Nyame Gauntlets", ring1="Defending Ring", ring2="Stikini Ring +1",
        back="Moonbeam Cape", waist="Flume Belt +1", legs="Nyame Flanchard", feet="Nyame Sollerets"
    }

    sets.engaged = {
        main="Naegling", sub="Blurred Shield +1",
        head="Malignance Chapeau", neck="Anu Torque", ear1="Telos Earring", ear2="Cessance Earring",
        body="Malignance Tabard", hands="Malignance Gloves", ring1="Chirich Ring +1", ring2="Petrov Ring",
        back="Sucellos's Cape", waist="Windbuffet Belt +1", legs="Carmine Cuisses +1", feet="Malignance Boots"
    }
end

-----------------------------------
-- Spell Handlers
-----------------------------------
function precast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    end
end

function midcast(spell)
    if spell.skill == 'Enfeebling Magic' then
        equip(sets.midcast.Enfeebling)
    elseif spell.skill == 'Enhancing Magic' then
        equip(sets.midcast.Enhancing)
    elseif spell.skill == 'Healing Magic' then
        equip(sets.midcast.Healing)
    elseif spell.skill == 'Elemental Magic' then
        equip(sets.midcast.Elemental)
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
