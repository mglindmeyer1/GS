function get_sets()
    
        
    -- Tables for different gear phases
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}

    

    -----------------------------------
    -- Fast Cast for all spells
    -----------------------------------
    sets.precast.FC = {
    ammo="Psilomene",
    head="Atrophy Chapeau",
    body="Shango Robe",
    hands="Aya. Manopolas +2",
    legs="Aya. Cosciales +2",
    feet="Chelona Boots",
    neck="Dls. Torque +1",
    waist="Witful Belt",
    left_ear="Loquac. Earring",
    right_ear="Mendi. Earring",
    left_ring="Perception Ring",
    right_ring="Ayanmo Ring",
    back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} 
    }

    -----------------------------------
    -- WS sets
    -----------------------------------
    sets.precast.WS = {
    ammo="",
    head="Vitiation Chapeau +3",
    body="Ayanmo Corazza +2",
    hands="Jhakri Cuffs +2",
    legs="Jhakri Slops +2",
    feet="Jhakri Pigaches +2",
    neck="Asperity Necklace",
    waist="Potent Belt",
    left_ear="Steelflash Earring",
    right_ear="Bladeborn Earring",
    left_ring="Vehemence Ring",
    right_ring="Enlivened Ring",
    back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
}

    -----------------------------------
    -- Midcast sets
    -----------------------------------
    sets.midcast.Enfeebling = {
    ammo="Ombre Tathlum +1",
    head="Vitiation Chapeau +3",
    body={ name="Vanya Robe", augments={'HP+50','MP+50','"Refresh"+2',}},
    hands="Jhakri Cuffs +2",
    legs="Chironic Hose",
    feet="Jhakri Pigaches +2",
    neck="Dls. Torque +1",
    waist="Witful Belt",
    left_ear="Sortiarius Earring",
    right_ear="Mendi. Earring",
    left_ring="Stikini Ring",
    right_ring="Stikini Ring +1",
    back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} 
    }

    sets.midcast.Enhancing = {
        ammo="Ombre Tathlum +1",
        main="", sub="Ammurapi Shield",
        head="Telchine Cap", neck="Duelist's Torque +1",
        body="Viti. Tabard +3", hands="Atrophy Gloves",
        waist="Embla Sash", legs="Carmine Cuisses +1", feet="Lethargy Houseaux", back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} ,
    }

    sets.midcast.Healing = {
    ammo="Ombre Tathlum +1",
    head="Vanya Hood",
    body={ name="Kaykaus Bliaut", augments={'MP+60','"Cure" potency +5%','"Conserve MP"+6',}},
    hands="Bunzi's Gloves",
    legs="Bunzi's Pants",
    feet={ name="Vanya Clogs", augments={'"Cure" potency +5%','"Cure" spellcasting time -15%','"Conserve MP"+6',}},
    neck="Lasaia Pendant",
    waist="Austerity Belt",
    left_ear="Beatific Earring",
    right_ear="Mendi. Earring",
    left_ring="Ephedra Ring",
    right_ring="Menelaus's Ring",
    back="Solemnity Cape",

    }

    sets.midcast.Elemental = {
    ammo="Ombre Tathlum +1",
    head="Jhakri Coronal +2",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs={ name="Amalric Slops", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    feet="Jhakri Pigaches +2",
    neck="Stoicheion Medal",
    waist="Witful Belt",
    left_ear="Sortiarius Earring",
    right_ear="Mendi. Earring",
    left_ring="Acumen Ring",
    right_ring="Stikini Ring +1",
    back="Seshaw Cape",
    }

    -----------------------------------
    -- Idle and Engaged
    -----------------------------------
    sets.idle = {
    ammo="Psilomene",
    head="Vitiation Chapeau +3",
    body="Jhakri Robe +2",
    hands="Bunzi's Gloves",
    legs="Bunzi's Pants",
    feet="Bunzi's Sabots",
    neck="Loricate Torque +1",
    waist="Flume Belt",
    left_ear="Loquac. Earring",
    right_ear="Mendi. Earring",
    left_ring="Warp Ring",
    right_ring="Shneddick Ring",
    back="Moonbeam Cape"
    }

    sets.engaged = {
    ammo="Psilomene",
    head="Aya. Zucchetto +2",
    body="Ayanmo Corazza +2",
    hands="Bunzi's Gloves",
    legs="Aya. Cosciales +2",
    feet="Aya. Gambieras +2",
    neck="Asperity Necklace",
    waist="Dynamic Belt",
    left_ear="Steelflash Earring",
    right_ear="Bladeborn Earring",
    left_ring="Enlivened Ring",
    right_ring="Ayanmo Ring",
    back={name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}}
    }
end

-----------------------------------
-- Spell Handlers
-----------------------------------
function precast(spell)
    if spell.type == 'WeaponSkill' then
        if sets.precast.WS[spell.name] then
            equip(sets.precast.WS[spell.name])
        else
            equip(sets.precast.WS)
        end
        return
    end

    if  spell.action_type == 'Magic' then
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


    --gear.stp_jse_back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10',}}
    --gear.wsd_jse_back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
    --gear.fc_jse_back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+5','"Fast Cast"+10',}} 