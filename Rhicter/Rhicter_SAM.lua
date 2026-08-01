-- Simple SAM GearSwap
-- Nova-approved 💖

function get_sets()
    sets = {}

    ---------------------
    -- Weapon Skills
    ---------------------
    sets.precast = {}
    sets.precast.WS = {
        head="Mpaca's Cap",
        body="Sakonji Domaru +3",
        hands="Kasuga Kote +2",
        legs="Hiza. Hizayoroi +2",
        feet="Kas. Sune-Ate +2",
        neck="Sam. Nodowa +1",
        waist="Ioskeha Belt",
        left_ear="Mache Earring",
        right_ear={ name="Kasuga Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
        left_ring="Epaminondas's Ring",
        right_ring="Sroda Ring",
        back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%','Phys. dmg. taken-8%',}},
    }

    sets.precast.WS["Tachi: Fudo"] = sets.precast.WS
    sets.precast.WS["Tachi: Shoha"] = sets.precast.WS

    ---------------------
    -- Job Abilities
    ---------------------
    sets.precast.JA = {}
    sets.precast.JA["Meditate"] = {head="Wakido Kabuto +3", back="Smertrios's Mantle"}
    sets.precast.JA["Hasso"] = {}
    sets.precast.JA["Seigan"] = {}

    ---------------------
    -- Idle
    ---------------------
    sets.idle = {
         head="Kasuga Kabuto +2",
        body="Kasuga Domaru +2",
        hands="Mpaca's Gloves",
        legs="Kasuga Haidate +2",
        feet="Mpaca's Boots",
        neck="Loricate Torque +1",
        waist="Flume Belt",
        left_ear="Mache Earring",
        right_ear={ name="Kasuga Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
        left_ring="Warp Ring",
        right_ring="Shneddick Ring",
        back="Moonbeam Cape"
    }

    ---------------------
    -- Engaged
    ---------------------
    sets.engaged = {
        ammo="Hagneia Stone",
        head="Kasuga Kabuto +2",
        body="Kasuga Domaru +2",
        hands="Flam. Manopolas +2",
        legs="Kasuga Haidate +2",
        feet="Flam. Gambieras +2",
        neck="Sam. Nodowa +1",
        waist="Ioskeha Belt",
        left_ear="Mache Earring",
        right_ear={ name="Kasuga Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+6','Mag. Acc.+6',}},
        left_ring="Petrov Ring",
        right_ring="Rajas Ring",
        back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}},
    }


end

--------------------------------------------------
-- Precast
--------------------------------------------------
function precast(spell)
    if spell.type == "WeaponSkill" then
        equip(sets.precast.WS[spell.name] or sets.precast.WS)
    elseif spell.type == "JobAbility" and sets.precast.JA[spell.name] then
        equip(sets.precast.JA[spell.name])
    end
end

--------------------------------------------------
-- Aftercast
--------------------------------------------------
function aftercast(spell)
    status_change(player.status)
end

--------------------------------------------------
-- Status Change
--------------------------------------------------
function status_change(new, old)
    if new == "Engaged" then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end
