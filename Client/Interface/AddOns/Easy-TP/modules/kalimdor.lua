-- Easy-TP : Kalimdor (carte 6.2.4 / build 21742)
-- Module separe : Easy-TP/modules/kalimdor_wod.lua (max 4 icones de teleportation par zone)
-- Remplace l'affichage de l'onglet Kalimdor (frame onglet_ka du .xml, conservee mais masquee).
-- A charger apres royaumesest.lua, kalimdor.lua et newcontinents.lua. Les commandes viennent des constantes ETP_...
-- Carte : limites db_worldmaparea_21742 ; positions = coordonnees reelles des commandes .go quand la map correspond.

local TAB_INDEX = 2
local OLD_FRAME = "onglet_ka"
local PAGE_NAME = "ETP_kalimdorPage"
local TITLE = "Kalimdor"
local MAP_FOLDER = "Kalimdor"

local MAX_PER_ZONE = 4
local places = {
    -- Teldrassil
    { c = "ETP_DARNASSUS", z = "Teldrassil", icon = "capitale_ally", w = 11, x = 310.0, y = 61.1,
      tip = "|cffFFFFFFTeldrassil\n|cff0070ddDarnassus\r|cff999999(Elfes de la nuit)" },
    { c = "ETP_SOMBREVALLON", z = "Teldrassil", icon = "ville_alliance", w = 11, x = 346.0, y = 50.5,
      tip = "|cffFFFFFFTeldrassil\n|cff0070ddSombrevallon" },
    { c = "ETP_DOLANAAR", z = "Teldrassil", icon = "ville_alliance", w = 11, x = 341.9, y = 64.9,
      tip = "|cffFFFFFFTeldrassil\n|cff0070ddDolanaar" },
    { c = "ETP_RUTTHERAN", z = "Teldrassil", icon = "ville_alliance", w = 11, x = 342.6, y = 87.2,
      tip = "|cffFFFFFFTeldrassil\n|cff0070ddRut'theran" },
    -- 
    { c = "ETP_TAUDISDAIGUEVIVE", z = "Teldrassil2", icon = "ville_alliance", w = 11, x = 327, y = 62,
      tip = "|cffFFFFFFTeldrassil\n|cff0070dd Taudis d'aigue-vive " },
      
     
    -- Sombrivage
    { c = "ETP_AUBERDINE", z = "Sombrivage", icon = "ville_alliance", w = 11, x = 353.4, y = 134.0,
      tip = "|cffFFFFFFSombrivage\n|cff0070ddAuberdine" },
    { c = "ETP_BONDISSANTE", z = "Sombrivage", icon = "ville_neutre", w = 11, x = 371.1, y = 120.2,
      tip = "|cffFFFFFFSombrivage\n|rRuines de Mathystra" },
      
       
    { c = "ETP_SINUEUSE", z = "Sombrivage", icon = "ville_neutre", w = 11, x = 357.9, y = 163.9,
      tip = "|cffFFFFFFSombrivage\n|rLa Sinueuse" },
    { c = "ETP_SOMBRIVAGE_GARY", z = "Sombrivage", icon = "ville_neutre", w = 11, x = 371.8, y = 105.3,
      tip = "|cffFFFFFFSombrivage\n|rRocher de Gary" },
    --
          { c = "ETP_BOSQUETDESANCIENS", z = "Sombrivage2", icon = "ville_alliance", w = 11, x = 357.9, y = 152,
      tip = "|cffFFFFFFSombrivage\n|cff0070ddBosquet des Anciens" },
       
    -- Île de Brume-azur
    { c = "ETP_EXODAR", z = "Île de Brume-azur", icon = "capitale_ally", w = 11, x = 244.2, y = 134.2,
      tip = "|cffFFFFFFÎle de Brume-azur\n|cff0070ddL'Exodar\r|cff999999(Draeneï)" },
    { c = "ETP_GUETDAZUR", z = "Île de Brume-azur", icon = "ville_alliance", w = 11, x = 254.8, y = 144.8,
      tip = "|cffFFFFFFÎle de Brume-azur\n|cff0070ddGuet d'Azur" },
    { c = "ETP_VALDAMMEN", z = "Île de Brume-azur", icon = "ville_alliance", w = 11, x = 284.5, y = 139.5,
      tip = "|cffFFFFFFÎle de Brume-azur\n|cff0070ddVal d'Ammen" },
    { c = "ETP_BRUMARGENT", z = "Île de Brume-azur", icon = "ville_alliance", w = 11, x = 226.5, y = 170.5,
      tip = "|cffFFFFFFÎle de Brume-azur\n|cff0070ddBrume-Argent" },
      
    -- Île de Brume-sang
    { c = "ETP_GUETDUSANG", z = "Île de Brume-sang", icon = "ville_alliance", w = 11, x = 241.4, y = 93.2,
      tip = "|cffFFFFFFÎle de Brume-sang\n|cff0070ddGuet du sang" },
    { c = "ETP_KESSEL", z = "Île de Brume-sang", icon = "ville_alliance", w = 11, x = 247.6, y = 106.8,
      tip = "|cffFFFFFFÎle de Brume-sang\n|cff0070ddCroisée de Kessel" },
      
    -- Reflet-de-Lune
    { c = "ETP_REFLETLUNE", z = "Reflet-de-Lune", icon = "ville_neutre", w = 11, x = 409.5, y = 114.7,
      tip = "|cffFFFFFFReflet-de-Lune\n|rReflet-de-Lune" },
    { c = "ETP_HAVRENUIT", z = "Reflet-de-Lune", icon = "ville_neutre", w = 11, x = 419.9, y = 101.9,
      tip = "|cffFFFFFFReflet-de-Lune\n|rHavrenuit" },
      
      
    -- Orneval
    { c = "ETP_ASTRANAAR", z = "Orneval", icon = "ville_alliance", w = 11, x = 371.2, y = 214.4,
      tip = "|cffFFFFFFOrneval\n|cff0070ddAstranaar" },
    { c = "ETP_CHANTDESFORETS", z = "Orneval", icon = "ville_alliance", w = 11, x = 430.2, y = 211.0,
      tip = "|cffFFFFFFOrneval\n|cff0070ddChant des forêts" },
    { c = "ETP_BOISBRISE", z = "Orneval", icon = "ville_horde", w = 11, x = 417.0, y = 223.1,
      tip = "|cffFFFFFFOrneval\n|cffff0000Poste de Bois-brisé" },
    { c = "ETP_BRASSENOIRE", z = "Orneval", icon = "instance", w = 11, x = 345.5, y = 185.4,
      tip = "|cffFFFFFFOrneval\n|cff9F3FFFProfondeurs de Brassenoire" },
    -- 
    { c = "ETP_VALDARGENT", z = "Orneval2", icon = "ville_horde", w = 11, x = 385.0, y = 222,
      tip = "|cffFFFFFFOrneval\n|cffff0000Refuge de Vent-d'Argent " },
    { c = "ETP_RAYNEBOIS", z = "Orneval2", icon = "ville_alliance", w = 11, x = 402.0, y = 220,
      tip = "|cffFFFFFFOrneval\n|cff0070ddRetraite de Raynebois " },
    { c = "ETP_MAESTRA", z = "Orneval2", icon = "ville_neutre", w = 11, x = 358, y = 192,
      tip = "|cffFFFFFFOrneval\n|cff0070ddPoste de Maestra" },
    { c = "ETP_GREVEDEZORAM", z = "Orneval2", icon = "ville_horde", w = 11, x = 334, y = 199,
      tip = "|cffFFFFFFOrneval\n|cffff0000La Greve de Zoram " },
    -- 
        { c = "ETP_ORENDIL", z = "Orneval3", icon = "ville_alliance", w = 11, x = 358, y = 180,
      tip = "|cffFFFFFFOrneval\n|cff0070ddRetraite d'orendil" },
 
    -- Gangrebois
    { c = "ETP_GRIFFEBRANCHE", z = "Gangrebois", icon = "ville_alliance", w = 11, x = 403.4, y = 142.0,
      tip = "|cffFFFFFFGangrebois\n|cff0070ddClairière de Griffebranche" },
    { c = "ETP_GRUMGUEULE", z = "Gangrebois", icon = "ville_neutre", w = 11, x = 406.6, y = 127.4,
      tip = "|cffFFFFFFGangrebois\n|rRepaire des Grumegueules" },
    { c = "ETP_SANCEMEURAUDE", z = "Gangrebois", icon = "ville_neutre", w = 11, x = 390.5, y = 187.6,
      tip = "|cffFFFFFFGangrebois\n|rSanctuaire d'émeraude" },
          { c = "ETP_JAEDENAR", z = "Gangrebois", icon = "ville_neutre", w = 11, x = 380.5, y = 167.6,
      tip = "|cffFFFFFFGangrebois\n|rJaedenar" },
    -- 
            { c = "ETP_BOSQUETDEMURMEVENT", z = "Gangrebois2", icon = "ville_alliance", w = 11, x = 380, y = 147,
      tip = "|cffFFFFFFGangrebois\n|cff0070ddBosquet de Murmevent" },     
           { c = "ETP_CLAIRIEREDARBREFER", z = "Gangrebois2", icon = "ville_horde", w = 11,  x = 385, y = 127,
      tip = "|cffFFFFFFGangrebois\n|cffff0000Clairiere d'Arbrefer" },      

    -- Berceau-de-l'Hiver
    { c = "ETP_PLUIEDETOILES", z = "Berceau-de-l'Hiver", icon = "ville_alliance", w = 11, x = 448.3, y = 121.2,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|cff0070ddVillage de Pluie-d'Étoiles" },
    { c = "ETP_LONGGUET", z = "Berceau-de-l'Hiver", icon = "ville_neutre", w = 11, x = 462.1, y = 129.3,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rLong-Guet" },
    { c = "ETP_SOURCESCHAUDES", z = "Berceau-de-l'Hiver", icon = "ville_neutre", w = 11, x = 418.2, y = 137.0,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rSources chaudes de givrefeu" },
    { c = "ETP_MAZTHORIL", z = "Berceau-de-l'Hiver", icon = "ville_neutre", w = 11, x = 452.2, y = 142.3,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rMazthoril" },
    -- 
    { c = "ETP_GORGEDUBLANCMURMURE", z = "Berceau-de-l'Hiver2", icon = "ville_neutre", w = 11, x = 460, y = 152.3,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rGorge du Blanc murmure" },
   { c = "ETP_LEBOSQUETCACHE", z = "Berceau-de-l'Hiver2", icon = "ville_neutre", w = 11, x = 467.1, y = 100.3,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rLe Bosquet Caché " },
     { c = "ETP_ROCDESSABRESDEGIVRE", z = "Berceau-de-l'Hiver2", icon = "ville_neutre", w = 11, x = 442, y = 91.3,
      tip = "|cffFFFFFFBerceau-de-l'Hiver\n|rRoc des Sabres de Givre"  },     
       
       
    -- Mont Hyjal
    { c = "ETP_HYJAL_AESSINA", z = "Mont Hyjal", icon = "ville_neutre", w = 11, x = 402.9, y = 166.9,
      tip = "|cffFFFFFFMont Hyjal\n|rAessina" },
    { c = "ETP_HYJAL_AVIANA", z = "Mont Hyjal", icon = "ville_neutre", w = 11, x = 419.3, y = 167.1,
      tip = "|cffFFFFFFMont Hyjal\n|rAviana" },
    { c = "ETP_HYJAL_CRATERE", z = "Mont Hyjal", icon = "ville_neutre", w = 11, x = 431, y = 159,
      tip = "|cffFFFFFFMont Hyjal\n|rNordrassil" },

    { c = "ETP_HYJAL_ASCENDANCE", z = "Mont Hyjal", icon = "ville_neutre", w = 11, x = 433.7, y = 192.7,
      tip = "|cffFFFFFFMont Hyjal\n|rCercle d’Ascendance" },
    -- 
    { c = "ETP_VEILLEDUDESTIN", z = "Mont Hyjal2", icon = "ville_neutre", w = 11, x = 465, y = 173.3,
      tip = "|cffFFFFFFMont Hyjal\n|rVeille du destin" },
    { c = "ETP_PORTESDESOTHANN", z = "Mont Hyjal2", icon = "ville_neutre", w = 11, x = 453, y = 179,
      tip = "|cffFFFFFFMont Hyjal\n|rPortes de Sothann" },
    { c = "ETP_FLECHEDESULFURON", z = "Mont Hyjal2", icon = "instance", w = 11, x = 421, y = 185.7,
      tip = "|cffFFFFFFMont Hyjal\n|cff9F3FFFFleche de Sulfuron " },
    { c = "ETP_SANCTUAIREDEMALORNE", z = "Mont Hyjal2", icon = "ville_neutre", w = 11, x = 409, y = 186,
      tip = "|cffFFFFFFMont Hyjal\n|rSanctuaire de Malorne " },
    { c = "ETP_COMMENDEMENTDUCREPUSCULE", z = "Mont Hyjal3", icon = "ville_neutre", w = 11, x = 417, y = 155.1,
      tip = "|cffFFFFFFMont Hyjal\n|rPoste de commandement du Crépuscule" },

    -- Azshara
    { c = "ETP_VALORMOK", z = "Azshara", icon = "ville_neutre", w = 11, x = 456.9, y = 195.7,
      tip = "|cffFFFFFFAzshara\n|Palais des plaisirs de Gallywix" },
    { c = "ETP_HALTETALRENDIS", z = "Azshara", icon = "ville_alliance", w = 11, x = 445.7, y = 214.8,
      tip = "|cffFFFFFFAzshara\n|cff0070ddHalte de Talrendis" },
    { c = "ETP_TOURDELDARA", z = "Azshara", icon = "ville_neutre", w = 11, x = 527.9, y = 181.7,
      tip = "|cffFFFFFFAzshara\n|rTour d'Eldara" },
    { c = "ETP_DUCHYDRAXIS", z = "Azshara", icon = "ville_horde", w = 11, x = 503, y = 196,
      tip = "|cffFFFFFFAzshara\n|rHavre Baille-Fonds" },

    -- Durotar
    { c = "ETP_ORGRIMMAR", z = "Durotar", icon = "capitale_horde", w = 11, x = 457.4, y = 243.9,
      tip = "|cffFFFFFFDurotar\n|cffff0000Orgrimmar\n|cff999999(Orcs)" },
    { c = "ETP_RAGEFEU", z = "Durotar", icon = "instance", w = 11, x = 456.2, y = 229.0,
      tip = "|cffFFFFFFDurotar\n|cff9F3FFFGouffre de Ragefeu" },
    { c = "ETP_TRANCHECOLLINE", z = "Durotar", icon = "ville_horde", w = 11, x = 464.1, y = 265.6,
      tip = "|cffFFFFFFDurotar\n|cffff0000Tranchecolline" },
    { c = "ETP_SENJIN", z = "Durotar", icon = "ville_horde", w = 11, x = 467.7, y = 290.1,
      tip = "|cffFFFFFFDurotar\n|cffff0000Village des Sen'jin" },

    -- Les Tarides
    { c = "ETP_LACROISEE", z = "Les Tarides", icon = "ville_horde", w = 11, x = 420.9, y = 280.5,
      tip = "|cffFFFFFFLes Tarides\n|cffff0000La Croisée" },
    { c = "ETP_LAMENTATION", z = "Les Tarides", icon = "instance", w = 11, x = 408.5, y = 289.0,
      tip = "|cffFFFFFFLes Tarides\n|cff9F3FFFLes cavernes des lamentations" },
    { c = "ETP_SOUILLESTRANCHEBAUGE", z = "Les Tarides", icon = "instance", w = 11, x = 412, y = 368.6,
      tip = "|cffFFFFFFLes Tarides\n|cff9F3FFFSouilles de Tranchebauge" },
    { c = "ETP_KRAALTRANCHEBAUGE", z = "Les Tarides", icon = "instance", w = 11, x = 394.2, y = 366.2,
      tip = "|cffFFFFFFLes Tarides\n|cff9F3FFFKraal de Tranchebauge" },
 
     { c = "ETP_RAMPARTDEMORSHAN", z = "Les Tarides2", icon = "ville_horde", w = 11, x = 405, y = 250.5,
      tip = "|cffFFFFFFLes Tarides du Nord\n|cffff0000Le Rampart de Mor'shan" },
      { c = "ETP_VIDEFANGE", z = "Les Tarides2", icon = "ville_horde", w = 11, x = 432, y = 254,
      tip = "|cffFFFFFFLes Tarides du Nord\n|cffff0000La Videfange" },
    { c = "ETP_OASISLUXURIANTE", z = "Les Tarides2", icon = "ville_neutre", w = 11, x = 418.5, y = 299.0,
      tip = "|cffFFFFFFLes Tarides du Nord\n|rOasis Luxuriante" },
     { c = "ETP_CABESTAN", z = "Les Tarides2", icon = "ville_neutre", w = 11, x = 442.6, y = 292.6, 
      tip = "|cffFFFFFFLes Tarides du Nord\n|rPort de Cabestan" },    
    -- 
        { c = "ETP_GUETDUNORD", z = "Les Tarides3", icon = "ville_alliance", w = 11, x = 439, y = 313, 
      tip = "|cffFFFFFFLes Tarides du Sud\n|cff0070ddFort de Guet-du-Nord" },    
        { c = "ETP_TAURAJO", z = "Les Tarides3", icon = "ville_horde", w = 11, x = 404.1, y = 322.4, 
        tip = "|cffFFFFFFLes Tarides du Sud/n |cffff0000Ruine de Taurajo" },
        { c = "ETP_FORTTRIOMPHE", z = "Les Tarides3", icon = "ville_alliance", w = 11, x = 400, y = 342.4, 
        tip = "|cffFFFFFFLes Tarides du Sud\n|cff0070ddFort Triomphe" }, 
          

         
    -- Mulgore
    { c = "ETP_PITONSTONNERRE", z = "Mulgore", icon = "capitale_horde", w = 11, x = 361.3, y = 298.7,
      tip = "|cffFFFFFFMulgore\n|cffff0000Les Pitons du Tonnerre\n|cff999999(Taurens)" },
    { c = "ETP_SABOTDESANG", z = "Mulgore", icon = "ville_horde", w = 11, x = 371.2, y = 320.7,
      tip = "|cffFFFFFFMulgore\n|cffff0000Sabot-de-sang" },
    { c = "ETP_CAMPNARACHE", z = "Mulgore", icon = "ville_horde", w = 11, x = 368.6, y = 335.4,
      tip = "|cffFFFFFFMulgore\n|cffff0000Camp Narache" },
    -- Marécage d'Âprefange
    { c = "ETP_THERAMORE", z = "Marécage d'Âprefange", icon = "ville_alliance", w = 11, x = 460.8, y = 354.8,
      tip = "|cffFFFFFFMarécage d'Âprefange\n|cff0070ddÎle de Théramore" },
    { c = "ETP_MURFOUGERE", z = "Marécage d'Âprefange", icon = "ville_horde", w = 11, x = 424.5, y = 338.9,
      tip = "|cffFFFFFFMarécage d'Âprefange\n|cffff0000Mur-de-Fougères" },
    { c = "ETP_BOURBABROC", z = "Marécage d'Âprefange", icon = "ville_neutre", w = 11, x = 428.5, y = 368.9,
      tip = "|cffFFFFFFMarécage d'Âprefange\n|rBourbe-à-brac" },
    { c = "ETP_ONYXIA", z = "Marécage d'Âprefange", icon = "instance", w = 11, x = 442.6, y = 374.2,
      tip = "|cffFFFFFFMarécage d'Âprefange\n|cff9F3FFFRepaire d'Onyxia" },
    -- Mille pointes
    { c = "ETP_GRANDELEVATION", z = "Mille pointes", icon = "ville_horde", w = 11, x = 400.8, y = 377.8,
      tip = "|cffFFFFFFMille pointes\n|cffffffffSommet Occidental " },
    { c = "ETP_LIBREVENT", z = "Mille pointes", icon = "ville_neutre", w = 11, x = 424.7, y = 383.1,
      tip = "|cffFFFFFFMille pointes\n|cffffffffCime de Noir-Nuage " },
    { c = "ETP_PISTEDESMIRAGES", z = "Mille pointes", icon = "ville_neutre", w = 11, x = 445.3, y = 404.3,
      tip = "|cffFFFFFFMille pointes\n|cff0070ddPéniche de course de Féplouf et Pozzik" },
    { c = "ETP_MP_MERSSUD", z = "Mille pointes", icon = "ville_neutre", w = 11, x = 460.4, y = 404.4,
      tip = "|cffFFFFFFMille pointes\n|rRedoute des mers du Sud" },
    -- Féralas
    { c = "ETP_THALANAAR", z = "Féralas", icon = "ville_alliance", w = 11, x = 379.2, y = 365.5,
      tip = "|cffFFFFFFFéralas\n|000000fffNouvelles-Thalanaar " },
    { c = "ETP_CAMPMOJACHE", z = "Féralas", icon = "ville_horde", w = 11, x = 359.4, y = 365.1,
      tip = "|cffFFFFFFFéralas\n|cffff0000Camp Mojache" },
    { c = "ETP_HACHETRIPE", z = "Féralas", icon = "instance", w = 11, x = 335.0, y = 374.4,
      tip = "|cffFFFFFFFéralas\n|cff9F3FFFHache-tripes" },
    { c = "ETP_PENNELUNE", z = "Féralas", icon = "ville_neutre", w = 11, x = 293.3, y = 366.6,
      tip = "|cffFFFFFFFéralas\n|cffffffffRuines de Pennelune" },

    { c = "ETP_BASTIONDEPENNELUNE", z = "Féralas2", icon = "ville_alliance", w = 11, x = 310.3, y = 366.6,
      tip = "|cffFFFFFFFéralas\n|cff0070ddBastion de Pennelune" },
       { c = "ETP_COLOSSESJUMEAUX", z = "Féralas2", icon = "ville_neutre", w = 11, x = 323.3, y = 345.6,
      tip = "|cffFFFFFFFéralas\n|cff0070ddLes colosses jumeaux" },   
      
       
    -- Tanaris
    { c = "ETP_GADGETZAN", z = "Tanaris", icon = "ville_neutre", w = 14, x = 443.3, y = 424.9,
      tip = "|cffFFFFFFTanaris\n|rGadgetzan" },
    { c = "ETP_ZULFARRAK", z = "Tanaris", icon = "instance", w = 11, x = 424.5, y = 417.2,
      tip = "|cffFFFFFFTanaris\n|cff9F3FFFZul'Farrak" },
    { c = "ETP_GROTTETEMPS", z = "Tanaris", icon = "instance", w = 11, x = 461.7, y = 446.6,
      tip = "|cffFFFFFFTanaris\n|cff9F3FFFGrottes du temps" },
    { c = "ETP_PGENTEPRESSION", z = "Tanaris", icon = "ville_neutre", w = 11, x = 466.0, y = 419.9,
      tip = "|cffFFFFFFTanaris\n|rPort Gentepression" },
          -- 
       { c = "ETP_MONTELAUBE", z = "Tanaris2", icon = "ville_horde", w = 11, x = 418.0, y = 470.0,
      tip = "|cffFFFFFFTanaris\n|rExpédition Montelaube" },   
       { c = "ETP_RUINESDULDUM", z = "Tanaris2", icon = "ville_neutre", w = 11, x = 433.0, y = 472.0,
      tip = "|cffFFFFFFTanaris\n|rRuines d'Uldum" },   
       { c = "ETP_BASESCOGNEDUNES", z = "Tanaris2", icon = "ville_neutre", w = 11, x = 429, y = 445,
      tip = "|cffFFFFFFTanaris\n|rBase des Cognedunes" }, 
       { c = "ETP_ETINCACIER", z = "Tanaris2", icon = "ville_alliance", w = 11, x = 436, y = 485,
      tip = "|cffFFFFFFTanaris\n|rPoste d'Etinçacier" }, 
          -- 
       { c = "ETP_SUDELUNE", z = "Tanaris3", icon = "ville_neutre", w = 11, x = 445, y = 472,
      tip = "|cffFFFFFFTanaris\n|rRuines de Sudelune" }, 
        { c = "ETP_CONTREBANDIERS", z = "Tanaris3", icon = "ville_neutre", w = 11, x = 447, y = 457,
      tip = "|cffFFFFFFTanaris\n|rAvant-poste des Contrebandiers" }, 
         { c = "ETP_GREEMENTS", z = "Tanaris3", icon = "ville_neutre", w = 11,  x = 480, y = 442,
      tip = "|cffFFFFFFTanaris\n|rCrique des Gréements " }, 
 
    -- Cratère d'Un'Goro 
    { c = "ETP_REFUGEMARSHAL", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 386.3, y = 403.5,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rRefuge des Marshal" },
    { c = "ETP_CRETEFOURNAISE", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 392.5, y = 425.4,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rCrête de la Fournaise" },
    { c = "ETP_SOURCEGOLAKKA", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 376.9, y = 425.7,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rSources de Golakka" },
    { c = "ETP_TORWA", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 408.1, y = 439.1,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rTorwa le Guide" },
    --
          { c = "ETP_PILONEOUEST", z = "Cratère d'Un'Goro2", icon = "ville_neutre", w = 11, x = 410, y = 420,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rLa Fondrière - Pylone EST " },
             { c = "ETP_CRISTALNORD", z = "Cratère d'Un'Goro2", icon = "ville_neutre", w = 11, x = 400, y = 403,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rFosses de goudron de Lakkari - Pylone NORD" },   
                   { c = "ETP_PILONEOUEST", z = "Cratère d'Un'Goro2", icon = "ville_neutre", w = 11, x = 368, y = 435,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rSources de Golakka - Pilone OUEST" }, 
                        { c = "ETP_CONFINSHURLANTS", z = "Cratère d'Un'Goro2", icon = "ville_neutre", w = 11,  x = 375.6, y = 410.0,
      tip = "|cffFFFFFFCratère d'Un'Goro\n|rLes confins Hurlants" }, 
   
      
    -- Silithus
         { c = "ETP_PORTECYCLESINFINIS", z = "Silithus", icon = "ville_neutre", w = 11, x = 400, y = 460,
      tip = "|cffFFFFFFSilithus\n|cffFFFFFFLa porte des Cycles infinis" },
    { c = "ETP_AQ20", z = "Silithus", icon = "instance", w = 11, x = 333.3, y = 451.6,
      tip = "|cffFFFFFFSilithus\n|cff9F3FFFPortes d'Anh'Qiraj" },
    { c = "ETP_AQ40", z = "Silithus", icon = "instance", w = 11, x = 319.0, y = 447.2,
      tip = "|cffFFFFFFSilithus\n|cff9F3FFFTemple d'Anh'Qiraj" },
    { c = "ETP_REPOSVAILLANTS", z = "Silithus", icon = "ville_neutre", w = 11, x = 364.6, y = 408.0,
      tip = "|cffFFFFFFSilithus\n|rLe Repos des vaillants" },
    --
    { c = "ETP_FORTCENARIEN", z = "Silithus2", icon = "ville_neutre", w = 11, x = 350.6, y = 415.0,
      tip = "|cffFFFFFFSilithus\n|rFort cénarien" },
    { c = "ETP_HALTEDEFORTERAMURE", z = "Silithus2", icon = "ville_neutre", w = 11, x = 365, y = 396,
      tip = "|cffFFFFFFSilithus\n|rHalte de Forteramure" },
    { c = "ETP_CREPUSCULERAVAGE", z = "Silithus2", icon = "ville_neutre", w = 11, x = 320, y = 397,
      tip = "|cffFFFFFFSilithus\n|rCamp du Crépuscule ravagé" },
    { c = "ETP_RUCHEZORA", z = "Silithus2", icon = "ville_alliance", w = 11, x = 327, y = 425,
      tip = "|cffFFFFFFSilithus\n|rRuche'Zora" },
    --
    { c = "ETP_RUCHREGAL", z = "Silithus3", icon = "ville_horde", w = 11, x = 345, y = 430,
      tip = "|cffFFFFFFSilithus\n|rRuche'Regal" },
    { c = "ETP_AVANTPOSTECREPUSCULE", z = "Silithus3", icon = "ville_neutre", w = 11, x = 312, y = 435,
      tip = "|cffFFFFFFSilithus\n|rAvant-poste du Crépuscule" },
           
            
    -- Désolace
    { c = "ETP_COMBENIJEL", z = "Désolace", icon = "ville_alliance", w = 11, x = 335.2, y = 274,
      tip = "|cffFFFFFFDésolace\n|cff0070ddCombe de Nijel" },
    { c = "ETP_TROUDEBOLGAN", z = "Désolace", icon = "ville_neutre", w = 11, x = 305.0, y = 318,
      tip = "|cffFFFFFFDésolace\n|cffffffffTrou de Bolgan" },
    { c = "ETP_PROIEDELOMBRE", z = "Désolace", icon = "ville_horde", w = 11, x = 297.0, y = 307,
      tip = "|cffFFFFFFDésolace\n|cffff0000Proie-de-l'Ombre" },
    { c = "ETP_POSTEDERODEURFANTOME", z = "Désolace", icon = "ville_horde", w = 11, x = 322, y = 288.4,
      tip = "|cffFFFFFFDésolace\n|cffff0000Poste de Rodeur-fantome" },
    -- 
    { c = "ETP_MARAUDON", z = "Désolace2", icon = "instance", w = 11, x = 305.8, y = 299.4,
      tip = "|cffFFFFFFDésolace\n|cff9F3FFFMaraudon" },
    { c = "ETP_VILLMAGRAM", z = "Désolace2", icon = "ville_neutre", w = 11, x = 341.5, y = 300,
      tip = "|cffFFFFFFDésolace\n|rShok'Thokar" },
      
    -- Les Serres-Rocheuses
    { c = "ETP_SERRESROCHEUSES", z = "Les Serres-Rocheuses", icon = "ville_alliance", w = 11, x = 315, y = 210.3,
      tip = "|cffFFFFFFSerres-Rocheuses\n|cff0070ddSurplomb de Thai'darah" },
    { c = "ETP_ROCHESOLEIL", z = "Les Serres-Rocheuses", icon = "ville_horde", w = 11, x = 343.3, y = 252.1,
      tip = "|cffFFFFFFSerres-Rocheuses\n|cffff0000Retraite de Roche-Soleil" },
    { c = "ETP_LACCOMBE", z = "Les Serres-Rocheuses", icon = "ville_neutre", w = 11, x = 361.0, y = 238.1,
      tip = "|cffFFFFFFSerres-Rocheuses\n|rLac de la Combe" },
    { c = "ETP_SERRES_CALCINE", z = "Les Serres-Rocheuses", icon = "ville_neutre", w = 11, x = 323.3, y = 257.6,
      tip = "|cffFFFFFFSerres-Rocheuses\n|rSurplomb du val Calciné" },
    -- 
    { c = "ETP_POSTERODEFALAISE", z = "Les Serres-Rocheuses2", icon = "ville_horde", w = 11, x = 330, y = 220,
    tip = "|cffFFFFFFSerres-Rocheuses\n|cffff0000Poste de Rôde-Falaise" },
    { c = "ETP_LACMIRKFALION", z = "Les Serres-Rocheuses2", icon = "ville_horde", w = 11, x = 340.0, y = 238.1,
    tip = "|cffFFFFFFSerres-Rocheuses\n|rLac Mirkfalion" },
    { c = "ETP_FORTERESSEKROMGAR", z = "Les Serres-Rocheuses2", icon = "ville_horde", w = 11, x = 363.3, y = 259,
      tip = "|cffFFFFFFSerres-Rocheuses\n|cffff0000Forteresse Krom'Gar" },
    { c = "ETP_MALAKAJIB", z = "Les Serres-Rocheuses2", icon = "ville_horde", w = 11, x = 365, y = 271,
      tip = "|cffFFFFFFSerres-Rocheuses\n|cffff0000Village de Malaka'jib" },
      
    -- Uldum
    { c = "ETP_ULDUM_QUATREVENTS", z = "Uldum", icon = "instance", w = 11, x = 362.0, y = 513.7,
      tip = "|cffFFFFFFUldum\n|cff9F3FFFTrône des quatre vents" },
    { c = "ETP_ULDUM_TOLVIR", z = "Uldum", icon = "instance", w = 11, x = 390.8, y = 499.5,
      tip = "|cffFFFFFFUldum\n|cff9F3FFFCité perdue des Tol’vir" },
    { c = "ETP_ULDUM_ORIGINES", z = "Uldum", icon = "instance", w = 11, x = 406.1, y = 489,
      tip = "|cffFFFFFFUldum\n|cff9F3FFFSalles des Origines" },
    { c = "ETP_ULDUM_VORTEX", z = "Uldum", icon = "instance", w = 11, x = 408.7, y = 510,
      tip = "|cffFFFFFFUldum\n|cff9F3FFFCime du Vortex" },
    --
        { c = "ETP_ULDUM_NAHOM", z = "Uldum2", icon = "ville_neutre", w = 11, x = 390, y = 470,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFNahom" },
               { c = "ETP_ULDUM_NEFERSET", z = "Uldum2", icon = "ville_neutre", w = 11, x = 377.0, y = 508.7,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFNeferset" },
                { c = "ETP_ULDUM_OBELISQUEDUSOLEIL", z = "Uldum2", icon = "ville_neutre", w = 11, x = 377.0, y = 488.5,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFObélisque du Soleil" },      
                { c = "ETP_ULDUM_RUINESDAMMON", z = "Uldum2", icon = "ville_neutre", w = 11, x = 352.0, y = 490,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFRuines d'Ammon" },      
    --  
                { c = "ETP_ULDUM_TEMPLEDULDUM", z = "Uldum3", icon = "ville_neutre", w = 11, x = 350.0, y = 465,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFTemple d'Uldum " },     
                { c = "ETP_ULDUM_RAMKAHEN", z = "Uldum3", icon = "ville_neutre", w = 14, x = 372, y = 465,
      tip = "|cffFFFFFFUldum\n|cffFFFFFFRamkahen " },    
        
           
    -- Lieu insolite

    { c = "ETP_TERYAISLAND", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 455, y = 483,
      tip = "|cffFFFFFFLieu insolite\n|rPlage du Bout-du-Monde" },
    { c = "ETP_TROLLSFESTIFS", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 394.6, y = 114.2,
      tip = "|cffFFFFFFLieu insolite\n|rVillage Troll" },
    { c = "ETP_TOITDUMONDE", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 444.2, y = 163.3,
      tip = "|cffFFFFFFLieu insolite\n|rToit du monde" },
}

-- Destinations retirees (max 4 par zone). Pour en remettre une : la copier dans 'places' ci-dessus
-- en retirant une autre de la meme zone (le garde-fou MAX_PER_ZONE ignore l'excedent).
--[[
    { c = "ETP_AUBERDINEP", z = "Sombrivage", icon = "ville_alliance", w = 11, x = 346.1, y = 134.0, tip = "|cffFFFFFFSombrivage / |cff0070ddLa lisière des brumes" },
    { c = "ETP_AMARVALAAR", z = "Île de Brume-azur", icon = "ville_alliance", w = 11, x = 233.5, y = 145.5, tip = "|cffFFFFFFÎle de Brume-azur / |cff0070ddAmarrage de Valaar" },
    { c = "ETP_ACCOSTAGEODESYUS", z = "Île de Brume-azur", icon = "ville_alliance", w = 11, x = 254.5, y = 159.5, tip = "|cffFFFFFFÎle de Brume-azur / |cff0070ddPoint d'accostage d'Odesyus" },
    { c = "ETP_ZORAMGAR", z = "Orneval", icon = "ville_horde", w = 11, x = 341.8, y = 200.6, tip = "|cffFFFFFFOrneval / |cffff0000Avant-poste de Zoram'Gar" },
    { c = "ETP_POSTVENENEUSE", z = "Orneval", icon = "ville_horde", w = 11, x = 370.5, y = 163.3, tip = "|cffFFFFFFOrneval / |cffff0000La Vénéneuse" },
    { c = "ETP_HYJALFUN", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 442.4, y = 155.8, tip = "|cffFFFFFFLieu insolite / |rMont Hijal : Panneau en construction" },
    { c = "ETP_POINTDECHANGE", z = "Azshara", icon = "ville_neutre", w = 11, x = 471.4, y = 164.0, tip = "|cffFFFFFFAzshara / |rPoint d'échange" },
    { c = "ETP_TETEDOURS", z = "Azshara", icon = "ville_neutre", w = 11, x = 464.0, y = 188.2, tip = "|cffFFFFFFAzshara / |rTête d'ours" },
    { c = "ETP_CRATEREAZSHARA", z = "Azshara", icon = "ville_neutre", w = 11, x = 464.8, y = 209.5, tip = "|cffFFFFFFAzshara / |rCratère d'Azshara" },
    { c = "ETP_HELIPORTAZS", z = "Azshara", icon = "ville_neutre", w = 11, x = 516.7, y = 224.3, tip = "|cffFFFFFFAzshara / |rHéliport" },
    { c = "ETP_FALFARREN", z = "Orneval", icon = "ville_neutre", w = 11, x = 404.9, y = 230.2, tip = "|cffFFFFFFOrneval / |rLa Falfarren" },
    { c = "ETP_BOSQUETAILEARGENT", z = "Orneval", icon = "ville_alliance", w = 11, x = 402.6, y = 241.1, tip = "|cffFFFFFFOrneval / |cff0070ddBosquet d'Aile-argent" },
    { c = "ETP_FURIEDUSUD", z = "Durotar", icon = "ville_neutre", w = 11, x = 443.0, y = 265.6, tip = "|cffFFFFFFDurotar / |rLa Furie-du-Sud" },
    { c = "ETP_BRUMEFUNESTE", z = "Les Tarides", icon = "ville_neutre", w = 11, x = 411.9, y = 265.0, tip = "|cffFFFFFFLes Tarides / |rPic de Brume-funeste" },
    { c = "ETP_MORSHAN", z = "Les Tarides", icon = "ville_horde", w = 11, x = 408.7, y = 250.2, tip = "|cffFFFFFFLes Tarides / |cffff0000Campement de Mor'shan" },
    { c = "ETP_NATPAGGLE1", z = "Marécage d'Âprefange", icon = "ville_neutre", w = 11, x = 449.0, y = 360.7, tip = "|cffFFFFFFMarécage d'Âprefange / |rPoint d'accostage de Nat" },
    { c = "ETP_DESERTTHERAM", z = "Marécage d'Âprefange", icon = "ville_neutre", w = 11, x = 468.6, y = 356.6, tip = "|cffFFFFFFMarécage d'Âprefange / |rDéserteurs de Theramore" },
    { c = "ETP_ILEALCAZ", z = "Marécage d'Âprefange", icon = "ville_neutre", w = 11, x = 462.3, y = 329.8, tip = "|cffFFFFFFMarécage d'Âprefange / |rÎle d'Alcaz" },
    { c = "ETP_FLAMEROLES", z = "Marécage d'Âprefange", icon = "ville_alliance", w = 11, x = 445.4, y = 335.4, tip = "|cffFFFFFFMarécage d'Âprefange / |cff0070ddManoir des Flammeroles" },
    { c = "ETP_AUBREPOSOMBRE", z = "Marécage d'Âprefange", icon = "ville_neutre", w = 11, x = 417.0, y = 351.0, tip = "|cffFFFFFFMarécage d'Âprefange / |rAuberge du Repos ombragé" },
    { c = "ETP_TABETHA", z = "Marécage d'Âprefange", icon = "ville_alliance", w = 11, x = 435.0, y = 358.5, tip = "|cffFFFFFFMarécage d'Âprefange / |cff0070ddFerme de Tabétha" },
    { c = "ETP_BAELMODAN", z = "Les Tarides", icon = "ville_alliance", w = 11, x = 407.1, y = 360.2, tip = "|cffFFFFFFLes Tarides / |cff0070ddMine de Bael Modan" },
    { c = "ETP_BLANCRELAIS", z = "Mille pointes", icon = "ville_horde", w = 11, x = 392.1, y = 376.6, tip = "|cffFFFFFFMille pointes / |cffff0000Poste de Blanc-relais" },
    { c = "ETP_AUTELCHAMAN", z = "Mille pointes", icon = "ville_neutre", w = 11, x = 430.0, y = 388.7, tip = "|cffFFFFFFMille pointes / |rAutel de Chaman" },
    { c = "ETP_CAMPROCHEFER", z = "Mille pointes", icon = "ville_horde", w = 11, x = 435.9, y = 396.6, tip = "|cffFFFFFFMille pointes / |cffff0000Camp Rochefer" },
    { c = "ETP_GOUFFREBEANT", z = "Tanaris", icon = "ville_neutre", w = 11, x = 441.5, y = 465.1, tip = "|cffFFFFFFTanaris / |rLe Gouffre béant" },
    { c = "ETP_ULDUM", z = "Tanaris", icon = "ville_neutre", w = 11, x = 424.1, y = 476.4, tip = "|cffFFFFFFTanaris / |rPortes d'Uldum" },
    { c = "ETP_CHARDONNIERS", z = "Tanaris", icon = "ville_neutre", w = 11, x = 411.1, y = 461.1, tip = "|cffFFFFFFTanaris / |rVallée des Chardonniers" },
    { c = "ETP_PILLIERBRISE", z = "Tanaris", icon = "ville_neutre", w = 11, x = 445.1, y = 442.2, tip = "|cffFFFFFFTanaris / |rPillier Brisé" },
    { c = "ETP_CRISTALNORD", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 395.7, y = 405.8, tip = "|cffFFFFFFCratère d'Un'Goro / |rPylône de cristal nord" },
    { c = "ETP_PILONEOUEST", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 370.3, y = 429.8, tip = "|cffFFFFFFCratère d'Un'Goro / |rPylône de cristal ouest" },
    { c = "ETP_PILONEEST", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 413.0, y = 425.5, tip = "|cffFFFFFFCratère d'Un'Goro / |rPylône de cristal est" },
    { c = "ETP_BALAFRESINUEUSE", z = "Cratère d'Un'Goro", icon = "ville_neutre", w = 11, x = 390.9, y = 439.9, tip = "|cffFFFFFFCratère d'Un'Goro / |rLa Balafre sinueuse" },
    { c = "ETP_FORTEARMURE", z = "Silithus", icon = "ville_neutre", w = 11, x = 361.6, y = 410.9, tip = "|cffFFFFFFSilithus / |rHalte de Forteramure" },
    { c = "ETP_CAMPCREPU", z = "Silithus", icon = "ville_neutre", w = 11, x = 325.5, y = 403.3, tip = "|cffFFFFFFSilithus / |rCamp du Crépuscule ravagé" },
    { c = "ETP_MURSCARAB", z = "Silithus", icon = "ville_neutre", w = 11, x = 330.5, y = 443.9, tip = "|cffFFFFFFSilithus / |rLe Mur du scarabée" },
    { c = "ETP_PLANQUEORTELL", z = "Silithus", icon = "ville_neutre", w = 11, x = 358.9, y = 433.5, tip = "|cffFFFFFFSilithus / |rLa planque d'Ortell" },
    { c = "ETP_CAMPPVPHORDE", z = "Silithus", icon = "ville_horde", w = 11, x = 347.1, y = 432.6, tip = "|cffFFFFFFSilithus / |cffff0000Camp JcJ de la Horde" },
    { c = "ETP_CAMPPVPALLIANCE", z = "Silithus", icon = "ville_alliance", w = 11, x = 333.1, y = 425.2, tip = "|cffFFFFFFSilithus / |cff0070ddCamp JcJ de l'Alliance" },
    { c = "ETP_ILEEFFROI", z = "Féralas", icon = "ville_neutre", w = 11, x = 283.6, y = 385.7, tip = "|cffFFFFFFFéralas / |rÎle de l'effroi" },
    { c = "ETP_COTEOUBLIE", z = "Féralas", icon = "ville_neutre", w = 11, x = 311.6, y = 364.8, tip = "|cffFFFFFFFéralas / |rLa Côte Oubliee" },
    { c = "ETP_COLOSSEJUMO", z = "Féralas", icon = "ville_neutre", w = 11, x = 320.5, y = 342.3, tip = "|cffFFFFFFFéralas / |rLes Colosses jumeaux" },
    { c = "ETP_PAVILLONLARISS", z = "Féralas", icon = "ville_neutre", w = 11, x = 361.0, y = 359.4, tip = "|cffFFFFFFFéralas / |rPavillon de Lariss" },
    { c = "ETP_VILLGELKIS", z = "Désolace", icon = "ville_neutre", w = 11, x = 311.8, y = 319.9, tip = "|cffFFFFFFDésolace / |rVillage des Gelkis" },
    { c = "ETP_MANNOROC", z = "Désolace", icon = "ville_neutre", w = 11, x = 322.3, y = 309.2, tip = "|cffFFFFFFDésolace / |rConvent de Mannoroc" },
    { c = "ETP_FOUILLEVIS", z = "Désolace", icon = "ville_neutre", w = 11, x = 331.1, y = 302.4, tip = "|cffFFFFFFDésolace / |rCamp de Fouillevis" },
    { c = "ETP_VILLKOLKAR", z = "Désolace", icon = "ville_neutre", w = 11, x = 342.0, y = 291.9, tip = "|cffFFFFFFDésolace / |rVillage des Kolkar" },
    { c = "ETP_SARGERON", z = "Désolace", icon = "ville_neutre", w = 11, x = 344.0, y = 275.2, tip = "|cffFFFFFFDésolace / |rSargeron" },
    { c = "ETP_ETHELRETHOR", z = "Désolace", icon = "ville_neutre", w = 11, x = 309.9, y = 281.2, tip = "|cffFFFFFFDésolace / |rEthel Rethor" },
    { c = "ETP_ILERANAZJAR", z = "Désolace", icon = "ville_neutre", w = 11, x = 298.7, y = 266.5, tip = "|cffFFFFFFDésolace / |rÎle de Ranazjar" },
    { c = "ETP_SCIRIEKAPITALRISK", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 325.5, y = 234.5, tip = "|cffFFFFFFLieu insolite / |rScierie de la Kapitalrisk" },
    { c = "ETP_TS_FORTTRIOMPHE", z = "Les Tarides", icon = "ville_neutre", w = 11, x = 410.5, y = 343.2, tip = "|cffFFFFFFTarides du Sud / |rFort-Triomphe" },
    { c = "ETP_MP_MARTEAUX", z = "Mille pointes", icon = "ville_neutre", w = 11, x = 396.0, y = 390.0, tip = "|cffFFFFFFMille pointes / |rBase des Marteaux du crépuscule" },
    { c = "ETP_AZS_ARCANES", z = "Azshara", icon = "ville_neutre", w = 11, x = 500.2, y = 167.4, tip = "|cffFFFFFFAzshara / |rCime des Arcanes" },
    { c = "ETP_DUROTAR_ECHO", z = "Durotar", icon = "ville_horde", w = 11, x = 478.3, y = 294.5, tip = "|cffFFFFFFDurotar / |cffff0000Îles de l’Écho" },
    { c = "ETP_HIVER_CRETE", z = "Berceau-de-l'Hiver", icon = "ville_neutre", w = 11, x = 462.3, y = 162.4, tip = "|cffFFFFFFBerceau-de-l’Hiver / |rCrête supérieure de la gorge" },
    { c = "ETP_FERALAS_ATAYA", z = "Féralas", icon = "ville_horde", w = 11, x = 309.1, y = 339.0, tip = "|cffFFFFFFFéralas / |cffff0000Camp Ataya (Horde)" },
    { c = "ETP_TANARIS_POINTESUD", z = "Tanaris", icon = "ville_neutre", w = 11, x = 440.4, y = 476.6, tip = "|cffFFFFFFTanaris / |rPointe sud" },
]]

local legend = {
    { icon = "ville_neutre", x = 10.0, y = 132.0, tip = "Villes neutres ou 'Lieux-dits' \n|cffFFFFFFCe sont les lieux dans lesquels vous\nne risquez pas de vous faire attaquer\nen arrivant. La téléportation est sans\naucun risque." },
    { icon = "ville_alliance", x = 10.0, y = 147.0, tip = "|cff0070ddVille de l'Alliance\n|cffFFFFFFCe sont les lieux qui appartiennent a\nl'Alliance. A ce titre, il y a un risque à\ns'y rendre lorsque l'on appartient\na la faction opposée." },
    { icon = "ville_horde", x = 10.0, y = 162.0, tip = "|cffff0000Ville de la Horde\n|cffFFFFFFCe sont les lieux qui appartiennent a\nla Horde. A ce titre,il y a un risque à\ns'y rendre lorsque l'on appartient\na la faction opposée." },
    { icon = "capitale_ally", x = 10.0, y = 177.0, tip = "|cff0070ddCapitale de l'Alliance\n|cffFFFFFFCe sont les capitales de l'Alliance.\nIl est dangereux de s'y rendre pour\nles membres de la faction opposée." },
    { icon = "capitale_horde", x = 10.0, y = 192.0, tip = "|cffff0000Capitale de la Horde\n|cffFFFFFFCe sont les capitales de la Horde.\nIl est dangereux de s'y rendre pour\nles membres de la faction opposée." },
    { icon = "instance", x = 10.0, y = 207.0, tip = "|cff9F3FFFInstances\n|cffFFFFFFCe sont les lieux qui rassemblent les\nDonjons en mode normal et héroïque\nainsi que les raids 10/20/25/40." },
}

local utils = {
    { cmd = ".wchange 1 0", icon = "Interface\\Icons\\Spell_nature_farsight", x = 634.0, y = 491.0, tip = "|cff0070ddSoleil\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée ensoleillée." },
    { cmd = ".wchange 1 1", icon = "Interface\\Icons\\Spell_nature_tranquility", x = 664.0, y = 491.0, tip = "|cff0070ddPluie\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée pluvieuse." },
    { cmd = ".wchange 2 1", icon = "Interface\\Icons\\Ability_mage_invisibility", x = 694.0, y = 491.0, tip = "|cff0070ddNeige\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée enneigée." },
    { cmd = ".wchange 3 1", icon = "Interface\\Icons\\Spell_holiday_tow_spicecloud", x = 724.0, y = 491.0, tip = "|cff0070ddPoussière\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée poussiéreuse." },
    { cmd = ".wchange 4 1", icon = "Interface\\Icons\\Ability_vanish", x = 754.0, y = 491.0, tip = "|cff0070ddBrume\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo pour une journée brumeuse." },
    { cmd = ".explorecheat 1", icon = "Interface\\Icons\\Inv_letter_13", x = 5.0, y = 490.0, tip = "|cff0070ddCarte ON\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Révéler au joueur ciblé toutes les zones de la carte du monde qu'il n'a pas encore exploré à ce jour." },
    { cmd = ".explorecheat 0", icon = "Interface\\Icons\\Inv_letter_02", x = 35.0, y = 490.0, tip = "|cff0070ddCarte OFF\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Rétablir toutes les zones inexplorées de la carte du monde du joueur ciblé précédemment." },
    { cmd = ".taxicheat on", icon = "Interface\\Icons\\Inv_scroll_06", x = 70.0, y = 490.0, tip = "|cff0070ddTaxi ON\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Activer tous les trajets aériens pour le joueur ciblé jusqu'à sa déconnexion." },
    { cmd = ".taxicheat off", icon = "Interface\\Icons\\Inv_scroll_04", x = 100.0, y = 490.0, tip = "|cff0070ddTaxi OFF\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Rétablir tous les trajets aériens du joueur ciblé précédemment." },
}
local TITLE_X = 370

----------------------------------------------------------------------------------------
-- Carte : la carte WoW d'origine fait 1002 x 668 px (grille 4 x 3 de tuiles de 256 px, recadree),
-- affichee a l'echelle des cartes d'origine d'Easy-TP (tuiles de 200 px) => ~783 x 522 px depuis le coin haut-gauche du cadre.
----------------------------------------------------------------------------------------
local SRC_W, SRC_H = 1002, 668
local TILE_SRC = 256
local MAP_COLS, MAP_ROWS = 4, 3
local SCALE = 200 / TILE_SRC
local MAP_WIDTH = SRC_W * SCALE
local MAP_HEIGHT = SRC_H * SCALE
local IMG = "Interface\\AddOns\\Easy-TP\\images\\"
local HIGHLIGHT = "Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight"

local function addMapTiles(page)
    local base = "Interface\\WorldMap\\" .. MAP_FOLDER .. "\\" .. MAP_FOLDER
    for row = 0, MAP_ROWS - 1 do
        for col = 0, MAP_COLS - 1 do
            local pw = math.min(TILE_SRC, SRC_W - col * TILE_SRC)
            local ph = math.min(TILE_SRC, SRC_H - row * TILE_SRC)
            local tile = page:CreateTexture(nil, "BACKGROUND")
            tile:SetSize(pw * SCALE, ph * SCALE)
            tile:SetPoint("TOPLEFT", page, "TOPLEFT", col * TILE_SRC * SCALE, -row * TILE_SRC * SCALE)
            tile:SetTexture(base .. (row * MAP_COLS + col + 1))
            tile:SetTexCoord(0, pw / TILE_SRC, 0, ph / TILE_SRC)
        end
    end
end

local function makeButton(page, size, texture, left, top)
    local button = CreateFrame("Button", nil, page)
    button:SetSize(size*1.25, size*1.25)
    button:SetPoint("TOPLEFT", page, "TOPLEFT", left, -top)
    button:SetNormalTexture(texture)
    button:SetHighlightTexture(HIGHLIGHT, "ADD")
    button:SetFrameLevel(page:GetFrameLevel() + 5)
    return button
end

local function setTooltip(button, tip)
    button:SetScript("OnEnter", function(self) ETP_Tooltip(tip, self) end)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function makePage()
    local page = CreateFrame("Frame", PAGE_NAME, ETP_Frame)
    page:SetSize(MAP_WIDTH, MAP_HEIGHT)
    page:SetPoint("TOPLEFT", ETP_Frame, "TOPLEFT", 0, 0)
    page:Hide()
    addMapTiles(page)

    local title = page:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", page, "TOPLEFT", TITLE_X, 18)
    title:SetText(TITLE)

    -- Destinations (max MAX_PER_ZONE par zone)
    local perZone = {}
    for _, p in ipairs(places) do
      perZone[p.z] = (perZone[p.z] or 0) + 1
      if perZone[p.z] <= MAX_PER_ZONE then
        local button = makeButton(page, p.w, IMG .. p.icon, p.x - p.w / 2, p.y - p.w / 2)
        button:SetScript("OnClick", function()
            local command = _G[p.c]
            if command then ETP_GMChat(command) end
        end)
        setTooltip(button, p.tip)
      end
    end

    -- Legende
    for _, l in ipairs(legend) do
        local button = makeButton(page, 15, IMG .. l.icon, l.x, l.y)
        setTooltip(button, l.tip)
    end

    -- Boutons utilitaires (carte, taxis, meteo)
    for _, u in ipairs(utils) do
        local button = makeButton(page, 25, u.icon, u.x, u.y)
        button:SetScript("OnClick", function() ETP_GMChat(u.cmd) end)
        setTooltip(button, u.tip)
    end
    return page
end

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function()
    local tab = _G["ETP_FrameTab" .. TAB_INDEX]
    if not ETP_Frame or not tab then return end

    local page = makePage()

    -- Apres le clic d'origine (qui affiche l'ancienne frame), on la masque et on affiche la nouvelle page
    tab:HookScript("OnClick", function()
        local old = _G[OLD_FRAME]
        if old then old:Hide() end
        page:Show()
    end)

    -- Cache la page quand un autre onglet est selectionne
    hooksecurefunc("PanelTemplates_SetTab", function(frame, id)
        if frame == ETP_Frame and id ~= TAB_INDEX then
            page:Hide()
        end
    end)
end)
