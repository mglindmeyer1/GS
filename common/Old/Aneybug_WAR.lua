-- WAR GearSwap Basic Template
function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    -- Fast Cast
    sets.precast.FC = {
        ammo="Impatiens",
        head="Cizin Helm +1",
        neck="Voltsurge Torque",
        ear1="Loquac. Earring",
        ring1="Prolix Ring",
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Berserk'] = {body="Pumm. Lorica +3", feet="Agoge Calligae +3","Cichol's Mantle"}
    sets.precast.JA['Warcry'] = {head="Agoge Mask +3"}
    sets.precast.JA['Defender'] = {hands="Agoge Mufflers +3"}
    sets.precast.JA['Aggressor'] = {body="Agoge Lorica +3", head="Pummeler's Mask +3"}
    sets.precast.JA['Mighty Strikes'] = {hands="Agoge Mufflers +3"}
    sets.precast.JA["Warrior's Charge"] = {legs="Agoge Cuisses +3"}
    sets.precast.JA["Tomahawk"] = {ammo="Thr. Tomahawk"}

    -- Weaponskills
    sets.precast.WS = {
        head="Sakpata's Helm",
        body="Sakpata's Plate",
        hands="Sulev. Gauntlets +2",
        legs="Sulev. Cuisses +2",
        feet="Sulev. Leggings +2",
        neck="Warrior's Bead Necklace",
        ear1="Schere Earring",
        ear2="Thrud Earring",
        ring1="Petrov Ring",
        ring2="Rajas Ring",
        waist="Windbuffet Belt",
        back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
    }

    -- Idle Set
    sets.idle = {

        head="Sakpata's Helm",
        body="Sakpata's Plate",
        hands="Sakpata's Gauntlets",
        legs="Sakpata's Cuisses",
        waist="Flume Belt",
        feet="Hermes' Sandals",
        neck="Loricate Torque +1",
        ring1="Murky Ring",
        ring2="Gelatinous Ring",
        ear1="Alabaster Earring",
        ear2="Eabani Earring",
        back="Moonbeam Cape"
    }

    -- Engaged Set
    sets.engaged = {
        head="Flamma Zucchetto +2",
        body="Sakpata's Plate",
        hands="Sakpata's Gauntlets",
        legs="Pumm. Cuisses +2",
        feet="Flamma Gambieras +2",
        neck="Warrior's Bead Necklace",
        ear1="Schere Earring",
        ear2="Boii Earring",
        ring1="Chirich Ring",
        ring2="Chirich Ring",
        waist="Ioskeha Belt",
        back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10',}}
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

