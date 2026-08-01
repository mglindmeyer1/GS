require('AneyTarget')

function pretarget(spell)
    if sync_target_if_needed(spell) then return end
end

luopan_mode = 'Tank'


function get_sets()
    -- Fast Cast Set
    sets.precast = {}

    sets.precast.JA = {}
    sets.precast.JA['Bolster'] = {body="Bagua Tunic"}
    sets.precast.JA['Full Circle'] = {head="Bagua Galero"}
    sets.precast.JA['Radial Arcana'] = {feet="Bagua Sandals"}
    sets.precast.JA['Life Cycle'] = {body="Geomancy Tunic"}
    sets.precast.JA['Mending Halation'] = {legs="Bagua Pants"}
    sets.precast.JA['Concentric Pulse'] = {head="Bagua Galero"}
    
    sets.precast.FC = {
        main="Grioavolr", sub="Clerisy Strap", range="Dunna",
        head="Vanya Hood", neck="Voltsurge Torque",
        ear1="Loquac. Earring", ear2="Etiolation Earring",
        body="Shango Robe", hands="Geomancy Mitaines +3",
        ring1="Prolix Ring", ring2="Lebeche Ring",
        back="Lifestream Cape", waist="Embla Sash", legs="Geomancy Pants", feet="Regal Pumps"
    }


    -- Midcast Sets
    sets.midcast = {}
    sets.midcast.Geomancy = {
        main="Solstice", sub="Culminus", range="Dunna",
        head="Azimuth Hood +2", body="Bagua Tunic",
        hands="Geomancy Mitaines", legs="Bagua Pants", feet="Azimuth Gaiters +1",
        neck="Deceiver's Torque", ear1="Mendi. Earring", ear2="Gifted Earring",
        ring1="Stikini Ring +1", ring2="Sangoma Ring",
        back="Lifestream Cape", waist="Austerity Belt"
    }

    sets.midcast.Indi = set_combine(sets.midcast.Geomancy, {
        legs="Bagua Pants", feet="Azimuth Gaiters +2",
        back="Lifestream Cape", hands="Geomancy Mitaines"
    })

    sets.midcast.Cure = {
        main="Gada", sub="Sors Shield",
        head="Vanya Hood", body="Vanya Robe",
        hands="Telchine Gloves", legs="Geomancy Pants", feet="Vanya Clogs",
        neck="Voltsurge Torque", ear1="Mendi. Earring", ear2="Roundel Earring",
        ring1="Janniston Ring",ring2 = "Lebeche Ring", back="Tempered Cape +1", waist="Austerity Belt"
    }

    sets.midcast.Elemental = {
        main="Bunzi's Rod", sub="Culminus",ammo="Ghastly Tathlum",
        head="Agwu's Cap", body="Agwu's Robe",
        hands="Agwu's Gages", legs="Agwu's Slops", feet="Agwu's Pigaches",
        neck="Sanctity Necklace", ear1="Hecate's Earring", ear2="Novio Earring",
        ring1="Stikini Ring +1", ring2="Acumen Ring", back="Toro Cape", waist="Eschan Stone"
    }

    sets.midcast.FC = {
        main="Grioavolr", sub="Clerisy Strap", range="Dunna",
        head="Vanya Hood", neck="Voltsurge Torque",
        ear1="Loquac. Earring", ear2="Etiolation Earring",
        body="Agwu's Robe", hands="Agwu's Gages",
        ring1="Kishar Ring", ring2="Rahab Ring",
        back="Lifestream Cape", waist="Embla Sash", legs="Geomancy Pants", feet="Regal Pumps +1"
    }

    -- Idle Set
    sets.idle = {
        main="Solstice", sub="Culminus", range="Dunna",
        head="Befouled Crown", body="Agwu's Robe",
        hands="Bagua Mitaines", legs="Assid. Pants +1", feet="Geomancy Sandals",
        neck="Loricate Torque", ring1="Stikini Ring +1", ring2="Gelatinous Ring",
        back="Umbra Cape", waist="Fucho-no-Obi",ear1="Handler's Earring +1", ear2="Antivenom Earring"
    }

    -- Luopan Idle Modes
    sets.luopan = {}
    sets.luopan.Tank = {
        main="Solstice", sub="Culminus", range="Dunna",
        head="Azimuth Hood +2", body="Telchine Chas.", hands="Geomancy Mitaines",
        legs="Telchine Braconi", feet="Bagua Sandals",
        neck="Bagua Charm", waist="Isa Belt", ring1="Stikini Ring +1", ring2="Gelatinous Ring",
        back="Lifestream Cape",ear1="Handler's Earring +1", ear2="Hypaspist Earring"
    }

    sets.luopan.Regen = set_combine(sets.luopan.Tank, {
        body="Telchine Chas.", hands="Telchine Gloves", legs="Telchine Braconi", feet="Telchine Pigaches"
    })

    sets.luopan.Damage = set_combine(sets.luopan.Tank, {
        main="Solstice", sub="Culminus", head="Mallquis Chapeau",
        body="Bagua Tunic", hands="Bagua Mitaines"
    })


    -- Engaged Set
    sets.engaged = {
        main="Daybreak", sub="Genmei Shield",
        head="Jhakri Coronal +1", body="Jhakri Robe +1",
        hands="Jhakri Cuffs +1", legs="Jhakri Slops +1", feet="Jhakri Pigaches +1",
        neck="Combatant's Torque", ring1="Petrov Ring", ring2="Chirich Ring +1",
        back="Moonbeam Cape", waist="Grunfeld Rope"
    }
end

function precast(spell)
    if spell.type == 'JobAbility' and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    elseif spell.name:startswith('Geo-') and pet.isvalid and pet.name == 'Luopan' then
        cancel_spell()
        send_command('input /ja "Full Circle" <me>; wait 1.5; input /ma "'..spell.name..'" <t>')
        return
    elseif spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    end
end
function midcast(spell)

    local skill = spell.skill or ''

    if spell.name:startswith('Indi') then
        equip(sets.midcast.Indi)
    elseif skill == 'Geomancy' or spell.name:startswith('Geo-') then
        equip(sets.midcast.Geomancy)
    elseif skill == 'Healing Magic' then
        equip(sets.midcast.Cure)
    elseif skill == 'Elemental Magic' then
        equip(sets.midcast.Elemental)
    else
        equip(sets.midcast.FC)
    end
end

function aftercast(spell)
    if pet.isvalid and pet.name == 'Luopan' then
        equip(sets.luopan[luopan_mode])
    elseif player.status == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end

function status_change(new, old)
    if new == 'Engaged' then
        equip(sets.engaged)
    elseif pet.isvalid and pet.name == 'Luopan' then
        equip(sets.luopan[luopan_mode])
    else
        equip(sets.idle)
    end
end

function pet_change(pet, gain)
    if gain and pet.name == 'Luopan' then
        equip(sets.luopan[luopan_mode])
    else
        if player.status == 'Engaged' then
            equip(sets.engaged)
        else
            equip(sets.idle)
        end
    end
end

function self_command(command)
    if command == 'lmode' then
        if luopan_mode == 'Tank' then
            luopan_mode = 'Regen'
        elseif luopan_mode == 'Regen' then
            luopan_mode = 'Damage'
        else
            luopan_mode = 'Tank'
        end
        windower.add_to_chat(200, 'Luopan Mode: '..luopan_mode)
        if pet.isvalid and pet.name == 'Luopan' then
            equip(sets.luopan[luopan_mode])
        end
    end
end
