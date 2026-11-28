-- Easy-TP : Royaumes de l’Est (carte 6.2.4 / build 21742)
-- Module separe : Easy-TP/modules/royaumesest_wod.lua (max 4 icones de teleportation par zone)
-- Remplace l'affichage de l'onglet Royaumes de l’Est (frame onglet_re du .xml, conservee mais masquee).
-- A charger apres royaumesest.lua, kalimdor.lua et newcontinents.lua. Les commandes viennent des constantes ETP_...
-- Carte : limites db_worldmaparea_21742 ; positions = coordonnees reelles des commandes .go quand la map correspond.
-- Pour rajouter une icone : definir la commande dans special.lua (ETP_VASHJIR...), puis ajouter une ligne
-- dans 'places' avec sa zone (z). Maximum 4 icones par zone (MAX_PER_ZONE) ; les destinations retirees sont
-- dans le bloc commente sous 'places'.

local TAB_INDEX = 1
local OLD_FRAME = "onglet_re"
local PAGE_NAME = "ETP_azerothPage"
local TITLE = "Royaumes de l’Est"
local MAP_FOLDER = "Azeroth"

local MAX_PER_ZONE = 4
local places = {
    -- Île de Quel'Danas
    { c = "ETP_QUELDANAS", z = "Île de Quel'Danas", icon = "ville_neutre", w = 11, x = 433.9, y = 17.1,
      tip = "|cffFFFFFFÎle de Quel'Danas\n|rPort des Confins du soleil" },
    { c = "ETP_TERMAGE", z = "Île de Quel'Danas", icon = "instance", w = 11, x = 448.5, y = 20.5,
      tip = "|cffFFFFFFÎle de Quel'Danas\n|cff9F3FFFTerrasse des Magistères" },
    { c = "ETP_SUNWELL", z = "Île de Quel'Danas", icon = "instance", w = 11, x = 440.2, y = 33.0,
      tip = "|cffFFFFFFÎle de Quel'Danas\n|cff9F3FFFPlateau du Puits de soleil" },
    -- Bois des Chants éternels
    { c = "ETP_LUNARGENT", z = "Bois des Chants éternels", icon = "capitale_horde", w = 11, x = 450.5, y = 77.5,
      tip = "|cffFFFFFFBois des Chants éternels\n|cffff0000Lune-d'argent \n|cff999999(Elfes de sang)" },
    { c = "ETP_HAUTSOLEIL", z = "Bois des Chants éternels", icon = "ville_horde", w = 11, x = 425.5, y = 67.5,
      tip = "|cffFFFFFFBois des Chants éternels\n|cffff0000Île de Haut-soleil" },
    { c = "ETP_BRISECLEMENTE", z = "Bois des Chants éternels", icon = "ville_horde", w = 11, x = 430.5, y = 97.5,
      tip = "|cffFFFFFFBois des Chants éternels\n|cffff0000Brise-clémente" },
    { c = "ETP_PEREGRIN", z = "Bois des Chants éternels", icon = "ville_horde", w = 11, x = 455.5, y = 92.5,
      tip = "|cffFFFFFFBois des Chants éternels\n|cffff0000Retraite des Pérégrins" },
    -- Les Terres fantômes
    { c = "ETP_TRANQUILLIEN", z = "Les Terres fantômes", icon = "ville_horde", w = 11, x = 432.5, y = 115.5,
      tip = "|cffFFFFFFLes Terres fantômes\n|cffff0000Tranquillien" },
    { c = "ETP_ZULAMAN", z = "Les Terres fantômes", icon = "instance", w = 11, x = 450.5, y = 127.5,
      tip = "|cffFFFFFFLes Terres fantômes\n|cff9F3FFFZul'Aman" },
    { c = "ETP_PASSETHAL", z = "Les Terres fantômes", icon = "ville_neutre", w = 11, x = 443.5, y = 143.5,
      tip = "|cffFFFFFFLes Terres fantômes\n|rPasse thalassienne" },
      
    -- Maleterres de l'est
    { c = "ETP_STRAT1", z = "Maleterres de l'est", icon = "instance", w = 11, x = 413.1, y = 151.6,
      tip = "|cffFFFFFFMaleterres de l'est\n|cff9F3FFFStratholme" },
    { c = "ETP_STRAT2", z = "Maleterres de l'est", icon = "instance", w = 11, x = 427.8, y = 154.2,
      tip = "|cffFFFFFFMaleterres de l'est\n|cff9F3FFFStratholme (Porte du Mur de l'est)" },
    { c = "ETP_CHAPESPOIR", z = "Maleterres de l'est", icon = "ville_neutre", w = 11, x = 451.3, y = 170.9,
      tip = "|cffFFFFFFMaleterres de l'est\n|rChapelle de l'Espoir de Lumière" },
    { c = "ETP_CROISECORIN", z = "Maleterres de l'est", icon = "ville_neutre", w = 11, x = 436.6, y = 173.8,
      tip = "|cffFFFFFFMaleterres de l'est\n|rLa Croisée de Corin" },
      
    -- Maleterres : l'enclave Écarlate
    { c = "ETP_ACHERUS", z = "Maleterres : l'enclave Écarlate", icon = "ville_neutre", w = 11, x = 465.9, y = 167.4,
      tip = "|cffFFFFFFMaleterres : l'enclave Écarlate\n|rAchérus : le fort d'Ébène\n|cff999999(Chevaliers de la mort)" },

    -- Maleterres de l'ouest
    { c = "ETP_NOROIT", z = "Maleterres de l'ouest", icon = "ville_alliance", w = 11, x = 376.7, y = 196.4,
      tip = "|cffFFFFFFMaleterres de l'ouest\n|cff0070ddCamp du Noroît" },
    { c = "ETP_SCHOLO", z = "Maleterres de l'ouest", icon = "instance", w = 11, x = 397.9, y = 194.0,
      tip = "|cffFFFFFFMaleterres de l'ouest\n|cff9F3FFFScholomance" },
    { c = "ETP_THONDRORIL", z = "Maleterres de l'est2", icon = "ville_neutre", w = 11, x = 412, y = 177.8,
      tip = "|cffFFFFFFMaleterres de l'ouest\n|rLa Thondroril" },
    { c = "ETP_MO_ZONEARGENT", z = "Maleterres de l'ouest", icon = "ville_neutre", w = 11, x = 381.4, y = 178.7,
      tip = "|cffFFFFFFMaleterres de l’Ouest\n|rLe bivouac des Soigneurs" },
    -- 
    { c = "ETP_ATREVAL", z = "Maleterres de l'ouest2", icon = "ville_alliance", w = 11, x = 381.7, y = 155,
      tip = "|cffFFFFFFMaleterres de l'ouest\n|cff0070ddAtreval" },
      

     
    -- Clairières de Tirisfal
    { c = "ETP_UNDERCITY", z = "Clairières de Tirisfal", icon = "capitale_horde", w = 11, x = 344.6, y = 182.8,
      tip = "|cffFFFFFFClairières de Tirisfal\n|cffff0000Fossoyeuse \n|cff999999(Morts-vivants)" },
    { c = "ETP_BRILL", z = "Clairières de Tirisfal", icon = "ville_horde", w = 11, x = 344.6, y = 167.8,
      tip = "|cffFFFFFFClairières de Tirisfal\n|cffff0000Brill" },
    { c = "ETP_MONASTERE", z = "Clairières de Tirisfal", icon = "instance", w = 11, x = 362.4, y = 162.2,
      tip = "|cffFFFFFFClairières de Tirisfal\n|cff9F3FFFMonastère écarlate" },
    { c = "ETP_BARRICADE", z = "Clairières de Tirisfal", icon = "ville_horde", w = 11, x = 362.0, y = 181.8,
      tip = "|cffFFFFFFClairières de Tirisfal\n|cffff0000La Barricade" },
    -- 
       { c = "ETP_LESTOMBEAUXDUGLAS", z = "Clairières de Tirisfal2", icon = "ville_horde", w = 11, x = 310, y = 175,
      tip = "|cffFFFFFFClairières de Tirisfal\n|cffff0000Les tombeaux du Glas " },   
      
    -- Forêt des Pins argentés
    { c = "ETP_SEPULCRE", z = "Forêt des Pins argentés", icon = "ville_horde", w = 11, x = 318.1, y = 202.6,
      tip = "|cffFFFFFFForêt des Pins argentés\n|cffff0000Le Sépulcre" },
    { c = "ETP_OMBRECROC", z = "Forêt des Pins argentés", icon = "instance", w = 11, x = 321.2, y = 217.3,
      tip = "|cffFFFFFFForêt des Pins argentés\n|cff9F3FFFDonjon d'Ombrecroc" },
    { c = "ETP_GRISETETE", z = "Forêt des Pins argentés", icon = "ville_neutre", w = 11, x = 316.1, y = 231.4,
      tip = "|cffFFFFFFForêt des Pins argentés\n|rLe mur de Grisetête" },
    -- Montagnes d'Altérac
    { c = "ETP_DALARAN", z = "Montagnes d'Altérac", icon = "ville_neutre", w = 11, x = 343.1, y = 211.1,
      tip = "|cffFFFFFFMontagnes d'Altérac\n|rCratère de Dalaran" },
    -- Les Hinterlands
    { c = "ETP_NIDAGLE", z = "Les Hinterlands", icon = "ville_alliance", w = 11, x = 388.0, y = 209.6,
      tip = "|cffFFFFFFLes Hinterlands\n|cff0070ddNid-de-l'Aigle" },
    { c = "ETP_VENGEBROCHE", z = "Les Hinterlands", icon = "ville_horde", w = 11, x = 436.5, y = 225.7,
      tip = "|cffFFFFFFLes Hinterlands\n|cffff0000Village des Vengebroches" },
      
    -- Contreforts de Hautebrande
    { c = "ETP_TARREN", z = "Contreforts de Hautebrande", icon = "ville_horde", w = 11, x = 366.9, y = 215.9,
      tip = "|cffFFFFFFContreforts de Hautebrande\n|cffff0000Moulin-de-Tarren" },
    { c = "ETP_AUSTRIVAGE", z = "Contreforts de Hautebrande", icon = "ville_neutre", w = 11, x = 359.4, y = 232.2,
      tip = "|cffFFFFFFContreforts de Hautebrande\n|rRuine d'Austrivage" },
    { c = "ETP_PURIFICATION", z = "Contreforts de Hautebrande", icon = "ville_neutre", w = 11, x = 342.9, y = 238.6,
      tip = "|cffFFFFFFContreforts de Hautebrande\n|rÎle de la purification" },
      
    -- Hautes-terres d'Arathi
    { c = "ETP_THORADIN", z = "Hautes-terres d'Arathi", icon = "ville_neutre", w = 11, x = 379.5, y = 231.7,
      tip = "|cffFFFFFFHautes-terres d'Arathi\n|rMur de Thoradin" },
    { c = "ETP_ORNIERE", z = "Hautes-terres d'Arathi", icon = "ville_alliance", w = 11, x = 397.7, y = 239.9,
      tip = "|cffFFFFFFHautes-terres d'Arathi\n|cff0070ddRefuge de l'Ornière" },
    { c = "ETP_TREPASORGRIM", z = "Hautes-terres d'Arathi", icon = "ville_horde", w = 11, x = 416.3, y = 233.5,
      tip = "|cffFFFFFFHautes-terres d'Arathi\n|cffff0000Trépas d'Orgrim" },
    { c = "ETP_FALDIR", z = "Hautes-terres d'Arathi", icon = "ville_neutre", w = 11, x = 386.6, y = 256.6,
      tip = "|cffFFFFFFHautes-terres d'Arathi\n|rLa Crique de Faldir" },
      
    -- Les Paluns
    { c = "ETP_MENETHIL", z = "Les Paluns", icon = "ville_alliance", w = 11, x = 365.9, y = 284.1,
      tip = "|cffFFFFFFLes Paluns\n|cff0070ddPort de Menethil" },
    { c = "ETP_DUNMODR", z = "Les Paluns", icon = "ville_alliance", w = 11, x = 396.9, y = 266.5,
      tip = "|cffFFFFFFLes Paluns\n|cff0070ddDun Modr" },
    { c = "ETP_GRIMBATOL", z = "Les Paluns", icon = "ville_neutre", w = 11, x = 416.6, y = 291.3,
      tip = "|cffFFFFFFLes Paluns\n|rGrim Batol" },
    { c = "ETP_EXCAVATIONSTARREL", z = "Les Paluns", icon = "ville_alliance", w = 11, x = 384.9, y = 278.8,
      tip = "|cffFFFFFFLes Paluns\n|cff0070ddExcavations de Whelgar" },
    -- 
    { c = "ETP_BOSQUETDUGARDIENVERT", z = "Les Paluns2", icon = "ville_alliance", w = 11, x = 400, y = 286.5,
      tip = "|cffFFFFFFLes Paluns\n|cff0070ddBosquet du Gardien vert " },
      
    -- Loch Modan
    { c = "ETP_THELSAMAR", z = "Loch Modan", icon = "ville_alliance", w = 11, x = 406.1, y = 319.0,
      tip = "|cffFFFFFFLoch Modan\n|cff0070ddThelsamar" },
    { c = "ETP_BARRFORMEPIERRE", z = "Loch Modan", icon = "ville_alliance", w = 11, x = 409.2, y = 304.3,
      tip = "|cffFFFFFFLoch Modan\n|cff0070ddBarrage de Formepierre" },
    { c = "ETP_TUNELFORMEPIERRE", z = "Loch Modan", icon = "ville_alliance", w = 11, x = 395.6, y = 329.7,
      tip = "|cffFFFFFFLoch Modan\n|cff0070ddPassage de Formepierre" },
    -- Dun Morogh
    { c = "ETP_IRONFORGE", z = "Dun Morogh", icon = "capitale_ally", w = 11, x = 365.1, y = 311.4,
      tip = "|cffFFFFFFDun Morogh\n|cff0070ddForgefer |cff999999\n(Nains)" },
    { c = "ETP_GNOMEREGAN", z = "Dun Morogh", icon = "instance", w = 11, x = 339.2, y = 314.6,
      tip = "|cffFFFFFFDun Morogh\n|cff9F3FFFGnomeregan" },
    { c = "ETP_KHARANOS", z = "Dun Morogh", icon = "ville_alliance", w = 11, x = 357.4, y = 324.3,
      tip = "|cffFFFFFFDun Morogh\n|cff0070ddKharanos" },
    { c = "ETP_FRIGERE", z = "Dun Morogh", icon = "ville_alliance", w = 11, x = 342.7, y = 334.5,
      tip = "|cffFFFFFFDun Morogh\n|cff0070ddVallée des Frigères" },
    -- Terres ingrates
    { c = "ETP_KARGATH", z = "Terres ingrates", icon = "ville_horde", w = 11, x = 394, y = 343.8,
      tip = "|cffFFFFFFTerres ingrates\n|cffff0000Nouvelle-Kargath" },
    { c = "ETP_ULDAMAN", z = "Terres ingrates", icon = "instance", w = 11, x = 412.8, y = 332.4,
      tip = "|cffFFFFFFTerres ingrates\n|cff9F3FFFUldaman" },
    { c = "ETP_TI_QUAI", z = "Terres ingrates", icon = "ville_neutre", w = 11, x = 437.7, y = 340.1,
      tip = "|cffFFFFFFTerres ingrates\n|Lumeche-sur-Mer" },
    { c = "ETP_HALTEDEGUETTESANG", z = "Terres ingrates2", icon = "ville_horde", w = 11, x =  414, y = 347.8,
      tip = "|cffFFFFFFTerres ingrates\n|cffff0000Halte de Guettesang" },
    { c = "ETP_LUMECHE", z = "Terres ingrates2", icon = "ville_horde", w = 11, x =  429.7, y = 348,
      tip = "|cffFFFFFFTerres ingrates\n|cffff0000Lumeche" },


    -- Gorge des Vents brûlants
    { c = "ETP_THORIUM", z = "Gorge des Vents brûlants", icon = "ville_neutre", w = 11, x = 371.9, y = 338.6,
      tip = "|cffFFFFFFGorge des Vents brûlants\n|rHalte du Thorium" },
    { c = "ETP_ROCHENOIRE", z = "Gorge des Vents brûlants", icon = "instance", w = 11, x = 366.8, y = 352.7,
      tip = "|cffFFFFFFGorge des Vents brûlants\n|cff9F3FFFPic Rochenoire" },
    { c = "ETP_GVB_MERBRAISES", z = "Gorge des Vents brûlants", icon = "ville_neutre", w = 11, x = 381.4, y = 353,
      tip = "|cffFFFFFFGorge des Vents brûlants\n|rLe Chaudron" },

    -- Steppes ardentes
    { c = "ETP_AUTELTEMPETE", z = "Steppes ardentes", icon = "ville_neutre", w = 11, x = 359.1, y = 365.6,
      tip = "|cffFFFFFFSteppes ardentes\n|rAutel des tempêtes" },
    { c = "ETP_CORNICHEFLAM", z = "Steppes ardentes", icon = "ville_neutre", w = 11, x = 396.6, y = 359.5,
      tip = "|cffFFFFFFSteppes ardentes\n|rCorniche des flammes" },
    { c = "ETP_VEILLEMORGAN", z = "Steppes ardentes", icon = "ville_alliance", w = 11, x = 405.2, y = 377.9,
      tip = "|cffFFFFFFSteppes ardentes\n|cff0070ddVeille de Morgan" },
    { c = "ETP_SA_ESTCENTRE", z = "Steppes ardentes", icon = "ville_neutre", w = 11, x = 374, y = 370,
      tip = "|cffFFFFFFSteppes ardentes\n|rChamps d'Honneur" },
      
        
    -- Les Carmines
    { c = "ETP_COMTELAC", z = "Les Carmines", icon = "ville_alliance", w = 11, x = 392.1, y = 389.8,
      tip = "|cffFFFFFFLes Carmines\n|cff0070ddComté-du-Lac" },
    { c = "ETP_TROISCHEMINS", z = "Les Carmines", icon = "ville_alliance", w = 11, x = 383.7, y = 402.3,
      tip = "|cffFFFFFFLes Carmines\n|cff0070ddTrois chemins" },
    { c = "ETP_GUETDEPIERRE", z = "Les Carmines", icon = "ville_neutre", w = 11, x = 405.2, y = 397.0,
      tip = "|cffFFFFFFLes Carmines\n|rGuet-de-pierre" },
    { c = "ETP_GALARDEL", z = "Les Carmines", icon = "ville_neutre", w = 11, x = 418.9, y = 396,
      tip = "|cffFFFFFFLes Carmines\n|rVallée de Galardell" },
    -- Forêt d'Elwynn
    { c = "ETP_STORMWIND", z = "Forêt d'Elwynn", icon = "capitale_ally", w = 11, x = 344.0, y = 385.2,
      tip = "|cffFFFFFFForêt d'Elwynn\n|cff0070ddCité de Hurlevent \n|cff999999(Humains)" },
    { c = "ETP_PSTORMWIND", z = "Forêt d'Elwynn", icon = "instance", w = 11, x = 329.0, y = 386.1,
      tip = "|cffFFFFFFForêt d'Elwynn\n|cff9F3FFFPrison de Hurlevent" },
    { c = "ETP_GOLDSHIRE", z = "Forêt d'Elwynn", icon = "ville_alliance", w = 11, x = 351.7, y = 398.1,
      tip = "|cffFFFFFFForêt d'Elwynn\n|cff0070ddComté-de-l'or" },
    { c = "ETP_PORTSTORMWIND", z = "Forêt d'Elwynn", icon = "ville_alliance", w = 11, x = 323.6, y = 372.2,
      tip = "|cffFFFFFFForêt d'Elwynn\n|cff0070ddPort Hurlevent" },
    -- Marche de l'Ouest
    { c = "ETP_COLLSENTI", z = "Marche de l'Ouest", icon = "ville_alliance", w = 11, x = 326.4, y = 416.1,
      tip = "|cffFFFFFFMarche de l'Ouest\n|cff0070ddColline des sentinelles" },
    { c = "ETP_MORTEMINES", z = "Marche de l'Ouest", icon = "instance", w = 11, x = 320.0, y = 429.7,
      tip = "|cffFFFFFFMarche de l'Ouest\n|cff9F3FFFLes Mortemines" },
    { c = "ETP_VIEUPHARE", z = "Marche de l'Ouest", icon = "ville_neutre", w = 11, x = 306.9, y = 437.0,
      tip = "|cffFFFFFFMarche de l'Ouest\n|rPhare de l'Ouest" },
    { c = "ETP_MORTEVEILLE", z = "Marche de l'Ouest", icon = "ville_neutre", w = 11, x = 334.3, y = 434.2,
      tip = "|cffFFFFFFMarche de l'Ouest\n|rTour de Morteveille" },
   
    -- Vallée de Strangleronce
    { c = "ETP_ZULGURUB", z = "Vallée de Strangleronce", icon = "instance", w = 11, x = 365.8, y = 443.5,
      tip = "|cffFFFFFFStrangleronce septentrionale\n|cff9F3FFFZul'Gurub" },
    { c = "ETP_GURUBASHI", z = "Vallée de Strangleronce", icon = "ville_neutre", w = 11, x = 344.7, y = 469.1,
      tip = "|cffFFFFFFStrangleronce septentrionale\n|cffFF8400Arène des Gurubashi \n|cff1eff00(Zone JcJ)" },
    { c = "ETP_GROMGOL", z = "Cap Strangleronce", icon = "ville_horde", w = 11, x = 345.9, y = 453.0,
      tip = "|cffFFFFFFStrangleronce septentrionale\n|cffff0000Campement Grom'gol" },
    { c = "ETP_BOUTYBAY", z = "Vallée de Strangleronce", icon = "ville_neutre", w = 11, x = 340.8, y = 490.9,
      tip = "|cffFFFFFFCap Strangleronce\n|rBaie-du-Butin" },
      
    { c = "ETP_EXPEDITIONDENESINGWARY", z = "Vallée de Strangleronce2", icon = "ville_neutre", w = 11, x = 358, y = 434,
      tip = "|cffFFFFFFStrangleronce septentrionale\n|cffFF8400Expedition de Nesingwary " },
      
    -- Bois de la Pénombre
    { c = "ETP_CAMPSVEN", z = "Bois de la Pénombre", icon = "ville_alliance", w = 11, x = 338.7, y = 407.6,
      tip = "|cffFFFFFFBois de la Pénombre\n|cff0070ddCampement de Sven" },
    { c = "ETP_ABERCROMBIE", z = "Bois de la Pénombre", icon = "ville_alliance", w = 11, x = 355.0, y = 412.7,
      tip = "|cffFFFFFFBois de la Pénombre\n|cff0070ddCabane d'Abercrombie" },
    { c = "ETP_COCORBO", z = "Bois de la Pénombre", icon = "ville_alliance", w = 11, x = 343.8, y = 422.6,
      tip = "|cffFFFFFFBois de la Pénombre\n|cff0070ddColline-aux-Corbeaux" },
    { c = "ETP_SOMBRECOMTE", z = "Bois de la Pénombre", icon = "ville_alliance", w = 11, x = 371.9, y = 418.0,
      tip = "|cffFFFFFFBois de la Pénombre\n|cff0070ddSombre-comté" },
    -- Défilé de Deuillevent
    { c = "ETP_KARAZHAN", z = "Défilé de Deuillevent", icon = "instance", w = 11, x = 387.7, y = 428.8,
      tip = "|cffFFFFFFDéfilé de Deuillevent\n|cff9F3FFFKarazhan" },
    -- Terres foudroyées
    { c = "ETP_REMPARTNEANT", z = "Terres foudroyées", icon = "ville_alliance", w = 11, x = 415.3, y = 428.8,
      tip = "|cffFFFFFFTerres foudroyées\n|cff0070ddRempart-du-Néant" },
    { c = "ETP_DARKPORTAL", z = "Terres foudroyées", icon = "ville_neutre", w = 11, x = 409.1, y = 442.5,
      tip = "|cffFFFFFFTerres foudroyées\n|rLa Porte des Ténèbres" },
    { c = "ETP_TF_INVASION_HORDE", z = "Terres foudroyées", icon = "ville_horde", w = 11, x = 424.3, y = 440.9,
      tip = "|cffFFFFFFTerres foudroyées\n|cffff0000Camp d’invasion (Horde)" },
      
    { c = "ETP_SURWICH", z = "Terres foudroyées", icon = "ville_alliance", w = 11, x = 406, y = 458,
      tip = "|cffFFFFFFTerres foudroyées\n|cff0070ddSurwichs" },
      
       
      
    -- Marais des Chagrins
    { c = "ETP_PIERRECHE", z = "Marais des Chagrins", icon = "ville_horde", w = 11, x = 411.9, y = 414.2,
      tip = "|cffFFFFFFMarais des Chagrins\n|cffff0000Pierrêche" },
    { c = "ETP_TEMPLEENGLOUTI", z = "Marais des Chagrins", icon = "instance", w = 11, x = 426.9, y = 415.8,
      tip = "|cffFFFFFFMarais des Chagrins\n|cff9F3FFFLe temple d'Atal'Hakkar" },
    { c = "ETP_HAVREBOUEUX", z = "Marais des Chagrins", icon = "ville_horde", w = 11, x = 397.6, y = 409.9,
      tip = "|cffFFFFFFMarais des Chagrins\n|cffff0000Le Havre boueux" },
    { c = "ETP_BRASSETOURBE", z = "Marais des Chagrins", icon = "ville_horde", w = 11, x = 420, y = 384,
      tip = "|cffFFFFFFMarais des Chagrins\n|cffff0000Brasse-Tourbe" },

    -- Ruines de Gilnéas
    { c = "ETP_GILNEAS_PIERREBRAISE", z = "Ruines de Gilnéas", icon = "ville_neutre", w = 11, x = 328.0, y = 240.5,
      tip = "|cffFFFFFFRuines de Gilnéas\n|rPierrebraise" },
    { c = "ETP_GILNEASDEPARTWORGEN", z = "Ruines de Gilnéas", icon = "ville_alliance", w = 11, x = 313, y = 245,
      tip = "|cffFFFFFFRuines de Gilnéas\n|cff0070ddGilneas - place des marchands (Depart Worgen)" },
     { c = "ETP_GILNEASHAVREDUSOIR", z = "Ruines de Gilnéas", icon = "ville_alliance", w = 11, x = 300, y = 255,
      tip = "|cffFFFFFFRuines de Gilnéas2\n|cff0070ddGilneas - Havre-du-Soir" },
       { c = "ETP_GILNEASVALTEMPETE", z = "Ruines de Gilnéas", icon = "ville_alliance", w = 11, x = 313, y = 258,
      tip = "|cffFFFFFFRuines de Gilnéas\n|cff0070ddGilneas - Val-Tempete" },  
             { c = "ETP_GILNEASENTREE", z = "Ruines de Gilnéa2s", icon = "ville_alliance", w = 11, x = 325, y = 255,
      tip = "|cffFFFFFFRuines de Gilnéas\n|cff0070ddRuines de Gilneas (Entree)" },  
             { c = "ETP_QUILLEPORT", z = "Ruines de Gilnéa2s", icon = "ville_alliance", w = 11, x = 300, y = 240,
      tip = "|cffFFFFFFRuines de Gilnéas\n|cff0070ddQuilleport (phase 181 182) " },  
           
            
            
    -- Hautes-terres du Crépuscule
    { c = "ETP_HTC_CITADELLE", z = "Hautes-terres du Crépuscule", icon = "instance", w = 11, x = 426.8, y = 304.0,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|cff9F3FFFCitadelle du Crépuscule" },
    { c = "ETP_HTC_VERMILLON", z = "Hautes-terres du Crépuscule", icon = "ville_neutre", w = 11, x = 427.7, y = 273.7,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|rRedoute Vermillon" },
    { c = "ETP_HTC_GUEULEDRAGON", z = "Hautes-terres du Crépuscule", icon = "ville_horde", w = 11, x = 468.9, y = 289.7,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|cffff0000Port Gueule-de-dragon" },
     { c = "ETP_PATROUILLEDEBARBEENFEU", z = "Hautes-terres du Crépuscule", icon = "ville_alliance", w = 11, x = 445, y = 289.7,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|cff0070ddPatrouille de Barbe-en-Feus" },
    -- 
        { c = "ETP_HAUTERIVE", z = "Hautes-terres du Crépuscule2", icon = "ville_alliance", w = 11, x = 470, y = 305,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|cff0070ddHauterive" },
    { c = "ETP_HTC_LEKRAAZAR", z = "Hautes-terres du Crépuscule2", icon = "ville_horde", w = 11, x = 468.9, y = 264.7,
      tip = "|cffFFFFFFHautes-terres du Crépuscule\n|cffff0000Le Kraazar" },


    -- Lieu insolite
    { c = "ETP_QUELTHALAS", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 401.5, y = 138.5,
      tip = "|cffFFFFFFLieu insolite\n|rQuel'thalas" },
    { c = "ETP_VASHJIR", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 225.1, y = 337.3,
      tip = "|cffFFFFFFLieu insolite\n|rIlot de vash'jir" },
    { c = "ETP_AEROPORTFF", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 380.7, y = 302.3,
      tip = "|cffFFFFFFLieu insolite\n|rAéroport de Forgefer" },
}

-- Destinations retirees (max 4 par zone). Pour en remettre une : la copier dans 'places' ci-dessus
-- en retirant une autre de la meme zone (le garde-fou MAX_PER_ZONE ignore l'excedent).
--[[
    { c = "ETP_EPERVIER", z = "Bois des Chants éternels", icon = "ville_horde", w = 11, x = 435.5, y = 82.5, tip = "|cffFFFFFFBois des Chants éternels / |cffff0000Place de l'Épervier" },
    { c = "ETP_VALTERREUR", z = "Maleterres de l'est", icon = "ville_neutre", w = 11, x = 402.7, y = 156.3, tip = "|cffFFFFFFMaleterres de l'est / |rTunnel de Tisse-terreur" },
    { c = "ETP_LEGLAS", z = "Clairières de Tirisfal", icon = "ville_horde", w = 11, x = 317.5, y = 181.2, tip = "|cffFFFFFFClairières de Tirisfal / |cffff0000Le Glas" },
    { c = "ETP_FERMEVIDE", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 428.9, y = 250.4, tip = "|cffFFFFFFLieu insolite / |rFerme de Nain abandonnée" },
    { c = "ETP_VIADUC", z = "Hautes-terres d'Arathi", icon = "ville_neutre", w = 11, x = 397.2, y = 260.1, tip = "|cffFFFFFFHautes-terres d'Arathi / |rViaduc de Thandol" },
    { c = "ETP_GOLBOLAR", z = "Dun Morogh", icon = "ville_alliance", w = 11, x = 379.8, y = 324.4, tip = "|cffFFFFFFDun Morogh / |cff0070ddCarrière de Gol'Bolar" },
    { c = "ETP_BRASSETOUT", z = "Dun Morogh", icon = "ville_alliance", w = 11, x = 343.3, y = 318.4, tip = "|cffFFFFFFDun Morogh / |cff0070ddBrassetout" },
    { c = "ETP_DEBARCNEMAN", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 325.1, y = 337.3, tip = "|cffFFFFFFLieu insolite / |rDébarcadère de Newman" },
    { c = "ETP_VV1_VIDE", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 376.9, y = 291.3, tip = "|cffFFFFFFLieu insolite / |rVillage de montagne vide" },
    { c = "ETP_BUCHERONS", z = "Forêt d'Elwynn", icon = "ville_alliance", w = 11, x = 373.5, y = 396.8, tip = "|cffFFFFFFForêt d'Elwynn / |cff0070ddCamp de bûcherons du Val d'Est" },
    { c = "ETP_NORDSHIRE", z = "Forêt d'Elwynn", icon = "ville_alliance", w = 11, x = 351.8, y = 386.7, tip = "|cffFFFFFFForêt d'Elwynn / |cff0070ddAbbaye de Comté-du-Nord" },
    { c = "ETP_MAISONVIDECASCADE", z = "Lieu insolite", icon = "ville_neutre", w = 11, x = 354.5, y = 370.5, tip = "|cffFFFFFFLieu insolite / |cffFFFFFFMaison vide" },
    { c = "ETP_GARNRUISS", z = "Forêt d'Elwynn", icon = "ville_alliance", w = 11, x = 336.2, y = 402.4, tip = "|cffFFFFFFForêt d'Elwynn / |cff0070ddGarnison du ruisseau de l'ouest" },
    { c = "ETP_COLDAGUE", z = "Marche de l'Ouest", icon = "ville_neutre", w = 11, x = 321.5, y = 431.4, tip = "|cffFFFFFFMarche de l'Ouest / |rLes collines de la Dague" },
    { c = "ETP_YOJAMBA", z = "Vallée de Strangleronce", icon = "ville_neutre", w = 11, x = 325.4, y = 442.1, tip = "|cffFFFFFFVallée de Strangleronce / |rÎle de Yojamba" },
    { c = "ETP_CAMPREBEL", z = "Vallée de Strangleronce", icon = "ville_alliance", w = 11, x = 353.0, y = 432.5, tip = "|cffFFFFFFVallée de Strangleronce / |cff0070ddCamp des rebelles" },
    { c = "ETP_NESINGWARY1", z = "Vallée de Strangleronce", icon = "ville_neutre", w = 11, x = 350.3, y = 438.1, tip = "|cffFFFFFFVallée de Strangleronce / |rExpédition de Nesingwary" },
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
    { cmd = ".explorecheat 1", icon = "Interface\\Icons\\Inv_letter_13", x = 5.0, y = 490.0, tip = "|cff0070ddCarte ON\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Révéler au joueur ciblé toutes les zones de la carte du monde qu'il n'a pas encore exploré à ce jour." },
    { cmd = ".explorecheat 0", icon = "Interface\\Icons\\Inv_letter_02", x = 35.0, y = 490.0, tip = "|cff0070ddCarte OFF\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Rétablir toutes les zones inexplorées de la carte du monde du joueur ciblé précédemment." },
    { cmd = ".taxicheat on", icon = "Interface\\Icons\\Inv_scroll_06", x = 70.0, y = 490.0, tip = "|cff0070ddTaxi ON\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Activer tous les trajets aériens pour le joueur ciblé jusqu'à sa déconnexion." },
    { cmd = ".taxicheat off", icon = "Interface\\Icons\\Inv_scroll_04", x = 100.0, y = 490.0, tip = "|cff0070ddTaxi OFF\n|cffFFFFFFTriche\n|cff1eff00Cliquez : Rétablir tous les trajets aériens du joueur ciblé précédemment." },
    { cmd = ".wchange 1 0", icon = "Interface\\Icons\\Spell_nature_farsight", x = 634.0, y = 491.0, tip = "|cff0070ddSoleil\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée ensoleillée." },
    { cmd = ".wchange 1 1", icon = "Interface\\Icons\\Spell_nature_tranquility", x = 664.0, y = 491.0, tip = "|cff0070ddPluie\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée pluvieuse." },
    { cmd = ".wchange 2 1", icon = "Interface\\Icons\\Ability_mage_invisibility", x = 694.0, y = 491.0, tip = "|cff0070ddNeige\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée enneigée." },
    { cmd = ".wchange 3 1", icon = "Interface\\Icons\\Spell_holiday_tow_spicecloud", x = 724.0, y = 491.0, tip = "|cff0070ddPoussière\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo en une journée poussiéreuse." },
    { cmd = ".wchange 4 1", icon = "Interface\\Icons\\Ability_vanish", x = 754.0, y = 491.0, tip = "|cff0070ddBrume\n|cffFFFFFFMétéorologie\n|cff1eff00Cliquez : Changer la météo pour une journée brumeuse." },
}
local TITLE_X = 350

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
