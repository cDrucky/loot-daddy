local addonName, LD = ...

LD.Data.ItemNames = {
    [249275] = "Bulwark Of Noble Resolve",
    [249319] = "Endless March Waistwrap",
    [249335] = "Imperators Banner",
    [249344] = "Light Company Guidion",
    [249323] = "Leggings Of The Devouring Advance",
    [249313] = "Light Judged Spaulders",
    [249326] = "Lights March Bracers",
    [249310] = "Robes Of The Voidbound",
    [249320] = "Sabatons Of Obscurement",
    [249279] = "Sunstrike Rifle",
    [249334] = "Void Claimed Shinkickers",
    [249293] = "Weight Of Command",
    [249315] = "Voracious Wristwraps",
    [249327] = "Void Skinned Bracers",
    [249317] = "Frenzys Rebuke",
    [249332] = "Parasite Stompers",
    [249336] = "Signet Of The Starved Beast",      
    [249342] = "Heart Of Ancient Hunger",
    [249925] = "Hungering Victory",
    [249302] = "Inescapable Reach",
    [249276] = "Grimoire Of The Eternal Light",    
    [249308] = "Despotic Raiment",
    [249314] = "Twisted Twilight Sash",
    [249304] = "Fallen Kings Cuffs",
    [249316] = "Crown Of The Fractured Tyrant",    
    [249337] = "Ribbon Of Coiled Malice",
    [249341] = "Volatile Void Suffuser",
    [249340] = "Wraps Of Cosmic Madness",
    [249298] = "Tormentors Bladed Fists",
    [249281] = "Blade Of The Final Twilight",      
    [249302] = "Inescapable Reach",
    [249305] = "Slippers Of The Midnight Flame",   
    [249321] = "Vaelgors Fearsome Grasp",
    [249318] = "Nullwalkers Dread Epaulettes",     
    [249331] = "Ezzoraks Gloombind",
    [249370] = "Draconic Nullcape",
    [249339] = "Gloom Spattered Dreadscale",       
    [249346] = "Vaelgors Final Stare",
    [249280] = "Emblazoned Sunglaive",
    [249287] = "Clutchmates Caress",
    [249330] = "War Chaplains Grips",
    [249333] = "Blooming Barklight Spaulders",     
    [249303] = "Waistcord Of The Judged",
    [249311] = "Lightblood Greaves",
    [249369] = "Bond Of Light",
    [249808] = "Litany Of Lightblind Wrath",       
    [249294] = "Blade Of The Blind Verdict",       
    [249277] = "Bellamys Final Judgement",
    [249329] = "Gaze Of The Unrestrained",
    [249312] = "Nightblades Pantaloons",
    [249382] = "Canopy Walkers Footwraps",
    [249325] = "Untethered Berserkers Grips",      
    [249380] = "Hate Tied Waistchain",
    [249309] = "Sunbound Breastplate",
    [249809] = "Locus Walkers Ribbon",
    [249345] = "Ranger Captains Iridescent Insignia",
    [249295] = "Turalyons False Echo",
    [260423] = "Arators Swift Remembrance",        
    [249288] = "Ranger Captains Lethal Recurve", 
    [249368] = "Eternal Voidsong Chain",
    [249373] = "Dream Scorched Striders",
    [249374] = "Scorn Scarred Shulkas Belt",       
    [249371] = "Scornbane Waistguard",
    [249381] = "Greaves Of The Unformed",
    [249278] = "Alnscorned Spire",
    [249922] = "Tome Of Alnscorned Regret",        
    [249343] = "Gaze Of The Alnseer",
    [249805] = "Undreamt Gods Oozing Vestige",     
    [249912] = "Robes Of Endless Oblivion",        
    [249913] = "Mask Of Darkest Intent",
    [249914] = "Oblivion Guise",
    [249915] = "Extinction Guards",
    [249920] = "Eye Of Midnight",
    [249811] = "Light Of The Cosmic Crescendo",    
    [249810] = "Shadow Of The Empyrean Requiem",   
    [250247] = "Amulet of the Abyssal Hymn",   
    [260408] = "Lightless Lament",
    [249296] = "Alahendal The Dawnsong",
    [249286] = "Brazier Of The Dissonant Dirge",   
    [249376] = "Whisper Inscribed Sash",
    [249328] = "Echoing Void Mantle",
    [249322] = "Radiant Clutchtenders Jerkin",     
    [249324] = "Eternal Flame Scaleguards",        
    [249377] = "Darkstrider Treads",
    [249307] = "Emberborn Grasps",
    [249919] = "Sindorei Band Of Hope",
    [249806] = "Radiant Plume",
    [260235] = "Umbral Plume",
    [249807] = "The Eternal Egg",
    [249283] = "Belomelorn The Shattered Talon",   
    [249284] = "Belorens Swift Talon",
    [249921] = "Thalassian Dawnguard",
}

LD.Data.BiS = {
    [249275] = {    -- Bulwark Of Noble Resolve
        PALADIN = {"Protection"}},  
    [249344] = {    -- Light Company Guidion
        DEATHKNIGHT = {"Unholy", "Blood", "Frost"},
        DRUID = {"Guardian"},
        ROGUE = {"Subtlety"}
    }, 
    [249319] = {},  -- Endless March Waistwrap
    [249335] = {},  -- Imperators Banner
    [249323] = {},  -- Leggings Of The Devouring Advance
    [249313] = {},  -- Light Judged Spaulders
    [249326] = {},  -- Lights March Bracers
    [249310] = {},  -- Robes Of The Voidbound
    [249320] = {},  -- Sabatons Of Obscurement
    [249279] = {},  -- Sunstrike Rifle
    [249334] = {},  -- Void Claimed Shinkickers
    [249293] = {},  -- Weight Of Command
    [249315] = {},  -- Voracious Wristwraps
    [249327] = {},  -- Void Skinned Bracers
    [249317] = {},  -- Frenzys Rebuke
    [249332] = {},  -- Parasite Stompers
    [249336] = {    -- Signet Of The Starved Beast
        WARLOCK = {"Demonology"},
        PRIEST = {"Holy"},
        MONK = {"Brewmaster"},
        HUNTER = {"Marksmanship"}
    },  
    [249342] = {},  -- Heart Of Ancient Hunger
    [249925] = {    -- Hungering Victory
        ROGUE = {"Subtlety"}
    },  
    [249302] = {},  -- Inescapable Reach
    [249276] = {    -- Grimoire Of The Eternal Light
        WARLOCK = {"Affliction"}
        EVOKER {"Devastation", "Augmentation"}
    },  
    [249308] = {},  -- Despotic Raiment
    [249314] = {},  -- Twisted Twilight Sash
    [249304] = {},  -- Fallen Kings Cuffs
    [249316] = {},  -- Crown Of The Fractured Tyrant
    [249337] = {    -- Ribbon Of Coiled Malice
        MONK = {"Mistweaver"}
    },  
    [249341] = {    -- Volatile Void Suffuser
        DRUID = {"Restoration"},
        PRIEST = {"Discipline"},
        MONK = {"Mistweaver"}
    },  
    [249340] = {},  -- Wraps Of Cosmic Madness
    [249298] = {},  -- Tormentors Bladed Fists
    [249281] = {},  -- Blade Of The Final Twilight
    [249302] = {},  -- Inescapable Reach
    [249305] = {},  -- Slippers Of The Midnight Flame
    [249321] = {},  -- Vaelgors Fearsome Grasp
    [249318] = {},  -- Nullwalkers Dread Epaulettes
    [249331] = {},  -- Ezzoraks Gloombind
    [249370] = {
        PRIEST = {"Shadow"}
    },  -- Draconic Nullcape
    [249339] = {},  -- Gloom Spattered Dreadscale
    [249346] = {    -- Vaelgors Final Stare
        DEMONHUNTER = {"Devourer"},
        DRUID = {"Balance"},
        EVOKER = {"Devastation", "Augmentation"},
        MAGE = {"Arcane", "Frost", "Fire"},
        PRIEST = {"Shadow", "Discipline"},
        SHAMAN = {"Elemental"}
        WARLOCK = {"Demonology", "Destruction"}
    },  
    [249280] = {},  -- Emblazoned Sunglaive
    [249287] = {    -- Clutchmates Caress
        SHAMAN = {"Enhancement"}
    },  
    [249330] = {},  -- War Chaplains Grips
    [249333] = {},  -- Blooming Barklight Spaulders
    [249303] = {},  -- Waistcord Of The Judged
    [249311] = {},  -- Lightblood Greaves
    [249369] = {    -- Bond Of Light
        HUNTER = {"Beast Mastery", "Survival"},
        EVOKER = {"Preservation"}
    },  
    [249808] = {    -- Litany Of Lightblind Wrath
        PRIEST = {"Discipline", "Holy"}
    },  
    [249294] = {    -- Blade Of The Blind Verdict
        EVOKER = {"Devastation"}
    },  
    [249277] = {    -- Bellamys Final Judgement
        WARRIOR = {"Fury"},
        PALADIN = {"Retribution"},
        DEATHKNIGHT = {"Unholy", "Frost"}
    },  
    [249329] = {    -- Gaze Of The Unrestrained
        DEATHKNIGHT = {"Unholy","Blood", "Frost"},
        DEMONHUNTER = {"Havoc", "Vengeance", "Devourer"},
        DRUID = {"Feral", "Guardian", "Balance", "Restoration"},
        EVOKER = {"Devastation", "Augmentation", "Preservation"},
        HUNTER = {"Beast Mastery", "Survival" },
        MAGE = {"Arcane", "Frost"},
        MONK = {"Brewmaster", "Windwalker"},
        PALADIN = {"Protection", "Retribution", "Holy"},
        PRIEST = {"Shadow", "Discipline"},
        ROGUE = {"Assassin", "Outlaw", "Subtlety"},
        SHAMAN = {"Enhancement", "Restoration"},
        WARLOCK = {"Affliction", "Demonology", "Destruction"},
        WARRIOR = {"Arms", "Fury", "Protection"}
    },  
    [249312] = {},  -- Nightblades Pantaloons
    [249382] = {},  -- Canopy Walkers Footwraps
    [249325] = {},  -- Untethered Berserkers Grips
    [249380] = {},  -- Hate Tied Waistchain
    [249309] = {},  -- Sunbound Breastplate
    [249809] = {    -- Locus Walkers Ribbon
        DEMONHUNTER = {"Devourer"},
        MAGE = {"Fire"},
        PRIEST = {"Shadow", "Holy"},
        SHAMAN = {"Elemental", "Restoration"}
        WARLOCK = {"Demonology", "Destruction"},
        EVOKER = {"Preservation"},
        DRUID = {"Restoration"},
        PALADIN = {"Holy"}
    },  
    [249345] = {    -- Ranger Captains Iridescent Insignia
        DEMONHUNTER = {"Havoc", "Vengeance"},
        HUNTER = {"Marksmanship"},
        MONK = {"Brewmaster"},
        ROGUE = {"Outlaw"}
    },  
    [249295] = {},  -- Turalyons False Echo
    [260423] = {    -- Arators Swift Remembrance
        MONK = {"Mistweaver"}
    },  
    [249368] = {    -- Eternal Voidsong Chain
        PRIEST = {"Shadow", "Discipline"},
        WARLOCK = {"Demonology", "Affliction"},
        ROGUE = {"Subtlety"},
        DEMONHUNTER = {"Vengeance"},
        DEATHKNIGHT = {"Blood"}
    },  
    [249288] = {},  -- Ranger Captains Lethal Recurve
    [249373] = {},  -- Dream Scorched Striders
    [249374] = {},  -- Scorn Scarred Shulkas Belt
    [249371] = {},  -- Scornbane Waistguard
    [249381] = {},  -- Greaves Of The Unformed
    [249278] = {},  -- Alnscorned Spire
    [249922] = {    -- Tome Of Alnscorned Regret
        PRIEST = {"Shadow"},
        DRUID = {"Restoration"}
    },  
    [249343] = {},  -- Gaze Of The Alnseer
    [249805] = {},  -- Undreamt Gods Oozing Vestige
    [249912] = {},  -- Robes Of Endless Oblivion
    [249913] = {},  -- Mask Of Darkest Intent
    [249914] = {},  -- Oblivion Guise
    [249915] = {},  -- Extinction Guards
    [249920] = {    -- Eye Of Midnight
        WARRIOR = {"Fury"}
        WARLOCK = {"Demonology"},
        SHAMAN = {"Enhancement"},
        PRIEST = {"Shadow", "Discipline"},
        PALADIN = {"Retribution"},
        MAGE = {"Frost", "Fire"},
        HUNTER = {"Beast Mastery", "Survival"},
        EVOKER = {"Devastation", "Augmentation", "Preservation"},
        DRUID = {"Restoration"},
        DEMONHUNTER = {"Vengeance"},
        DEATHKNIGHT = {"Blood"}
    },  
    [249811] = {},  -- Light Of The Cosmic Crescendo
    [250247] = {    -- Amulet of the Abyssal Hymn
        WARRIOR = {"Fury"},
        SHAMAN = {"Enhancement"},
        PRIEST = {"Holy"},
        PALADIN = {"Retribution"},
        MAGE = {"Frost", "Fire"},
        HUNTER = {"Beast Mastery", "Marksmanship", "Survival"}
        MONK = {"Mistweaver"},
        DRUID = {"Restoration"},
        DEMONHUNTER = {"Havoc"},
        DEATHKNIGHT = {"Unholy", "Frost"}
    },  
    [249810] = {    -- Shadow Of The Empyrean Requiem
        MAGE = {"Fire"},
        WARLOCK = {"Affliction", "Destruction"}
    },  
    [260408] = {
        DEMONHUNTER = {"Vengeance", "Havoc"}
    },  -- Lightless Lament
    [249296] = {},  -- Alahendal The Dawnsong
    [249286] = {
        PRIEST = {"Shadow"}
    },  -- Brazier Of The Dissonant Dirge
    [249376] = {},  -- Whisper Inscribed Sash
    [249328] = {},  -- Echoing Void Mantle
    [249322] = {},  -- Radiant Clutchtenders Jerkin
    [249324] = {},  -- Eternal Flame Scaleguards
    [249377] = {},  -- Darkstrider Treads
    [249307] = {},  -- Emberborn Grasps
    [249919] = {    -- Sindorei Band Of Hope
        HUNTER = {"Marksmanship"},
        EVOKER = {"Devastation"},
        DEMONHUNTER = {"Havoc"},
        DEATHKNIGHT = {"Unholy", "Frost"}
    },  
    [249806] = {    -- Radiant Plume
        DEATHKNIGHT = {"Blood", "Frost"},
        DEMONHUNTER = {"Havok", "Vengeance"},
        DRUID = {"Feral", "Guardian"},
        HUNTER = {"Beast Mastery", "Marksmanship", "Survival" },
        MONK = {"Brewmaster", "Windwalker"},
        PALADIN = {"Protection", "Retribution"},
        ROGUE = {"Assassin", "Outlaw"},
        SHAMAN = {"Enhancement"},
        WARRIOR = {"Arms", "Fury", "Protection"}
    },  
    [260235] = {    -- Umbral Plume
        DEATHKNIGHT = {"Blood", "Frost"},
        DEMONHUNTER = {"Havok", "Vengeance"},
        DRUID = {"Feral", "Guardian"},
        HUNTER = {"Beast Mastery", "Marksmanship", "Survival" },
        MONK = {"Brewmaster", "Windwalker"},
        PALADIN = {"Protection", "Retribution"},
        ROGUE = {"Assassin", "Outlaw"},
        SHAMAN = {"Enhancement"},
        WARRIOR = {"Arms", "Fury", "Protection"}
    }, 
    [249807] = {},  -- The Eternal Egg
    [249283] = {    -- Belomelorn The Shattered Talon
        PRIEST = {"Shadow", "Discipline"},
        DRUID = {"Restoration"}
    },  
    [249284] = {},  -- Belorens Swift Talon
    [249921] = {},  -- Thalassian Dawnguard
}