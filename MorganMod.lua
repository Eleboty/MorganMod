--[[
  ============================================================
   MorganMod | Hill Climb Racing 2 | 1.76.1 (743)
   Version v1.0.0 indev
   Only devs
   UNLOCK ALL  -  vehiculos, personajes, emotes,
                  pinturas, ruedas, piezas, estilos,
                  temas del editor y mapas de aventura
  ============================================================

  What it does:
    Inyecta listas de contenido en el objeto "content" del juego
    (el mismo que usa el garaje para saber que tienes).
    Con eso el juego ve TODOS los ids como disponibles/poseidos.

  Como se usa:
    1. Abre HCR2 1.76.1 y entra al GARAJE (o a una carrera).
    2. Ejecuta el script y elegi "Unlock Everything".
    3. Cuando termine, anda a Ajustes > Idioma y cambia el idioma
       (ida y vuelta). Eso refresca el garaje.
    4. Volve al garaje: todo deberia figurar desbloqueado.

  Importante:
    - Es un cambio SOLO en memoria (se pierde al cerrar el juego).
    - No toca el save ni el servidor.
    - No usar en cuentas importantes. El desbloqueo visual puede
      considerarse trampa por Fingersoft.
    - No es un bypass de anti-cheat.

  Requiere: arm64-v8a, GameGuardian.
]]

local LIB   = "libcocos2dcpp.so"
local MARK  = 1684352878   -- ancla del objeto de contenido
local VMARK = 1852797802   -- ancla del objeto de config de vehiculos

local DATA = {}
DATA.ORDER = {
    "jeep","scooter","bus","superjeep","tractor","motocross","dunebuggy","sportscar",
    "monster","upsidedown","pickup_truck","chopper","minitank","lowrider","snowmobile",
    "monowheel","beast","rally","formula","musclecar","racing_truck","hotrod","electric_car",
    "superbike","lambo","moonlander","rockbouncer","hoverbike","raider","glider",
    "trusty","atv","super_offroad","stock",
}

DATA.PAINTS = {
    ["jeep"] = {
        paints = {
            "hill_climber_10th_anniversary_premium","jeep_flames","jeep_graphite",
            "jeep_hue_bronze","jeep_hue_light-blue","jeep_hue_violet","jeep_metal",
            "jeep_checkered_green","jeep_classic","jeep_hue_flames-blue","jeep_hue_rally_brown",
            "jeep_rally","jeep_splash","jeep_checkered","hill_climber_spring_falls_premium",
            "jeep_banana","jeep_blue","jeep_broken_premium","jeep_halloween","jeep_heavy",
            "jeep_hue_green","jeep_kangaroo_premium","jeep_pixel","VIP",
        },
        wheels = {
            "hill_climber_tire-10th_anniversary","jeep_tire-motorcycle","jeep_tire-old",
            "jeep_tire-safari","jeep_tire-simple","jeep_tire-steampunk","jeep_tire-tractor",
            "hill_climber_spring_falls_tire_premium","jeep_tire-hcr","jeep_tire-broken_premium",
            "jeep_tire-goth","jeep_tire-halloween","jeep_tire-heavy","jeep_tire-kangaroo_premium",
            "jeep_tire-pixel","jeep_tire-vip_small",
        },
    },
    ["scooter"] = {
        paints = {
            "scooter_hue_blue-white","scooter_hue_pink-white","black","rock",
            "scooter_pierre_epic","diwali2022_premium","moped","scooter_hue_blue",
            "scooter_hue_red","Web","VIP","yellow",
        },
        wheels = {
            "jeep_tire-vip_small","jeep_tire-motorcycle","jeep_tire-old","jeep_tire-simple",
            "jeep_tire-tractor","tire-pierre","jeep_tire-hcr","scooter_tire-diwali2022_premium",
            "tire-goth","tire-safari","tire-steampunk","tire_moped",
        },
    },
    ["bus"] = {
        paints = {
            "Green","Trio","Cat","Graffiti","London","bus_trophy_epic","bus_bandbus_premium",
            "bus_chicken_premium","bus_nightcrawler_premium","bus_ramen_premium","Flag",
            "Halloween","Luck","Sauna","School","Sleek","VIP",
        },
        wheels = {
            "bus_tire-hcr","bus_tire-motorcycle","bus_tire-old","bus_tire-safari",
            "bus_tire-simple","bus_tire-steampunk","bus_tire-tractor","bus_tire-trophy_epic",
            "bus_default","bus_tire-bandbus_premium","bus_tire-chicken_premium","bus_tire-goth",
            "bus_tire-nightcrawler_premium","bus_tire-ramen_premium","bus_tire-vip_small",
        },
    },
    ["superjeep"] = {
        paints = {
            "superjeep_cubic","superjeep_hue_pink","superjeep_hue_yellow","superjeep_yellowstripe",
            "superjeep_yellowstripe_hue","superjeep_camo","superjeep_camo_hue","superjeep_safari_epic",
            "hill_climber_mk2_saltmaker_premium","superjeep_halloween","superjeep_hue_blue",
            "superjeep_hue_green","superjeep_ninja","superjeep_pro","superjeep_superhero",
            "superjeep_xmas","VIP",
        },
        wheels = {
            "jeep_tire-hcr","jeep_tire-motorcycle","jeep_tire-old","jeep_tire-simple",
            "jeep_tire-tractor","superjeep_tire-safari","superjeep_tire-steampunk",
            "superjeep_tire-safari_epic","hill_climber_mk2_tire-saltmaker_premium",
            "superjeep_default","superjeep_tire-goth","superjeep_tire-ninja","superjeep_tire-pro",
            "superjeep_tire-vip_big","superjeep_tire-xmas","superjeep_tire_superhero",
        },
    },
    ["tractor"] = {
        paints = {
            "hue_1","hue_2","hue_3","hotrod","hotrod_hue1","orange","dragon","swamp",
            "swamp_hue1","tractor_deepforest_premium","tractor_fire_premium","VIP",
        },
        wheels = {
            "jeep_tire-hcr","jeep_tire-motorcycle","jeep_tire-old","jeep_tire-simple",
            "jeep_tire-tractor","tire-safari","tire-steampunk","tire-goth",
        },
    },
    ["motocross"] = {
        paints = {
            "motocross_black-yellow","motocross_black-yellow_hue","motocross_hue_yellow-green",
            "motocross_flames","motocross_flames_hue","motocross_lizard_epic",
            "motocross_explorer_premium","motocross_green","motocross_green_hue",
            "motocross_hue_blue","motocross_hue_red","motocross_hue_yellow",
            "motocross_nikita_acrobat_premium","motocross_nikita_superhero_premium","VIP",
        },
        wheels = {
            "jeep_tire-hcr","jeep_tire-motorcycle","jeep_tire-old","jeep_tire-simple",
            "jeep_tire-tractor","motocross_tire-lizard_epic","jeep_tire-vip_tilted",
            "motocross_tire-explorer_premium","tire-goth","tire-safari","tire-steampunk",
            "motocross_tire-nikita_acrobat_premium","motocross_tire-nikita_superhero_premium",
        },
    },
    ["dunebuggy"] = {
        paints = {
            "dunebuggy_exploder","dunebuggy_princess","dunebuggy_vanilla","dunebuggy_pop_epic",
            "dunebuggy_juice_premium","dunebuggy_moonbuggy","dunebuggy_pumpkin",
            "dunebuggy_racebuggy","dunebuggy_skull_premium","dunebuggy_sunbug",
            "dunebuggy_warlock_premium","dunebuggy_waverider","VIP",
        },
        wheels = {
            "dunebuggy_tire-monster","dunebuggy_tire-old","dunebuggy_tire-pickup",
            "dunebuggy_tire-safari","dunebuggy_tire-tractor","dunebuggy_tire-pop_epic",
            "dunebuggy_default","dunebuggy_tire-juice_premium","dunebuggy_tire-moonbuggy",
            "dunebuggy_tire-ninja","dunebuggy_tire-pimped","dunebuggy_tire-pro",
            "dunebuggy_tire-racebuggy","dunebuggy_tire-skull_premium","dunebuggy_tire-vip_big",
            "dunebuggy_tire-warlock_premium","dunebuggy_tire-waverider","dunebuggy_tire-xmas",
        },
    },
    ["sportscar"] = {
        paints = {
            "arrow","twocoloured","twocoloured_hue","sportscar_moonwalk_epic",
            "sportscar_steampunk_epic","sports_hue_pink","sports_hue_yellow",
            "sportscar_bee_premium","sportscar_drifting_orange_premium",
            "sportscar_drifting_pink_premium","sportscar_flames","sportscar_flames_hue1",
            "sportscar_flames_hue2","sportscar_gloomvale_premium","sportscar_oldie_premium",
            "sportscar_orange","sportscar_snowflake","VIP",
        },
        wheels = {
            "sportscar_tire-hcr","sportscar_tire-motorcycle","sportscar_tire-old",
            "sportscar_tire-safari","sportscar_tire-simple","sportscar_tire-steampunk",
            "sportscar_tire-tractor","sportscar_tire-moonwalk_epic","sportscar_tire-steampunk_epic",
            "sportscar_default","sportscar_tire-bee_premium","sportscar_tire-bundle",
            "sportscar_tire-drifting_orange_premium","sportscar_tire-flames",
            "sportscar_tire-gloomvale_premium","sportscar_tire-goth","sportscar_tire-halloween",
            "sportscar_tire-oldie_premium","sportscar_tire-snowflake",
            "sportscar_tire-drifting_pink_premium","sportscar_tire-vip_small",
        },
    },
    ["monster"] = {
        paints = {
            "fang_hue","fang","flames","monster_hue_blue-flames","monster_donut",
            "monster_steampunk_epic","monster_america","monster_hue_blue","monster_hue_pink",
            "monster_police_premium","monster_survivor","monster_xmas","VIP",
        },
        wheels = {
            "monster_tire-donut","monster_tire-steampunk_epic","monster_default",
            "monster_tire-police_premium","monster_tire-survivor","monster_tire-usa",
            "monster_tire-vip_big","monster_tire-xmas",
        },
    },
    ["upsidedown"] = {
        paints = {
            "hue_default_autumn","hue_default_blue","berry","hue_berry_blue",
            "upsidedown_driftmas2020_premium","upsidedown_enjin_premium",
            "upsidedown_halloween2021_premium","upsidedown_scifi_premium",
            "upsidedown_space_premium","VIP",
        },
        wheels = {
            "upsidedown_tire-berry","upsidedown_default","upsidedown_tire-driftmas2020_premium",
            "upsidedown_tire-enjin_premium","upsidedown_tire-halloween2021_premium",
            "upsidedown_tire-space_premium","upsidedown_tire-vip","upsidedown_tire_scifi_premium",
        },
    },
    ["pickup_truck"] = {
        paints = {
            "oldie","pickup_hue_pink","oldie_hue","pickup_hue_scifi-green","scifi",
            "adventure","giftwrap","nationalday","pickup_heavenride_premium",
            "pickup_hue_green","pickup_icegrille_premium","pimped","sunkenship","VIP",
        },
        wheels = {
            "pickup_tire-hcr","pickup_tire-motorcycle","pickup_tire-old","pickup_tire-safari",
            "pickup_tire-simple","pickup_tire-steampunk","pickup_tire-tractor",
            "pickup_tire-adventure","pickup_tire-heaven_premium","pickup_tire-icegrille-premium",
            "pickup_tire-nationalday","pickup_tire-pimped","pickup_tire-sunkenship",
            "pickup_tire-vip_big",
        },
    },
    ["chopper"] = {
        paints = {
            "hue_blue-b","pink","golden","hue_blue-green","hue_orange-purple",
            "chopper_marina_premium","chopper_survivor_premium","freerider",
            "ghostrider","horse","hue_blue","VIP",
        },
        wheels = {
            "jeep_tire-motorcycle","jeep_tire-old","jeep_tire-simple","jeep_tire-tractor",
            "chopper_tire-horse","chopper_tire-marina_premium","chopper_tire-survivor_premium",
            "chopper_tire_back-ghostrider","chopper_tire_back-vip","tire-goth",
            "tire-safari","tire-steampunk",
        },
    },
    ["minitank"] = {
        paints = {
            "camo_winter","camo_forest","battledamage","M1","tank_hue_blue",
            "tank_hue_green","tank_pineapple_premium","VIP",
        },
        wheels = {},
    },
    ["lowrider"] = {
        paints = {
            "lowrider_blue_common","lowrider_brown_common","lowrider_chrome_common",
            "lowrider_purple_common","lowrider_red_common","lowrider_yellow_common",
            "lowrider_burgundy_rare","lowrider_double_rare","lowrider_emerald_rare",
            "lowrider_pinkstreak_rare","lowrider_red_angles_epic","lowrider_splash_epic",
            "lowrider_flame_premium","lowrider_ghost_premium","lowrider_luxury_premium",
            "lowrider_racer_premium","lowrider_retroride_premium","lowrider_survivor_premium","VIP",
        },
        wheels = {
            "lowrider_tire-red_epic","lowrider_tire-splash_epic","car_tire-lowrider_luxury_premium",
            "lowrider_default","lowrider_tire-flame_premium","lowrider_tire-old-ghost_premium",
            "lowrider_tire-racer_premium","lowrider_tire-retro_premium",
            "lowrider_tire-survivor_premium","lowrider_tire-vip",
        },
    },
    ["snowmobile"] = {
        paints = {
            "Blue","Green","Purple","Red","Orange","Poison","Shark",
            "Water_Splash","Modern","snowmobile_disco_premium","VIP",
        },
        wheels = {},
    },
    ["monowheel"] = {
        paints = {
            "bluestripes","bluestripes_hue_pink","default_hue_green",
            "monowheel_china_premium","monowheel_nautilus_premium",
            "monowheel_voltage_premium","VIP",
        },
        wheels = {
            "monowheel_tire-hcr","monowheel_tire-motorcycle","monowheel_tire-old",
            "monowheel_tire-safari","monowheel_tire-simple","monowheel_tire-steampunk",
            "monowheel_tire-tractor","monowheel_default","monowheel_tire-china_premium",
            "monowheel_tire-goth","monowheel_tire-halloween","monowheel_tire-heavy",
            "monowheel_tire-nautilus_premium","monowheel_tire-vip_small",
            "monowheel_tire-voltage_premium",
        },
    },
    ["beast"] = {
        paints = {
            "beast_brown_common","beast_green_common","beast_pink_common","beast_red_common",
            "beast_teal_common","beast_white_common","beast_yellow_common",
            "beast_rare_bluecheckers","beast_rare_darkgreen","beast_rare_tricolor",
            "beast_rare_whiteflame","beast_rocket_epic","beast_tiger_epic",
            "beast_chimera_premium","beast_driftmas2023_premium","beast_old_premium",
            "beast_sarcophagus_premium","beast_spaceship_premium","VIP",
        },
        wheels = {
            "beast_chimera_premium","beast_default","beast_sarcophagus_premium",
            "beast_spaceship_premium","beast_tire-driftmas2023_premium",
            "beast_tire-old_premium","beast_vip",
        },
    },
    ["rally"] = {
        paints = {
            "rally_hcr","rally_hcraser","rally_star","rally_vord","rally_lash",
            "rally_luxury_epic","china","rally_abstract_premium","rally_bomber_premium",
            "rally_dragonboat_premium","rally_driftmas2021_premium","rally_frank",
            "rally_green","rally_itasha_premium","rally_lava_premium","rally_lion",
            "rally_milk_premium","rally_nikita","rally_samurai_premium","rally_scifi",
            "rally_yellow","rally_zombie","workshop","VIP",
        },
        wheels = {
            "rally_tire-hcr","rally_tire-motorcycle","rally_tire-old","rally_tire-safari",
            "rally_tire-simple","rally_tire-tractor","rally_tire-luxury_epic","rally_default",
            "rally_itasha_tire-premium","rally_tire-abstract_premium","rally_tire-bomber_premium",
            "rally_tire-china","rally_tire-driftmas2021_premium","rally_tire-frank",
            "rally_tire-goth","rally_tire-green","rally_tire-halloween","rally_tire-heavy",
            "rally_tire-milk_premium","rally_tire-nikita","rally_tire-samurai_premium",
            "rally_tire-vip_big","rally_tire_lava_premium","rally_tire_scifi","rally_tire_workshop",
        },
    },
    ["formula"] = {
        paints = {
            "fingersoft","orangewhite","CNY","formula_green","formula_hue_blue",
            "formula_survivor_premium","formula_villain_premium","VIP",
        },
        wheels = {
            "formula_tire-goth","formula_tire-hcr","formula_tire-motorcycle","formula_tire-old",
            "formula_tire-safari","formula_tire-simple","formula_tire-steampunk",
            "formula_tire-tractor","formula_default","formula_tire-bundle","formula_tire-cny",
            "formula_tire-survivor_premium","formula_tire-villain_premium","formula_tire-vip_small",
        },
    },
    ["musclecar"] = {
        paints = {
            "musclecar_blue_common","musclecar_green_common","musclecar_pink_common",
            "musclecar_red_common","musclecar_yellow_common","musclecar_blueflame_rare",
            "musclecar_checker_rare","musclecar_purpleflame_rare","musclecar_yellowgreen_rare",
            "musclecar_bluegreen_epic","musclecar_popart_epic","musclecar_spectrum_epic",
            "musclecar_splash_epic","musclecar_camo_premium","musclecar_derby_premium",
            "musclecar_halloween_premium","musclecar_lucky_premium","musclecar_skully_premium",
            "musclecar_tiger_premium","musclecar_marshal_premium","VIP",
        },
        wheels = {
            "musclecar_tire-hcr","musclecar_tire-motorcycle","musclecar_tire-old",
            "musclecar_tire-safari","musclecar_tire-simple","musclecar_tire-tractor",
            "musclecar_default","musclecar_tire-camo_premium","musclecar_tire-derby_premium",
            "musclecar_tire-goth","musclecar_tire-halloween_premium","musclecar_tire-lucky_premium",
            "musclecar_tire-skully_premium","musclecar_tire-tiger_premium",
            "musclecar_tire-marshal_premium","musclecar_tire-vip",
        },
    },
    ["racing_truck"] = {
        paints = {
            "green","red","cowboy","halloween","jet_engine",
            "racing_truck_amusement_park_premium","racing_truck_cny2021_premium",
            "racing_truck_diwali-2024","VIP",
        },
        wheels = {
            "racing_truck_tire-hcr","racing_truck_tire-monster","racing_truck_tire-old",
            "racing_truck_tire-tractor","racing_truck_tire-amusement_park_premium",
            "racing_truck_tire-cny2021_premium","racing_truck_tire-cowboy",
            "racing_truck_tire-diwali-2024_premium","racing_truck_tire-shiny",
            "racing_truck_tire-vip","racing_truck_tire_halloween",
        },
    },
    ["hotrod"] = {
        paints = {
            "hue_green","hue_pink","hue_purple","flames","flames2","stickers",
            "hotrod_cny2022_premium","hotrod_docshocks_premium","hotrod_heavymetal_mythic",
            "hotrod_illusion_premium","hotrod_mecha_premium","hotrod_modern",
            "hotrod_mummy_premium","hotrod_nikita_premium","hotrod_survivor","VIP",
        },
        wheels = {
            "hotrod_tire-goth","hotrod_tire-hcr","hotrod_tire-motorcycle","hotrod_tire-simple",
            "hotrod_tire-steampunk","hotrod_tire-king","hotrod_default","hotrod_tire-cny2022_premium",
            "hotrod_tire-docshocks_premium","hotrod_tire-heavymetal_mythic","hotrod_tire-mecha_premium",
            "hotrod_tire-mummy_premium","hotrod_tire-new_survivor","hotrod_tire-nikita_premium",
            "hotrod_tire-survivor","hotrod_tire_illusion_premium","hotrod_tire_vip",
        },
    },
    ["electric_car"] = {
        paints = {
            "electric_car_blue_common","electric_car_green_common","electric_car_purple_common",
            "electric_car_red_common","electric_car_yellow_common","electric_car_blueline_rare",
            "electric_car_chevron_rare","electric_car_stripe_rare","electric_car_flames_epic",
            "electric_car_lightning_epic","electric_car_atom_premium","electric_car_bomberman_premium",
            "electric_car_caustic_premium","electric_car_cookie_premium",
            "electric_car_dragonboat_premium","electric_car_robot_premium",
            "electric_car_scifi_premium","electric_car_unicorn_premium","VIP",
        },
        wheels = {
            "electric_car_default","electric_car_tire-atom_premium","electric_car_tire-bomberman_premium",
            "electric_car_tire-caustic_premium","electric_car_tire-cookie_premium",
            "electric_car_tire-robot_premium","electric_car_tire-scifi_premium",
            "electric_car_tire-unicorn_premium","electric_car_tire-vip",
        },
    },
    ["superbike"] = {
        paints = {
            "common_hue_1","common_hue_2","flames","flames_hue1","steampunk",
            "superbike_blue_df_epic","superbike_green_df_epic","superbike_orange_df_epic",
            "falcon","justice_bringer","superbike_enjin_premium","superbike_mitch",
            "superbike_racing_black_premium","superbike_red_premium","superbike_villain_premium","VIP",
        },
        wheels = {},
    },
    ["lambo"] = {
        paints = {
            "hue_green","hue_pink","hue_purple","orange","red","blackwhite","bluestripes",
            "king","orangewhite","ace","chameleon","CNY2020","lambo_kobra_premium",
            "supercar_knight_premium","supercar_nikita","tattoo","xmas","VIP",
        },
        wheels = {
            "lambo_tire-goth","lambo_tire-hcr","lambo_tire-motorcycle","lambo_tire-simple",
            "lambo_tire-steampunk","lambo_tire-king","lambo_default","lambo_tire-cny2020",
            "lambo_tire-knight_premium","lambo_tire-kobra_premium","lambo_tire-nikita",
            "lambo_tire-vip_small","lambo_tire-xmas2018",
        },
    },
    ["moonlander"] = {
        paints = {
            "icecream","moonlander_hue_black-blue","moonlander_hue_blue","moonlander_tractor",
            "black-green","lights","moonlander_simple","green","moonlander_hue_red",
            "moonlander_lights","moonlander_lunar_premium","moonlander_moonrabbit_premium",
            "moonlander_nautilus_premium","saucer","VIP",
        },
        wheels = {
            "moonlander_default","moonlander_lights","moonlander_simple","moonlander_tractor",
            "moonlander_tire-lunar_premium","moonlander_tire-moonrabbit_premium",
            "moonlander_tire-nautilus_premium","moonlander_tire-vip",
        },
    },
    ["rockbouncer"] = {
        paints = {
            "rockbouncer_blue_common","rockbouncer_orange_common","rockbouncer_red_common",
            "rockbouncer_violet_common","rockbouncer_yellow_common","rockbouncer_purple_rare",
            "rockbouncer_grunge_epic","rockbouncer_grunge_red_epic","rockbouncer_leopard_epic",
            "rockbouncer_yellowblue_epic","rockbounder_leopard_purple_epic",
            "rockbouncer_blue17_premium","rockbouncer_christmas24_premium",
            "rockbouncer_cny2024_premium","rockbouncer_green_premium",
            "rockbouncer_purple12_premium","rockbouncer_rough_premium",
            "rockbouncer_strawberry_premium","VIP",
        },
        wheels = {
            "rockbouncer_tire-common","rockbouncer_tire-rare","rockbouncer_tire-grunge-red_epic",
            "rockbouncer_tire-grunge_epic","rockbouncer_default","rockbouncer_tire-blue17_premium",
            "rockbouncer_tire-christmas24_premium","rockbouncer_tire-cny2024_premium",
            "rockbouncer_tire-green_premium","rockbouncer_tire-purple12_premium",
            "rockbouncer_tire-rough_premium","rockbouncer_tire-strawberry_premium",
            "rockbouncer_tire-vip_big",
        },
    },
    ["hoverbike"] = {
        paints = {
            "hoverbike_blue_common","hoverbike_brown_common","hoverbike_green_common",
            "hoverbike_purple_common","hoverbike_red_common","hoverbike_teal_common",
            "hoverbike_greenblue_rare","hoverbike_pinkblue_rare","hoverbike_purplegray_rare",
            "hoverbike_digital_epic","hoverbike_grid_epic","hoverbike_stars_epic",
            "fusell_premium","hoverbike_drakkar_premium","hoverbike_halloween2024_premium",
            "hoverbike_ironclad_premium","hoverbike_moooo_premium","hoverbike_scifi_premium","VIP",
        },
        wheels = {
            "hoverbike_blue_common","hoverbike_brown_common","hoverbike_green_common",
            "hoverbike_purple_common","hoverbike_red_common","hoverbike_teal_common",
            "hoverbike_greenblue_rare","hoverbike_pinkblue_rare","hoverbike_purplegray_rare",
            "hoverbike_digital_epic","hoverbike_grid_epic","hoverbike_stars_epic",
            "fusell_premium","hoverbike_drakkar_premium","hoverbike_halloween2024_premium",
            "hoverbike_ironclad_premium","hoverbike_moooo_premium","hoverbike_scifi_premium","VIP",
        },
    },
    ["raider"] = {
        paints = {
            "raider_blue_common","raider_green_common","raider_pink_common","raider_purple_common",
            "raider_yellow_common","raider_geometric_pink_rare","raider_geometric_red_rare",
            "raider_geometric_yellow_rare","raider_orange_rare","raider_red_rare",
            "raider_hexagon_epic","raider_mech_green_epic","raider_mech_white_epic",
            "raider_cheese_premium","raider_cny2025_premium","raider_fish_premium",
            "raider_gold_premium","raider_hazardeer_premium","raider_spirit_premium","VIP",
        },
        wheels = {
            "raider_tire-dark_common","raider_tire-decorative_common","raider_tire-star_common",
            "raider_tire-geometric_pink_rare","raider_tire-geometric_red_rare",
            "raider_tire-geometric_yellow_rare","raider_tire-orange_rare","raider_tire-hex_epic",
            "raider_tire-mech_green_epic","raider_tire-mech_white_epic","raider_tire-cheese_premium",
            "raider_tire-cny2025_premium","raider_tire-default","raider_tire-fish_premium",
            "raider_tire-gold_premium","raider_tire-hazardeer_premium","raider_tire-spirit_premium",
            "raider_tire-vip_premium",
        },
    },
    ["glider"] = {
        paints = {
            "glider_blue_common","glider_gray_common","glider_green_common","glider_purple_common",
            "glider_red_common","glider_yellow_common","glider_bent_blue_rare",
            "glider_bent_burgundy_rare","glider_bent_mint_rare","glider_colorful_rare",
            "glider_star_rare","glider_wooden_rare","glider_rebel_epic","glider_requisitioned_epic",
            "glider_christmas25_premium","glider_cyber_premium","glider_magic_premium",
            "glider_rustbucket_premium","glider_wasp_premium","VIP",
        },
        wheels = {
            "glider_tire-common","glider_tire-bent_blue_rare","glider_tire-bent_burgundy_rare",
            "glider_tire-bent_mint_rare","glider_tire-colorful_rare","glider_tire-star_rare",
            "glider_tire-wooden_rare","glider_tire-rebel_epic","glider_tire-requisitioned_epic",
            "glider_default","glider_tire-christmas25_premium","glider_tire-cyber_premium",
            "glider_tire-magic-premium","glider_tire-rustbucket_premium","glider_tire-vip",
            "glider_tire-wasp_premium",
        },
    },
    ["trusty"] = {
        paints = {
            "trusty_blue_common","trusty_green_common","trusty_red_common","trusty_blue_rare",
            "trusty_green_rare","trusty_yellow_rare","trusty_pop_epic","trusty_purple_epic",
            "trusty_phantom_premium","trusty_pinata2025_premium","trusty_dirt_premium","VIP",
        },
        wheels = {
            "trusty_default","trusty_default2","trusty_tire-phantom_premium",
            "trusty_tire-pinata2025_premium","trusty_tire-vip","trusty_wheel-inferno_premium",
            "trusty_tire-dirt_premium",
        },
    },
    ["atv"] = {
        paints = {
            "atv_red_common","atv_sport-blue_common","atv_yellow_common","atv_mint_rare",
            "atv_royale_rare","atv_sport-gerbera_rare","atv_sport-keke_rare","atv_camo_epic",
            "atv_circuit_epic","atv_circus_epic","atv_moo_epic","atv_sport-flame_epic",
            "atv_sport-flameblue_epic","atv_futuristic_premium","atv_greek_premium",
            "atv_halloween25_mythic","atv_shark_premium","VIP",
        },
        wheels = {
            "atv_tire-road_common","atv_tire-camo_epic","atv_tire-circuit_epic","atv_default",
            "atv_tire-futuristic_premium","atv_tire-greek_premium","atv_tire-halloween25_mythic",
            "atv_tire-shark_premium","atv_tire-VIP",
        },
    },
    ["super_offroad"] = {
        paints = {
            "super_offroad_blue_common","super_offroad_purple_common","super_offroad_red_common",
            "super_offroad_white_common","super_offroad_camo_brown_rare","super_offroad_camo_green_rare",
            "super_offroad_tendril_green_rare","super_offroad_tendril_purple_rare",
            "super_offroad_beeple_epic","super_offroad_beeple_yellow_epic","super_offroad_magenta_epic",
            "super_offroad_cny26_premium","super_offroad_beeple_pop_premium",
            "super_offroad_tactical_blue_premium","super_offroad_tactical_green_premium","VIP",
        },
        wheels = {
            "super_offroad_tire-cny26_premium","super_offroad_tire-roller",
            "super_offroad_tire-roller_rusty","super_offroad_tire-gear","super_offroad_tire-gear_grimy",
            "super_offroad_default","super_offroad_tire-tactical_blue_premium",
            "super_offroad_tire-tactical_green_premium","super_offroad_tire-vip",
        },
    },
    ["stock"] = {
        paints = {
            "stocker_red_common","stocker_purple_common","stocker_green_common",
            "stocker_orange_common","stocker_blue_common","stocker_bluestar_rare",
            "stocker_darkstar_rare","stocker_darkstripe_rare","stocker_whitestripe_rare",
            "stock_wave_epic","stock_circuit-orange_epic","stock_circuit-green_epic",
            "stock_abstract_epic","stock_6-7_premium","stock_drak_premium","VIP",
        },
        wheels = {
            "stock_default","stock_tire-circuit-green_epic","stock_tire-circuit-orange_epic",
            "stock_tire-wave_epic","stock_tire-abstract_epic","stock_tire-6-7-premium",
            "stock_tire-drak_premium","stock_tire-vip",
        },
    },
}

DATA.SKINS = {
    "10th_anniversary_bil","10th_anniversary_bill_premium","abstract_character","alien","alice",
    "america","arena","atv","bandaged_premium","beach","beast","betatestdummy","biker","bikergirl",
    "billybob","bling","bobsledder","bomber-aqua_premium","bomber-black_premium","bomber-blue_premium",
    "bomber-green_premium","bomber-pink_premium","bomber-red_premium","bomber-white_premium","bomber-yellow_premium",
    "bunny","bunnygirl","bus","busdriver","bwbog",
    "calaveragirl","calaveraman","candy","canyoneer","carrie","cat","caveman","cc-ev","china",
    "chinahanfu_premium","chiron_premium","chopper","Christmas_2022_premium","circus_bill_premium","city",
    "clown","cny2021ox_premium","cny2022_premium","cny2024_premium","cny2025_premium","cny_rabbit",
    "cowboy","crewchief","cuptown","dakota","dave","default","deepforest_farmer_premium","desert",
    "diwali-2024","diwali2022_premium","dinnersuit","discoman_premium","docshocks_premium","drafted",
    "driftmas2020_premium","driftmas2021_premium","driftmas2023_premium","driftmas2024_premium",
    "driftmas2025_mythic","dunebuggy","elf","explorer_premium","fabulo_logjaw_premium","fabulo_premium",
    "fabulo_ranger_premium","farmer","firefighter","firehorsecny_premium","fingersoft","forest","formula",
    "frank","freya_premium","fusell_premium","gaspresto_premium","geisha","ghost_premium","gilbert_premium",
    "ginger","glacier","glider","gloomvale","goth","gretel","grillbill","grinch","halloween",
    "halloween2024_premium","handyman","hansel","hazardeer_premium","headless","hillclimber","hillclimbermk2",
    "hipster","honeybill_premium","hoodie","hotrod","hoverbike","icegrille_premium","inuit","issen_premium",
    "jock","johnny_epic","king","kleopatra","kmight","knight_premium","ladybee_premium","Leprechaun",
    "lifeguardgirl","lifeguardguy","lowrider","luxskully_premium","mackie","maiden","marshal_premium",
    "mellow","mindy_premium","mine","miner","moc_premium","monowheel","montana","moon","moonlander",
    "moonrabbit_premium","monstertruck","motocross","mountain","mrsvip","mrvip","mummy_premium","musclecar",
    "naked","nancy_premium","nationalday","nationalpark","nerdgirl","nikita_acrobat_premium",
    "nikita_superhero_premium","nikita_thief_premium","ninja","nightsuit","nitrox_premium","officer",
    "oldbard","oldie","overspill","patchwork","pbox_premium","pecker_premium","pierre_epic","pigsy",
    "pinata2025_premium","pirate","pitcrew","pixel","police","prisoner","punk","raccoonsuit","racingtruck",
    "raider","rallycar","rap-artist","rat","referee","reindeer","retroride_bill_premium","robotsanta",
    "rockbouncer","rocker","rotator","rusty_premium","saki_premium","samurai","santa","savanna",
    "scarecrow_premium","scooter","shaman","skeleton","slumberbot_premium","snow","snowmobile","snowqueen",
    "soccer","soldier","spacesuit","spirit_premium","sports","sportscar","sportsformula","steam","steampunk",
    "stock","streetbiker","stuntman","sunburnt","super_offroad","superbike","supercar","superdiesel",
    "superhero_premium","survivor","sweet_premium","tank","towel","tractor","trusty","underwater",
    "vampiress","villain","voltage_robot_premium","warlock_premium","winter","wintergirl","winterguy",
    "winteroutfit","workrobot","yeti","zarek_premium","zephyr_premium","zombie",
}

DATA.PART_VEHICLES = {
    "jeep","superjeep","sportscar","dunebuggy","pickup_truck","superbike",
    "lambo","rally","lowrider","beast","hotrod","racing__truck",
    "formula","musclecar","monster","upsidedown","chopper","minitank",
    "electric_car","bus","rockbouncer","hoverbike","raider","moonlander",
    "trusty","atv","super_offroad","stock","scooter","motocross",
    "tractor","snowmobile","monowheel","glider",
}

DATA.PART_TYPES = {
    {s = "_magnet", r = 1}, {s = "_heavyweight", r = 1}, {s = "_glide", r = 1},
    {s = "_rollcage", r = 1}, {s = "_air_control", r = 1}, {s = "_winter_tyres", r = 1},
    {s = "_start_boost", r = 2}, {s = "_wheelie_boost", r = 2}, {s = "_fume_boost", r = 2},
    {s = "_flip_speed_boost", r = 2}, {s = "_jump", r = 2}, {s = "_spoiler", r = 3},
    {s = "_perfect_landing_boost", r = 3}, {s = "_turbo_boost", r = 3},
    {s = "_afterburner", r = 3}, {s = "_thrusters", r = 4}, {s = "_fuel_boost", r = 4},
    {s = "_coin_boost", r = 4}, {s = "_nitro", r = 4}, {s = "_echo", r = 6},
    {s = "_amplifier", r = 6},
}

-- ============================================================
-- CONFIGURACION DE OFFSETS (1.76.1)
-- ============================================================

local OFF = {
  vehicles = 0x48,
  skins    = 0x60,
  anims    = 0x78,
  paints   = 0x90,
  wheels   = 0xA8,
  maps     = 0xC0,
  themes   = 0xD8,
  parts    = 0x150,
  styles   = 0x1F8,
}

local PG = {
  anims     = 0x3000,
  skins     = 0x5000,
  parts     = 0x13000,
  paints    = 0x25000,
  wheels    = 0x40000,
  styles    = 0x50000,
  themes    = 0x55000,
  maps      = 0x57000,
  vehicles  = 0x58000,
  paintPool = 0x60000,
  wheelPool = 0x62500,
  skinPool  = 0x64000,
}

local PAGE_SIZE = 0x70000

local THEMES = {
  "forest","city","mountain","winter","underwater","mine","desert",
  "beach","bayou","glacier","workshop","moon","savanna","darkforest",
  "amusementpark","arena","cuptown","nationalpark",
}

local MAPS = {
  "countryside_01","nationalpark","forest","city","mountain_01","underwater",
  "winter_01","mines","route66","beach","trailerpark","glacier","workshop",
  "moonbase","savanna","darkforest","amusement_distance","arena_distance",
  "cuptown_distance","forest_trials","hard_city","hard_winter","hard_arena",
}

local ANIMS = {
  "boppin","cossack","dang-it","drum-solo","fist-pump","marching",
  "bill-bull","combo","flip","scratch","stretch","blast","bubblegum",
  "bubbles","ice-cream","sneeze","abduction","banjo","climb-fiction",
  "dab","darksurge","divine","dreamy","energy-drink","epic-win",
  "fire-guitar","gamer-rage","kippis","laser-tool","laser","portal",
  "potion_freezing","potion_growing","potion_shrinking","power-up",
  "rave","rockerbill","wicked","gift",
}

local VEHICLES = {
  "sled","jeep","scooter","bus","superjeep","tractor","motocross","dunebuggy",
  "sportscar","monster","upsidedown","pickup_truck","chopper","minitank",
  "lowrider","snowmobile","monowheel","beast","rally","formula","musclecar",
  "racing_truck","hotrod","electric_car","superbike","lambo","moonlander",
  "rockbouncer","hoverbike","raider","glider","trusty","atv","super_offroad","stock",
}

-- ============================================================
-- ESTADO
-- ============================================================

local S = {
  page       = nil,
  anchors    = {},
  activated  = false,
  headerCopied = false,
  applied    = {},
  vehBackup  = nil,
  log        = {},
}

local function log(s)
  S.log[#S.log + 1] = tostring(s)
end

local function toast(s)
  gg.toast(tostring(s))
end

local function hexp(v)
  if v == nil then return "nil" end
  return string.format("0x%X", math.floor(v))
end

local function isPtr(v)
  return type(v) == "number" and v > 0x10000 and v < 2^40
end

-- ============================================================
-- LECTURA / ESCRITURA
-- ============================================================

local function rdQ(a)
  local t = gg.getValues({{ address = a, flags = gg.TYPE_QWORD }})
  if t and t[1] then return t[1].value end
  return nil
end

local function rdD(a)
  local t = gg.getValues({{ address = a, flags = gg.TYPE_DWORD }})
  if t and t[1] then return t[1].value end
  return nil
end

local function rdB(a)
  local t = gg.getValues({{ address = a, flags = gg.TYPE_BYTE }})
  if t and t[1] then return t[1].value end
  return nil
end

local function applyEdits(edits, chunk)
  if not edits or #edits == 0 then return false end
  chunk = chunk or 4000
  local allOk = true
  for i = 1, #edits, chunk do
    local part = {}
    local last = math.min(i + chunk - 1, #edits)
    for j = i, last do part[#part + 1] = edits[j] end
    local r = gg.setValues(part)
    if r == nil or r == false or type(r) == "string" then allOk = false end
  end
  return allOk
end

-- Lee un ShortString del juego:
--   byte0 = (len << 1) | esLargo
--   corto: chars en +1
--   largo: len en +8, puntero en +0x10
local function rdStr(addr, maxLen)
  maxLen = maxLen or 64
  local b0 = rdB(addr)
  if not b0 then return nil end
  b0 = b0 % 256
  local isLong = (b0 % 2) == 1
  local len = math.floor(b0 / 2)
  local base = addr + 1
  if isLong then
    len = rdD(addr + 0x8) or 0
    local p = rdQ(addr + 0x10)
    if not isPtr(p) then return nil end
    base = p
  end
  if len <= 0 or len > maxLen then return nil end
  local req = {}
  for i = 0, len - 1 do
    req[#req + 1] = { address = base + i, flags = gg.TYPE_BYTE }
  end
  local vals = gg.getValues(req) or {}
  local chars = {}
  for i = 1, #vals do
    local b = vals[i].value % 256
    if b == 0 then break end
    chars[#chars + 1] = string.char(b)
  end
  if #chars ~= len then return nil end
  return table.concat(chars)
end

local function rdCStr(addr, maxLen)
  local req = {}
  for i = 0, (maxLen or 40) - 1 do
    req[#req + 1] = { address = addr + i, flags = gg.TYPE_BYTE }
  end
  local vals = gg.getValues(req) or {}
  local chars = {}
  for i = 1, #vals do
    local b = vals[i].value % 256
    if b == 0 then break end
    if b < 32 or b > 126 then return nil end
    chars[#chars + 1] = string.char(b)
  end
  if #chars < 3 then return nil end
  return table.concat(chars)
end

local function writeShort(edits, addr, str, size)
  edits[#edits + 1] = { address = addr, flags = gg.TYPE_BYTE, value = #str * 2 }
  for j = 1, #str do
    edits[#edits + 1] = { address = addr + j, flags = gg.TYPE_BYTE, value = string.byte(str, j) }
  end
  local last = size - 1
  if #str > last then last = #str end
  for j = #str + 1, last do
    edits[#edits + 1] = { address = addr + j, flags = gg.TYPE_BYTE, value = 0 }
  end
end

local function writeLong(edits, addr, str, pool)
  edits[#edits + 1] = { address = addr, flags = gg.TYPE_BYTE, value = (#str * 2) + 1 }
  edits[#edits + 1] = { address = addr + 0x8, flags = gg.TYPE_DWORD, value = #str }
  edits[#edits + 1] = { address = addr + 0x10, flags = gg.TYPE_QWORD, value = pool.cursor }
  for j = 1, #str do
    edits[#edits + 1] = { address = pool.cursor + j - 1, flags = gg.TYPE_BYTE, value = string.byte(str, j) }
  end
  edits[#edits + 1] = { address = pool.cursor + #str, flags = gg.TYPE_BYTE, value = 0 }
  pool.cursor = pool.cursor + #str + 1
end

-- escribe un ShortString; si no entra inline lo manda al pool
local function writeStr(edits, addr, str, size, pool)
  if #str > 21 and pool then
    writeLong(edits, addr, str, pool)
  else
    writeShort(edits, addr, str, size)
  end
end

-- ============================================================
-- ANCLAS Y PAGINA FALSA
-- ============================================================

local function findAnchors()
  gg.clearResults()
  gg.setRanges(gg.REGION_C_BSS)
  gg.searchNumber(tostring(MARK), gg.TYPE_DWORD)
  local n = gg.getResultCount() or 0
  local res = {}
  if n > 0 then res = gg.getResults(math.min(n, 300)) end
  gg.clearResults()

  local seen, out = {}, {}
  for _, b in ipairs(res) do
    local p394 = rdQ(b.address + 0x394)
    if isPtr(p394) then
      local p0 = rdQ(p394)
      if isPtr(p0) and not seen[p0] then
        local d8 = rdQ(p0 + 0xD8)
        if isPtr(d8) then
          seen[p0] = true
          out[#out + 1] = { anchor = b.address, p0 = p0, d8 = d8 }
        end
      end
    end
  end
  S.anchors = out
  return #out > 0
end

local function rangeFor(base, cached)
  local all = cached or gg.getRangesList()
  for _, r in ipairs(all) do
    local e = r["end"]
    if r.start and e and r.start <= base and e >= base + PAGE_SIZE then
      return r
    end
  end
  return nil
end

local function pageLooksFree(base)
  local offs = { 0, 0x10000, 0x30000, 0x50000, 0x6F000 }
  for _, off in ipairs(offs) do
    local req = {}
    for i = 0, 15 do
      req[#req + 1] = { address = base + off + i * 8, flags = gg.TYPE_QWORD }
    end
    local vals = gg.getValues(req)
    if not vals or #vals < 16 then return false end
    for _, v in ipairs(vals) do
      if v.value ~= 0 then return false end
    end
  end
  return true
end

local function findPage()
  gg.clearResults()
  gg.setRanges(gg.REGION_STACK)
  gg.searchNumber("0", gg.TYPE_DWORD)
  local n = gg.getResultCount() or 0
  local res = {}
  if n > 0 then res = gg.getResults(math.min(n, 80)) end
  gg.clearResults()
  table.sort(res, function(a, b) return a.address < b.address end)

  local cached = gg.getRangesList()

  -- 1) candidato con la zona realmente libre
  for _, r in ipairs(res) do
    local base = r.address + 0x600000
    if rangeFor(base, cached) and pageLooksFree(base) then
      S.page = base
      log("pagina libre: " .. hexp(base))
      return true
    end
  end

  -- 2) fallback: primer candidato dentro del stack
  for _, r in ipairs(res) do
    local base = r.address + 0x600000
    if rangeFor(base, cached) then
      S.page = base
      log("pagina (sin verificar): " .. hexp(base))
      return true
    end
  end
  return false
end

-- Copia la cabecera del objeto REAL (0x0 .. 0x240) a la pagina falsa.
-- Asi la pagina no queda "hueca": conserva vtable, flags y los vectores
-- que no tocamos (por ejemplo currencies / research).
local HEADER_SIZE = 0x240

local function copyHeader()
  if S.headerCopied then return true end
  if #S.anchors == 0 then return false end
  local src = S.anchors[1].d8
  local req = {}
  local n = math.floor(HEADER_SIZE / 8)
  for i = 0, n - 1 do
    req[#req + 1] = { address = src + i * 8, flags = gg.TYPE_QWORD }
  end
  local vals = gg.getValues(req)
  if not vals or #vals < n then return false end

  local edits = {}
  for i = 1, n do
    edits[#edits + 1] = { address = S.page + (i - 1) * 8, flags = gg.TYPE_QWORD, value = vals[i].value }
  end
  if not applyEdits(edits) then return false end
  S.headerCopied = true
  log("cabecera copiada desde " .. hexp(src))
  return true
end

local function ensurePage()
  if S.page then return true end
  if #S.anchors == 0 and not findAnchors() then return false end
  if not findPage() then return false end
  if not copyHeader() then
    log("no pude copiar la cabecera del objeto")
    return false
  end
  return true
end

local function setVec(offset, startAddr, endAddr, extra)
  local p = S.page
  local edits = {
    { address = p + offset,        flags = gg.TYPE_QWORD, value = startAddr },
    { address = p + offset + 0x8,  flags = gg.TYPE_QWORD, value = endAddr },
    { address = p + offset + 0x10, flags = gg.TYPE_QWORD, value = endAddr },
  }
  if extra then
    edits[#edits + 1] = { address = p + extra.off, flags = gg.TYPE_DWORD, value = extra.val }
  end
  local ok = applyEdits(edits)
  if not ok then return false end
  -- verificar
  local v = gg.getValues({
    { address = p + offset,        flags = gg.TYPE_QWORD },
    { address = p + offset + 0x8,  flags = gg.TYPE_QWORD },
  })
  return v and v[1] and v[1].value == startAddr and v[2] and v[2].value == endAddr
end

local function activate()
  if #S.anchors == 0 or not S.page then return false end
  local edits = {}
  for _, a in ipairs(S.anchors) do
    edits[#edits + 1] = { address = a.p0 + 0xD8, flags = gg.TYPE_QWORD, value = S.page }
  end
  if not applyEdits(edits) then return false end
  for _, a in ipairs(S.anchors) do
    if rdQ(a.p0 + 0xD8) ~= S.page then return false end
  end
  S.activated = true
  return true
end

-- ============================================================
-- CONSTRUCTORES
-- ============================================================

local function buildList(offset, pageOff, ids, size, extra, pool)
  local base = S.page + pageOff
  local edits = {}
  for i, id in ipairs(ids) do
    writeStr(edits, base + (i - 1) * size, id, size, pool)
  end
  if not applyEdits(edits) then return false end
  return setVec(offset, base, base + (#ids * size), extra)
end

local function buildVehicles()
  return buildList(OFF.vehicles, PG.vehicles, VEHICLES, 0x18, { off = 0x2C, val = 19 })
end

local function buildSkins()
  local pool = { cursor = S.page + PG.skinPool }
  return buildList(OFF.skins, PG.skins, DATA.SKINS, 0x18, nil, pool)
end

local function buildAnims()
  return buildList(OFF.anims, PG.anims, ANIMS, 0x18)
end

local function buildThemes()
  return buildList(OFF.themes, PG.themes, THEMES, 0x18)
end

local function buildMaps()
  return buildList(OFF.maps, PG.maps, MAPS, 0x18)
end

local function buildPaints()
  local base = S.page + PG.paints
  local pool = { cursor = S.page + PG.paintPool }
  local edits = {}
  local cur = base
  local count = 0
  for _, vid in ipairs(DATA.ORDER) do
    local d = DATA.PAINTS[vid]
    if d and d.paints then
      for _, pid in ipairs(d.paints) do
        writeShort(edits, cur, vid, 0x18)
        writeStr(edits, cur + 0x18, pid, 0x18, pool)
        cur = cur + 0x30
        count = count + 1
      end
    end
  end
  if not applyEdits(edits) then return false end
  if not setVec(OFF.paints, base, cur) then return false end
  S.applied.paints = count
  return true
end

local function buildWheels()
  local base = S.page + PG.wheels
  local pool = { cursor = S.page + PG.wheelPool }
  local edits = {}
  local cur = base
  local count = 0
  for _, vid in ipairs(DATA.ORDER) do
    local d = DATA.PAINTS[vid]
    if d and d.wheels then
      for _, wid in ipairs(d.wheels) do
        writeShort(edits, cur, vid, 0x18)
        writeShort(edits, cur + 0x18, "wheel", 0x18)
        writeStr(edits, cur + 0x30, wid, 0x18, pool)
        cur = cur + 0x48
        count = count + 1
      end
    end
  end
  if not applyEdits(edits) then return false end
  if not setVec(OFF.wheels, base, cur) then return false end
  S.applied.wheels = count
  return true
end

local function buildParts()
  local base = S.page + PG.parts
  local SZ = 0x38
  local edits = {}
  local cur = base
  local count = 0
  for _, vid in ipairs(DATA.PART_VEHICLES) do
    for _, p in ipairs(DATA.PART_TYPES) do
      writeShort(edits, cur, vid .. p.s, 0x18)
      edits[#edits + 1] = { address = cur + 0x30, flags = gg.TYPE_DWORD, value = 666 }
      edits[#edits + 1] = { address = cur + 0x34, flags = gg.TYPE_DWORD, value = p.r }
      cur = cur + SZ
      count = count + 1
    end
  end
  if not applyEdits(edits) then return false end
  if not setVec(OFF.parts, base, cur) then return false end
  S.applied.parts = count
  return true
end

local function buildStyles()
  local base = S.page + PG.styles
  local edits = {}
  local cur = base
  local rarities = { 1, 2, 3, 4, 6 }
  for _ = 1, 15 do
    for _, r in ipairs(rarities) do
      for off = 0x0, 0x2C, 0x4 do
        edits[#edits + 1] = { address = cur + off, flags = gg.TYPE_DWORD, value = 0 }
      end
      edits[#edits + 1] = { address = cur + 0x30, flags = gg.TYPE_DWORD, value = r }
      edits[#edits + 1] = { address = cur + 0x34, flags = gg.TYPE_DWORD, value = 666 }
      cur = cur + 0x38
    end
  end
  if not applyEdits(edits) then return false end
  if not setVec(OFF.styles, base, cur) then return false end
  S.applied.styles = 75
  return true
end

-- ============================================================
-- VEHICULOS (flag del objeto de config)
-- ============================================================

local function vehicleObjects()
  gg.clearResults()
  gg.setRanges(gg.REGION_C_BSS)
  gg.searchNumber(tostring(VMARK), gg.TYPE_DWORD)
  local n = gg.getResultCount() or 0
  local res = {}
  if n > 0 then res = gg.getResults(math.min(n, 60)) end
  gg.clearResults()

  local seen, out = {}, {}
  for _, b in ipairs(res) do
    local ptr1 = rdQ(b.address + 0x18)
    if isPtr(ptr1) then
      for off = 0x0, 0x110, 0x8 do
        local p = rdQ(ptr1 + off)
        if isPtr(p) and not seen[p] then
          local id = rdStr(p, 40)
          if not id then id = rdCStr(p, 40) end
          if id and #id >= 3 and #id <= 30 and id:match("^[%w_%-]+$") then
            seen[p] = true
            out[#out + 1] = { addr = p, id = id }
          end
        end
      end
    end
  end
  return out
end

local function unlockVehicles()
  local objs = vehicleObjects()
  if #objs == 0 then return false, 0 end

  local backup = {}
  for _, o in ipairs(objs) do
    local q = {}
    for k = 0, 7 do
      q[#q + 1] = rdQ(o.addr + 0x110 + k * 8) or 0
    end
    backup[#backup + 1] = { addr = o.addr, id = o.id, q = q }
  end
  S.vehBackup = backup

  local edits = {}
  for _, o in ipairs(objs) do
    edits[#edits + 1] = { address = o.addr + 0x110, flags = gg.TYPE_DWORD, value = 1 }
    edits[#edits + 1] = { address = o.addr + 0x148, flags = gg.TYPE_QWORD, value = -1 }
    for off = 0x114, 0x144, 0x4 do
      edits[#edits + 1] = { address = o.addr + off, flags = gg.TYPE_DWORD, value = 0 }
    end
  end
  if not applyEdits(edits) then return false, #objs end
  S.applied.vehicles = #objs
  return true, #objs
end

local function restoreVehicles()
  if not S.vehBackup then return false end
  local edits = {}
  for _, b in ipairs(S.vehBackup) do
    for k, v in ipairs(b.q) do
      edits[#edits + 1] = { address = b.addr + 0x110 + (k - 1) * 8, flags = gg.TYPE_QWORD, value = v }
    end
  end
  applyEdits(edits)
  S.vehBackup = nil
  S.applied.vehicles = nil
  return true
end

-- ============================================================
-- APLICAR
-- ============================================================

local function activateAndHint()
  if not activate() then
    return false, "Could not activate page (check Report)."
  end
  return true, "Applied.\n\nNow change game language (Settings > Language, back and forth) and return to garage."
end

local function applyAll()
  if not ensurePage() then
    return false, "Content object not found.\nEnter garage, wait 3 seconds, and try again."
  end
  local ok = true
  ok = buildVehicles() and ok
  ok = buildSkins() and ok
  ok = buildAnims() and ok
  ok = buildPaints() and ok
  ok = buildWheels() and ok
  ok = buildParts() and ok
  ok = buildStyles() and ok
  ok = buildThemes() and ok
  ok = buildMaps() and ok

  local vok, vcount = unlockVehicles()
  if not vok then log("vehicles: could not force flags") end

  local okA, msg = activateAndHint()
  if not okA then return false, msg end
  return true, string.format(
    "Vehicles: %d\nSkins: %d\nEmotes: %d\nPaints: %d\nWheels / Tires: %d\nTuning Parts: %d\nStyles: 75\nThemes: %d\nMaps: %d\n\n%s",
    vcount or 0, #DATA.SKINS, #ANIMS, S.applied.paints or 0, S.applied.wheels or 0,
    S.applied.parts or 0, #THEMES, #MAPS, msg
  )
end

local FEATURES = {
  vehicles = { name = "Vehicles", build = buildVehicles, unlock = true },
  skins    = { name = "Characters / Skins", build = buildSkins },
  anims    = { name = "Emotes", build = buildAnims },
  paints   = { name = "Paints", build = buildPaints },
  wheels   = { name = "Wheels / Tires", build = buildWheels },
  parts    = { name = "Tuning Parts", build = buildParts },
  styles   = { name = "Name Styles", build = buildStyles },
  themes   = { name = "Editor Themes", build = buildThemes },
  maps     = { name = "Adventure Maps", build = buildMaps },
}

local function applyOne(key)
  local f = FEATURES[key]
  if not f then return false, "Invalid option." end
  if not ensurePage() then
    return false, "Content object not found.\nEnter the garage and try again."
  end
  local ok = f.build()
  local extra = ""
  if f.unlock then
    local vok, vcount = unlockVehicles()
    ok = ok and vok
    extra = "\nVehicle flags: " .. tostring(vcount or 0)
  end
  if not ok then return false, "Could not write " .. f.name .. "." end
  local okA, msg = activateAndHint()
  if not okA then return false, msg end
  return true, f.name .. " ready." .. extra .. "\n\n" .. msg
end

local function restoreAll()
  local edits = {}
  for _, a in ipairs(S.anchors) do
    edits[#edits + 1] = { address = a.p0 + 0xD8, flags = gg.TYPE_QWORD, value = a.d8 }
  end
  if #edits > 0 then applyEdits(edits) end
  restoreVehicles()
  S.page = nil
  S.activated = false
  S.headerCopied = false
  S.applied = {}
  return true
end

local function report()
  local L = {}
  L[#L + 1] = "MorganMod | v1.0.0 indev | Unlock All"
  L[#L + 1] = ""
  L[#L + 1] = "Library: " .. LIB
  local ranges = gg.getRangesList(LIB)
  if ranges and ranges[1] then
    local base = ranges[1].start
    for _, r in ipairs(ranges) do if r.start < base then base = r.start end end
    L[#L + 1] = "base: " .. hexp(base)
  end
  L[#L + 1] = "anchors found: " .. tostring(#S.anchors)
  L[#L + 1] = "fake page: " .. (S.page and hexp(S.page) or "not created")
  L[#L + 1] = "activated: " .. (S.activated and "YES" or "NO")
  if S.activated then
    local okCount = 0
    for _, a in ipairs(S.anchors) do
      if rdQ(a.p0 + 0xD8) == S.page then okCount = okCount + 1 end
    end
    L[#L + 1] = "d8 verification: " .. okCount .. "/" .. #S.anchors
  end
  L[#L + 1] = ""
  L[#L + 1] = "applied:"
  L[#L + 1] = "  vehicles: " .. tostring(S.applied.vehicles or 0)
  L[#L + 1] = "  skins: " .. tostring(#DATA.SKINS)
  L[#L + 1] = "  emotes: " .. tostring(#ANIMS)
  L[#L + 1] = "  paints: " .. tostring(S.applied.paints or 0)
  L[#L + 1] = "  wheels: " .. tostring(S.applied.wheels or 0)
  L[#L + 1] = "  parts: " .. tostring(S.applied.parts or 0)
  L[#L + 1] = "  styles: " .. tostring(S.applied.styles or 0)
  L[#L + 1] = "  themes: " .. tostring(#THEMES)
  L[#L + 1] = "  maps: " .. tostring(#MAPS)
  L[#L + 1] = ""
  for _, s in ipairs(S.log) do L[#L + 1] = "log: " .. s end
  return table.concat(L, "\n")
end

-- ============================================================
-- CHEQUEOS INICIALES
-- ============================================================

local info = gg.getTargetInfo()
if not info or not info.packageName then
  gg.setVisible(true)
  gg.alert("No process selected.\nOpen HCR2 first.")
  os.exit()
end

if info.packageName ~= "com.fingersoft.hcr2" then
  gg.setVisible(true)
  gg.alert("This script is for Hill Climb Racing 2.\nDetected: " .. tostring(info.packageName))
  os.exit()
end

local ranges = gg.getRangesList(LIB)
if not ranges or #ranges == 0 then
  gg.setVisible(true)
  gg.alert("Could not find " .. LIB .. ".\nOpen game and try again.")
  os.exit()
end

local base = ranges[1].start
for _, r in ipairs(ranges) do
  if r.start < base then base = r.start end
end

local archVals = {
  [11993091] = "arm64-v8a",
  [4063235]  = "x86_64",
  [2621443]  = "armeabi-v7a",
  [196611]   = "x86",
}
local arch = "desconocida"
local av = gg.getValues({{ address = base + 0x10, flags = gg.TYPE_DWORD }})
if av and av[1] then arch = archVals[av[1].value] or arch end
if arch ~= "arm64-v8a" then
  gg.setVisible(true)
  gg.alert("This script requires arm64-v8a.\nDetected: " .. arch)
  os.exit()
end

local ver = info.versionName or "?"
if ver ~= "1.76.1" then
  gg.setVisible(true)
  local r = gg.alert("Version detectada: " .. tostring(ver) ..
    "\nEste script esta hecho para 1.76.1.\n\nContinuar igual?", "Continuar", "Exit")
  if r ~= 1 then os.exit() end
end


-- ============================================================
-- LUAJAVA ANDROID FLOATING MENU - PC-STYLE MORGANMOD
-- ============================================================
-- Requiere GameGuardian con luajava + activity. Sin Pastebin.
-- Menú English. Sonido obligatorio al iniciar + clicks.

if not luajava then print("LuaJava not available") return end
if not activity then print("Sin activity") return end

local MOD_NAME = "MorganMod"
local MOD_VERSION = "v1.0.0 indev"
local ONLY_DEVS = "Only devs"

-- Startup sound embedded MP3
local MORGANMOD_LOGO_B64 = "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"

local MORGANMOD_SOUND_B64 = "//uUBAAP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAETEFNRQMACQgABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//uUBAAP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAETEFNRQMACQgABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//uUBAAP8AAAaQAAAAgAAA0gAAABAAABpAAAACAAADSAAAAETEFNRQMACQgABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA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"

local J = {
  Color        = luajava.bindClass("android.graphics.Color"),
  Context      = luajava.bindClass("android.content.Context"),
  Build        = luajava.bindClass("android.os.Build"),
  Gravity      = luajava.bindClass("android.view.Gravity"),
  View         = luajava.bindClass("android.view.View"),
  ViewGroup    = luajava.bindClass("android.view.ViewGroup"),
  WMParams     = luajava.bindClass("android.view.WindowManager$LayoutParams"),
  LinearLayout = luajava.bindClass("android.widget.LinearLayout"),
  LLParams     = luajava.bindClass("android.widget.LinearLayout$LayoutParams"),
  ScrollView   = luajava.bindClass("android.widget.ScrollView"),
  TextView     = luajava.bindClass("android.widget.TextView"),
  Button       = luajava.bindClass("android.widget.Button"),
  Dialog       = luajava.bindClass("android.app.Dialog"),
  CheckBox     = luajava.bindClass("android.widget.CheckBox"),
  EditText     = luajava.bindClass("android.widget.EditText"),
  Switch       = luajava.bindClass("android.widget.Switch"),
  SeekBar      = luajava.bindClass("android.widget.SeekBar"),
  ImageView    = luajava.bindClass("android.widget.ImageView"),
  Bitmap       = luajava.bindClass("android.graphics.Bitmap"),
  BitmapDrawable= luajava.bindClass("android.graphics.drawable.BitmapDrawable"),
  Canvas       = luajava.bindClass("android.graphics.Canvas"),
  Paint        = luajava.bindClass("android.graphics.Paint"),
  Typeface     = luajava.bindClass("android.graphics.Typeface"),
  ToneGenerator= luajava.bindClass("android.media.ToneGenerator"),
  AudioManager = luajava.bindClass("android.media.AudioManager"),
  Runnable     = "java.lang.Runnable",
  OnClick      = "android.view.View$OnClickListener",
  OnChecked    = "android.widget.CompoundButton$OnCheckedChangeListener",
  OnSeek       = "android.widget.SeekBar$OnSeekBarChangeListener",
  TextWatcher  = "android.text.TextWatcher",
}

-- ARCHITECTURE -------------------------------------------------

local function lower(s) return string.lower(tostring(s or "")) end

local function jstr(value)
  local ok, result = pcall(function()
    if value == nil then return "" end
    local kind = type(value)
    if kind == "string" or kind == "number" or kind == "boolean" then return tostring(value) end
    return ""   -- ignore Java arrays / LuaUserdata / tables
  end)
  if ok and result ~= nil then return tostring(result) end
  return ""
end

local function androidProperty(name)
  local ok, value = pcall(function()
    local SystemProperties = luajava.bindClass("android.os.SystemProperties")
    return SystemProperties.get(name)
  end)
  return ok and jstr(value) or ""
end

local function androidField(name)
  local ok, value = pcall(function()
    local Build = luajava.bindClass("android.os.Build")
    return Build[name]
  end)
  return ok and jstr(value) or ""
end

local function javaProperty(name)
  local ok, value = pcall(function()
    local System = luajava.bindClass("java.lang.System")
    return System.getProperty(name)
  end)
  return ok and jstr(value) or ""
end

local function detectArchitecture()
  local raw = table.concat({
    javaProperty("os.arch"), javaProperty("os.name"), javaProperty("java.vm.name"),
    androidProperty("ro.product.cpu.abi"), androidProperty("ro.product.cpu.abilist"),
    androidProperty("ro.dalvik.vm.isa.arm64"), androidProperty("ro.dalvik.vm.isa.x86"),
    androidField("CPU_ABI"),
    os.getenv("ANDROID_ABI") or "", os.getenv("MORGANMOD_ARCH") or "", os.getenv("HCR2_ARCH") or "",
  }, " ")
  local a = lower(raw)
  if a:find("arm64",1,true) or a:find("aarch64",1,true) or a:find("armv8",1,true)
      or a:find("armv9",1,true) or a:find("arm64-v8a",1,true) or a:find("aarch64-v8a",1,true) then return "arm64" end
  if a:find("x86_64",1,true) or a:find("x86-64",1,true) or a:find("x8664",1,true)
      or a:find("amd64",1,true) or a:find("em64t",1,true) or a:find("x64",1,true)
      or a:find("i386",1,true) or a:find("i486",1,true) or a:find("i586",1,true)
      or a:find("i686",1,true) or a:find("x86",1,true) then return "x86 emulator" end
  return "unknown architecture"
end

-- UI CORE ------------------------------------------------------

local UI = {}
UI.theme = {
  bg = J.Color.parseColor("#12141A"),
  sidebar = J.Color.parseColor("#181B24"),
  header = J.Color.parseColor("#24253E"),
  input = J.Color.parseColor("#202330"),
  btn = J.Color.parseColor("#2D3241"),
  accent = J.Color.parseColor("#6688FF"),
  text = J.Color.parseColor("#E1E4EB"),
  gray = J.Color.parseColor("#9198AA"),
  orange = J.Color.parseColor("#EB9B4B"),
  border = J.Color.parseColor("#303546"),
  pink = J.Color.parseColor("#FF2FB9"),
}

local function dp(v)
  local ok, out = pcall(function()
    local TypedValue = luajava.bindClass("android.util.TypedValue")
    return math.floor(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, activity.getResources().getDisplayMetrics()))
  end)
  return ok and out or math.floor(v)
end

local function toast(s) pcall(function() gg.toast(tostring(s)) end); print(tostring(s)) end

local function safeToast(s)
  local msg = tostring(s or "")
  if #msg > 3800 then msg = msg:sub(1,3800) .. "\n...[truncated]" end
  pcall(function() gg.alert(msg) end); print(msg)
end

local function runUI(fn)
  local proxy = luajava.createProxy(J.Runnable,{ run=function()
    local ok,err=pcall(fn); if not ok then toast("UI error: "..tostring(err)) end
  end})
  activity.runOnUiThread(proxy)
end

local tone = nil
pcall(function() tone = J.ToneGenerator(J.AudioManager.STREAM_MUSIC,80) end)

local function playSound() pcall(function() tone.startTone(1,120) end) end

local function playStartupSound()
  local ok, err = pcall(function()
    local Base64 = luajava.bindClass("android.util.Base64")
    local bytes = Base64.decode(MORGANMOD_SOUND_B64,0)
    local path = activity.getCacheDir().getAbsolutePath() .. "/morganmod_startup.mp3"
    local fos = luajava.newInstance("java.io.FileOutputStream",path); fos.write(bytes); fos.close()
    local mp = luajava.newInstance("android.media.MediaPlayer")
    pcall(function() mp.setAudioStreamType(3) end)
    mp.setDataSource(path); mp.prepare(); pcall(function() mp.setVolume(1.0,1.0) end); mp.start()
  end)
  if not ok then print("MorganMod startup sound error: "..tostring(err)); pcall(playSound) end
end

local function clickProxy(fn)
  return luajava.createProxy(J.OnClick,{ onClick=function(v)
    playSound(); local ok,err=pcall(fn,v); if not ok then safeToast("Error:\n"..tostring(err)) end
  end})
end

local function checkedProxy(fn)
  return luajava.createProxy(J.OnChecked,{ onCheckedChanged=function(view,checked)
    local ok,err=pcall(fn,checked==true); if checked==true then playSound() end
    if not ok then safeToast("Error:\n"..tostring(err)) end
  end})
end

local MATCH_PARENT = J.ViewGroup.LayoutParams.MATCH_PARENT
local WRAP_CONTENT = J.ViewGroup.LayoutParams.WRAP_CONTENT

local function lp(w,h,weight) local p=J.LLParams(w,h); if weight then p.weight=weight end; return p end
local function margins(p,l,t,r,b) p.leftMargin=dp(l); p.topMargin=dp(t); p.rightMargin=dp(r); p.bottomMargin=dp(b); return p end

local function makeLabel(parent,text,color,size)
  local t=J.TextView(activity); t.setText(tostring(text)); t.setTextColor(color or UI.theme.text)
  t.setTextSize(1,size or 14); t.setPadding(0,dp(4),0,dp(4)); parent.addView(t,lp(MATCH_PARENT,WRAP_CONTENT)); return t
end

local function makeIconBitmap(label)
  local ok,bitmap=pcall(function()
    local size=48; local icon=J.Bitmap.createBitmap(size,size,J.Bitmap.Config.ARGB_8888); local canvas=J.Canvas(icon)
    local bg=J.Paint(); bg.setAntiAlias(true); bg.setColor(UI.theme.accent); canvas.drawCircle(24,24,22,bg)
    local fg=J.Paint(); fg.setAntiAlias(true); fg.setColor(J.Color.WHITE); fg.setTextSize(27); pcall(function() fg.setTextAlign(J.Paint.Align.CENTER) end)
    local first=tostring(label or "M"):match("%a") or "M"; local letter=string.upper(first); canvas.drawText(letter,24,33,fg); return icon
  end); if ok then return bitmap end; return nil
end

local function makeButton(parent,label,onClick,accent,width)
  local text=tostring(label); local b=J.Button(activity); b.setText(text); b.setAllCaps(false); b.setTextSize(1,13)
  local fg=UI.theme.bg; if accent==UI.theme.btn or accent==UI.theme.sidebar then fg=UI.theme.accent end
  pcall(function() b.setTextColor(fg) end); pcall(function() b.setBackgroundColor(accent or UI.theme.btn) end)
  pcall(function() b.setGravity(J.Gravity.CENTER) end); pcall(function() b.setSingleLine(true) end); pcall(function() b.setIncludeFontPadding(false) end); pcall(function() b.setPadding(dp(8),0,dp(8),0) end)

  local skipIcon={["+"]=true,["-"]=true,["R"]=true,["Reset"]=true,["Reset All"]=true,["Cancel"]=true}
  if #text >= 5 and not skipIcon[text] and not text:match("^Reset") then
    pcall(function()
      local icon=makeIconBitmap(text); if not icon then return end
      local drawable=J.BitmapDrawable(activity.getResources(),icon); drawable.setBounds(0,0,dp(18),dp(18)); b.setCompoundDrawables(drawable,nil,nil,nil); b.setCompoundDrawablePadding(dp(6))
    end)
  end

  b.setOnClickListener(clickProxy(onClick)); parent.addView(b,lp(width or MATCH_PARENT,dp(38))); return b
end

local function section(parent,title)
  local t=J.TextView(activity); t.setText(title); t.setTextColor(UI.theme.accent); t.setTextSize(1,13); t.setTypeface(J.Typeface and J.Typeface.DEFAULT_BOLD or nil)
  t.setPadding(0,dp(8),0,dp(6)); parent.addView(t,lp(MATCH_PARENT,WRAP_CONTENT)); return t
end

local function inputField(parent,value,width,numeric)
  local e=J.EditText(activity); e.setText(tostring(value or "")); e.setSingleLine(true); e.setTextColor(UI.theme.text); e.setHintTextColor(UI.theme.gray)
  e.setTextSize(1,13); e.setBackgroundColor(UI.theme.input); e.setPadding(dp(6),dp(2),dp(6),dp(2)); e.setCursorVisible(true)
  if numeric then pcall(function() e.setInputType(2) end) end
  local p=lp(width or dp(120),dp(24)); pcall(function() p.gravity=J.Gravity.CENTER_VERTICAL end); parent.addView(e,p); return e
end

local function fieldText(f) local ok,v=pcall(function() return f.getText().toString() end); return ok and v or "" end
local function fieldNum(f,default) local n=tonumber((fieldText(f):gsub(",","."))); return n or default or 0 end
local function numFmt(v) return string.format("%.2f",tonumber(v) or 0) end
local function originalFmt(v) return tostring(v) end

local searchables = {}   -- {view=..., label=...}
local resetters = {}     -- functions
local configEntries = {} -- {key=..., fields={...}}
local function track(view,label) searchables[#searchables+1]={view=view,label=lower(label)} end

local function createSimpleRow(parent,labelText,defaultValue)
  local row=J.LinearLayout(activity); row.setOrientation(J.LinearLayout.HORIZONTAL); row.setBackgroundColor(UI.theme.bg)
  local p=lp(MATCH_PARENT,dp(32)); p.topMargin=dp(3); p.bottomMargin=dp(3); parent.addView(row,p)
  local lbl=J.TextView(activity); lbl.setText(labelText); lbl.setTextColor(UI.theme.text); lbl.setTextSize(1,13)
  -- Android doesn't use preferredSize; layout width dp(210).
  row.addView(lbl,lp(dp(210),dp(24)))
  local field=inputField(row,defaultValue,dp(150),true)
  local reset=makeButton(row,"Reset",function() field.setText(tostring(defaultValue)) end,UI.theme.btn,dp(70)); reset.setMinWidth(0)
  resetters[#resetters+1]=function() field.setText(tostring(defaultValue)) end
  track(row,labelText.." "..tostring(defaultValue)); return field
end

local function createStepperRow(parent,labelText,defaultVal,step)
  local row=J.LinearLayout(activity); row.setOrientation(J.LinearLayout.HORIZONTAL); row.setBackgroundColor(UI.theme.bg)
  local p=lp(MATCH_PARENT,dp(32)); p.topMargin=dp(3); p.bottomMargin=dp(3); parent.addView(row,p)
  local lbl=J.TextView(activity); lbl.setText(labelText); lbl.setTextColor(UI.theme.text); lbl.setTextSize(1,13); row.addView(lbl,lp(dp(210),dp(24)))
  local field=inputField(row,numFmt(defaultVal),dp(105),true)
  local function add(v)
    local cur=fieldNum(field,defaultVal); field.setText(numFmt(cur+v))
  end
  makeButton(row,"-",function() add(-step) end,UI.theme.btn,dp(38))
  makeButton(row,"+",function() add(step) end,UI.theme.btn,dp(38))
  local reset=makeButton(row,"Reset",function() field.setText(numFmt(defaultVal)) end,UI.theme.btn,dp(62))
  resetters[#resetters+1]=function() field.setText(numFmt(defaultVal)) end
  track(row,labelText.." "..tostring(defaultVal)); return field
end

local function createTable()
  local tableBox=J.LinearLayout(activity); tableBox.setOrientation(J.LinearLayout.VERTICAL); tableBox.setBackgroundColor(J.Color.parseColor("#0A0A14"))
  local header=J.LinearLayout(activity); header.setOrientation(J.LinearLayout.HORIZONTAL); header.setBackgroundColor(UI.theme.sidebar); header.setPadding(dp(4),dp(4),dp(4),dp(4))
  local titles={"Field","Value 1","Value 2","Value 3","Reset"}
  local widths={dp(180),dp(90),dp(90),dp(90),dp(55)}
  for k,t in ipairs(titles) do
    local h=J.TextView(activity); h.setText(t); h.setTextColor(UI.theme.gray); h.setTextSize(1,12); h.setTypeface(J.Typeface and J.Typeface.DEFAULT_BOLD or nil); header.addView(h,lp(widths[k],dp(24)))
  end
  tableBox.addView(header,lp(MATCH_PARENT,WRAP_CONTENT))

  local rows={
    {"AnimSuspensionFrontX","1.000","2.000","0.500"},
    {"AnimSuspensionRearY","2.000","2.400","1.500"},
    {"CenterOfMassOffset","0.000","0.000","0.000"},
    {"ClampWheelVelocity","45.000","",""},
    {"DragInputAerodynamics","2.000","3.900","0.900"},
    {"TireGripFront","1.800","2.500","0.800"},
    {"TireGripRear","1.800","2.500","0.800"},
    {"DownforceMultiplier","1.200","2.000","0.500"},
    {"GravityScale","-9.820","",""},
    {"SuspensionStiffness","40.000","80.000","20.000"},
    {"EngineTorqueCurve","2.000","4.000","0.900"},
    {"BoostActivationThreshold","0.000","0.000","0.000"},
  }

  for _,data in ipairs(rows) do
    local name,a,b,c=data[1],data[2],data[3],data[4]
    local originals={a,b,c}
    local row=J.LinearLayout(activity); row.setOrientation(J.LinearLayout.HORIZONTAL); row.setPadding(dp(4),dp(2),dp(4),dp(2)); row.setBackgroundColor(UI.theme.bg)
    local nameView=J.TextView(activity); nameView.setText(name); nameView.setTextColor(UI.theme.text); nameView.setTextSize(1,12); row.addView(nameView,lp(widths[1],dp(24)))
    local fields={}
    local function resetThis()
      for i=1,3 do fields[i].setText(originals[i] or "") end
    end
    for col=1,3 do
      fields[col]=inputField(row,originals[col] or "",widths[col+1],originals[col] ~= "" )
      local p=J.LLParams(widths[col+1],dp(24)); row.removeViewAt(row.getChildCount()-1); row.addView(fields[col],p)
    end
    local resetBtn=makeButton(row,"R",resetThis,UI.theme.btn,widths[5]); resetBtn.setMinWidth(0); resetBtn.setTextSize(1,12)
    tableBox.addView(row,lp(MATCH_PARENT,dp(30)))
    resetters[#resetters+1]=resetThis
    track(row,name.." "..a.." "..b.." "..c)
    configEntries[#configEntries+1]={key=name,fields=fields}
  end
  return tableBox
end

local function filterRows(query)
  local q=lower(query or ""); if q:match("^%s*$") then q="" end
  for _,item in ipairs(searchables) do
    local match=q=="" or string.find(item.label,q,1,true)
    item.view.setVisibility(match and J.View.VISIBLE or J.View.GONE)
  end
end

local function saveConfig()
  local out={"-- Generated by MorganMod", "return {"}
  local function luaKey(k) return string.format("[%q]",tostring(k)) end
  local function addNum(key,value)
    local n=tonumber(tostring(value or ""):gsub(",","."))
    if n then out[#out+1]="    "..luaKey(key).." = "..n.."," end
  end
  for _,entry in ipairs(configEntries) do
    for i,field in ipairs(entry.fields) do addNum(entry.key..".value"..i,fieldText(field)) end
  end
  out[#out+1]="}"
  local text=table.concat(out,"\n")
  local path=activity.getCacheDir().getAbsolutePath().."/hcr2_config.lua"
  local writer=luajava.newInstance("java.io.FileWriter",path); writer.write(text); writer.close()
  safeToast("Saved:\n"..path)
end

local function generatedPGLogoBitmap()
  local ok,bmp=pcall(function()
    local bitmap=J.Bitmap.createBitmap(128,128,J.Bitmap.Config.ARGB_8888); local canvas=J.Canvas(bitmap)
    local bg=J.Paint(); bg.setAntiAlias(true); bg.setColor(J.Color.parseColor("#0A0A14")); canvas.drawCircle(64,64,60,bg)
    local ring=J.Paint(); ring.setAntiAlias(true); ring.setStyle(J.Paint.Style.STROKE); ring.setStrokeWidth(4); ring.setColor(J.Color.parseColor("#6688FF")); canvas.drawCircle(64,64,56,ring)
    local fg=J.Paint(); fg.setAntiAlias(true); fg.setColor(J.Color.WHITE); fg.setTextSize(42); pcall(function() fg.setTextAlign(J.Paint.Align.CENTER) end); canvas.drawText("PG",64,76,fg); return bitmap
  end); if ok then return bmp end; return nil
end

local function makeLogoBitmap()
  local ok,bmp=pcall(function()
    local Base64=luajava.bindClass("android.util.Base64")
    local BitmapFactory=luajava.bindClass("android.graphics.BitmapFactory")
    local bytes=Base64.decode(MORGANMOD_LOGO_B64,0)
    local decoded=BitmapFactory.decodeByteArray(bytes,0,bytes.length)
    if decoded then return decoded end
    return nil
  end)
  if ok and bmp then return bmp end
  return generatedPGLogoBitmap()
end

local function callFeature(title,key)
  local ok,err=pcall(function()
    if key then
      local success,msg=applyOne(key); safeToast(title.."\n\n"..tostring(msg or (success and "OK" or "Error")))
    else
      local success,msg=applyAll(); safeToast(title.."\n\n"..tostring(msg or (success and "OK" or "Error")))
    end
  end); if not ok then safeToast(title.."\n\nInternal error:\n"..tostring(err)) end
end

-- WINDOW -------------------------------------------------------

local wm=activity.getSystemService(J.Context.WINDOW_SERVICE)
local layoutType=(J.Build.VERSION.SDK_INT>=26) and J.WMParams.TYPE_APPLICATION_OVERLAY or J.WMParams.TYPE_PHONE

local root=J.LinearLayout(activity); root.setOrientation(J.LinearLayout.VERTICAL); root.setBackgroundColor(UI.theme.border); root.setPadding(1,1,1,1)
local inner=J.LinearLayout(activity); inner.setOrientation(J.LinearLayout.VERTICAL); inner.setBackgroundColor(UI.theme.bg); inner.setPadding(0,0,0,0); root.addView(inner,lp(MATCH_PARENT,MATCH_PARENT,1.0))

local rootParams=J.WMParams(dp(950),dp(820),layoutType,J.WMParams.FLAG_NOT_FOCUSABLE,-3); rootParams.gravity=J.Gravity.CENTER
local normalWidth,normalHeight=dp(950),dp(820)
local fullscreen=false

local bubble=J.TextView(activity); bubble.setText(MOD_NAME.."\n"..MOD_VERSION.."\n"..detectArchitecture()); bubble.setGravity(J.Gravity.CENTER); bubble.setTextColor(UI.theme.text); bubble.setTextSize(1,12); bubble.setBackgroundColor(UI.theme.header); bubble.setPadding(dp(6),dp(4),dp(6),dp(4)); bubble.setSingleLine(false)
local bubbleParams=J.WMParams(dp(180),dp(62),layoutType,J.WMParams.FLAG_NOT_FOCUSABLE,-3); bubbleParams.gravity=J.Gravity.TOP+J.Gravity.LEFT; bubbleParams.x=dp(12); bubbleParams.y=dp(90)

local rootAttached=false; local bubbleAttached=false

local function hideMenu()
  if rootAttached then pcall(function() wm.removeView(root) end); rootAttached=false end
  if not bubbleAttached then local ok=pcall(function() wm.addView(bubble,bubbleParams) end); bubbleAttached=ok end
end

local function showMenu()
  if bubbleAttached then pcall(function() wm.removeView(bubble) end); bubbleAttached=false end
  if not rootAttached then local ok=pcall(function() wm.addView(root,rootParams) end); rootAttached=ok end
end

local function closeMenu()
  if rootAttached then pcall(function() wm.removeView(root) end); rootAttached=false end
  if bubbleAttached then pcall(function() wm.removeView(bubble) end); bubbleAttached=false end
end

local confirmDialog = nil
local CLOSE_PREFS = "morganmod"
local CLOSE_PREF_KEY = "close_confirm_do_not_show"

local function closeConfirmationDisabled()
  local ok, value = pcall(function()
    local prefs = activity.getSharedPreferences(CLOSE_PREFS, 0)
    return prefs.getBoolean(CLOSE_PREF_KEY, false)
  end)
  return ok and value == true or false
end

local function setCloseConfirmationDisabled(disabled)
  pcall(function()
    local prefs = activity.getSharedPreferences(CLOSE_PREFS, 0)
    local editor = prefs.edit()
    editor.putBoolean(CLOSE_PREF_KEY, disabled == true)
    pcall(function() editor.apply() end)
    pcall(function() editor.commit() end)
  end)
end

local function stopScriptConfirmed()
  if confirmDialog then pcall(function() confirmDialog.dismiss() end); confirmDialog=nil end
  pcall(closeMenu)
  os.exit()
end

local function dialogButton(label, onClick, accent)
  local b=J.Button(activity)
  b.setText(label); b.setAllCaps(false); b.setTextSize(1,14); b.setMinWidth(0); b.setPadding(dp(10),dp(4),dp(10),dp(4))
  local bg=accent or UI.theme.btn
  local fg=UI.theme.bg
  if bg==UI.theme.btn then fg=UI.theme.accent end
  pcall(function() b.setTextColor(fg) end); pcall(function() b.setBackgroundColor(bg) end)
  b.setOnClickListener(clickProxy(onClick))
  return b
end

local function showCloseConfirmation()
  if confirmDialog then pcall(function() confirmDialog.dismiss() end); confirmDialog=nil end

  local border=J.LinearLayout(activity); border.setOrientation(J.LinearLayout.VERTICAL); border.setBackgroundColor(UI.theme.border); border.setPadding(1,1,1,1)
  local card=J.LinearLayout(activity); card.setOrientation(J.LinearLayout.VERTICAL); card.setBackgroundColor(UI.theme.bg); card.setPadding(dp(18),dp(16),dp(18),dp(16)); border.addView(card,lp(MATCH_PARENT,WRAP_CONTENT,1.0))

  local titleView=J.TextView(activity); titleView.setText("Are you sure you want to close this script?"); titleView.setTextColor(UI.theme.accent); titleView.setTextSize(1,16); titleView.setTypeface(J.Typeface and J.Typeface.DEFAULT_BOLD or nil); titleView.setPadding(0,0,0,dp(10)); card.addView(titleView,lp(MATCH_PARENT,WRAP_CONTENT))

  local subtitle=J.TextView(activity); subtitle.setText(MOD_NAME.." "..MOD_VERSION.." - Only devs - "..detectArchitecture()); subtitle.setTextColor(UI.theme.gray); subtitle.setTextSize(1,12); card.addView(subtitle,margins(lp(MATCH_PARENT,WRAP_CONTENT),0,0,0,12))

  local doNotShow=J.CheckBox(activity); doNotShow.setText("Do not show this message again"); doNotShow.setTextColor(UI.theme.text); doNotShow.setBackgroundColor(UI.theme.bg); doNotShow.setTextSize(1,14); doNotShow.setChecked(closeConfirmationDisabled()); card.addView(doNotShow,margins(lp(MATCH_PARENT,dp(38)),0,4,0,12))

  local buttons=J.LinearLayout(activity); buttons.setOrientation(J.LinearLayout.HORIZONTAL); buttons.setGravity(J.Gravity.RIGHT); buttons.setBackgroundColor(UI.theme.bg); card.addView(buttons,lp(MATCH_PARENT,WRAP_CONTENT))
  local cancel=dialogButton("Cancel",function() if confirmDialog then pcall(function() confirmDialog.dismiss() end); confirmDialog=nil end end,UI.theme.btn)
  local close=dialogButton("Close script",function()
    local disabled=false; pcall(function() disabled=doNotShow.isChecked()==true end); setCloseConfirmationDisabled(disabled); stopScriptConfirmed()
  end,UI.theme.accent)
  local cancelParams=lp(WRAP_CONTENT,dp(38)); cancelParams.rightMargin=dp(8); buttons.addView(cancel,cancelParams); buttons.addView(close,lp(WRAP_CONTENT,dp(38)))

  confirmDialog=J.Dialog(activity); confirmDialog.setTitle(""); confirmDialog.setCancelable(true); confirmDialog.setCanceledOnTouchOutside(false); confirmDialog.setContentView(border)
  pcall(function() confirmDialog.getWindow().setBackgroundDrawable(nil) end)
  confirmDialog.show()
end

local function requestClose()
  if closeConfirmationDisabled() then stopScriptConfirmed(); return end
  showCloseConfirmation()
end

local function stopScript() requestClose() end

local function reAttachRoot()
  if rootAttached then pcall(function() wm.removeView(root) end); local ok=pcall(function() wm.addView(root,rootParams) end); rootAttached=ok end
end

local function toggleFullscreen()
  fullscreen=not fullscreen
  if fullscreen then rootParams.width=MATCH_PARENT; rootParams.height=MATCH_PARENT; rootParams.gravity=J.Gravity.CENTER
  else rootParams.width=normalWidth; rootParams.height=normalHeight; rootParams.gravity=J.Gravity.CENTER end
  reAttachRoot()
end

-- Top bar
local topBar=J.LinearLayout(activity); topBar.setOrientation(J.LinearLayout.HORIZONTAL); topBar.setBackgroundColor(UI.theme.header); topBar.setPadding(dp(15),dp(10),dp(15),dp(10)); topBar.setGravity(J.Gravity.CENTER_VERTICAL)
local logoView=J.ImageView(activity); pcall(function() local bmp=makeLogoBitmap(); if bmp then logoView.setImageBitmap(bmp) end; logoView.setScaleType(J.ImageView.ScaleType.FIT_CENTER) end); topBar.addView(logoView,lp(dp(34),dp(34)))
local titleBox=J.LinearLayout(activity); titleBox.setOrientation(J.LinearLayout.VERTICAL); titleBox.setPadding(dp(8),0,dp(8),0)
local title=J.TextView(activity); title.setText(MOD_NAME.." "..MOD_VERSION); title.setTextColor(UI.theme.text); title.setTextSize(1,14); title.setTypeface(J.Typeface and J.Typeface.DEFAULT_BOLD or nil); titleBox.addView(title,lp(WRAP_CONTENT,WRAP_CONTENT))
local subtitle=J.TextView(activity); subtitle.setText(ONLY_DEVS.." - Platform: "..detectArchitecture()); subtitle.setTextColor(UI.theme.text); subtitle.setTextSize(1,12); titleBox.addView(subtitle,lp(WRAP_CONTENT,WRAP_CONTENT))
topBar.addView(titleBox,lp(0,WRAP_CONTENT,1.0))
local keyToggle=J.TextView(activity); keyToggle.setText("[Key Toggle: F1]"); keyToggle.setTextColor(UI.theme.gray); keyToggle.setTextSize(1,13); topBar.addView(keyToggle,lp(WRAP_CONTENT,WRAP_CONTENT))
local function windowButton(label,fn,w)
  local b=J.Button(activity); b.setText(label); b.setAllCaps(false); b.setTextColor(UI.theme.text); b.setBackgroundColor(UI.theme.btn); b.setMinWidth(0); b.setPadding(0,0,0,0); b.setOnClickListener(clickProxy(fn)); topBar.addView(b,lp(w or dp(34),dp(34))); return b
end
windowButton("-",hideMenu,dp(34)); local fullBtn=windowButton("[ ]",toggleFullscreen,dp(34)); windowButton("X",requestClose,dp(34))
inner.addView(topBar,lp(MATCH_PARENT,WRAP_CONTENT))

-- content + sidebar
local contentRow=J.LinearLayout(activity); contentRow.setOrientation(J.LinearLayout.HORIZONTAL); inner.addView(contentRow,lp(MATCH_PARENT,0,1.0))
local sidebar=J.LinearLayout(activity); sidebar.setOrientation(J.LinearLayout.VERTICAL); sidebar.setBackgroundColor(UI.theme.sidebar); sidebar.setPadding(0,0,0,0); contentRow.addView(sidebar,lp(dp(170),MATCH_PARENT))
local scroll=J.ScrollView(activity); local content=J.LinearLayout(activity); content.setOrientation(J.LinearLayout.VERTICAL); content.setBackgroundColor(UI.theme.bg); content.setPadding(dp(20),dp(15),dp(20),dp(15)); scroll.addView(content,lp(MATCH_PARENT,WRAP_CONTENT)); contentRow.addView(scroll,lp(0,MATCH_PARENT,1.0))

local currentTab="Vehicles"
local sidebarButtons={}
local TABS={"Toggles","Vehicles","Physics","Player","Spawn","Global","Coins/Gems","Tuning","Missions","Time","Teleport"}

local function renderContent() end -- forward

for _,tab in ipairs(TABS) do
  local b=J.Button(activity); b.setText(tab); b.setAllCaps(false); b.setTextSize(1,13); b.setMinWidth(0); b.setPadding(0,0,0,0); pcall(function() if b.setFocusPainted then b.setFocusPainted(false) end end)
  local selected=tab=="Vehicles"
  b.setBackgroundColor(selected and J.Color.parseColor("#242838") or UI.theme.sidebar); pcall(function() b.setTextColor(selected and UI.theme.text or UI.theme.gray) end)
  b.setOnClickListener(clickProxy(function()
    currentTab=tab
    for name,btn in pairs(sidebarButtons) do local sel=name==tab; btn.setBackgroundColor(sel and J.Color.parseColor("#242838") or UI.theme.sidebar); pcall(function() btn.setTextColor(sel and UI.theme.text or UI.theme.gray) end); pcall(function() if btn.setBorderPainted then btn.setBorderPainted(sel) end end) end
    renderContent()
  end))
  local p=lp(MATCH_PARENT,dp(38)); sidebar.addView(b,p); sidebarButtons[tab]=b
end

local sidebarSpacer=J.View(activity); sidebar.addView(sidebarSpacer,lp(MATCH_PARENT,0,1.0))
local scaleLbl=J.TextView(activity); scaleLbl.setText("Scale: 1.7x"); scaleLbl.setTextColor(UI.theme.gray); scaleLbl.setTextSize(1,12); scaleLbl.setGravity(J.Gravity.CENTER); sidebar.addView(scaleLbl,lp(MATCH_PARENT,WRAP_CONTENT))
local scaleSlider=J.SeekBar(activity); scaleSlider.setMax(15); scaleSlider.setProgress(7); scaleSlider.setOnSeekBarChangeListener(luajava.createProxy(J.OnSeek,{ onProgressChanged=function(view,progress,fromUser) local v=(10+progress)/10; scaleLbl.setText("Scale: "..numFmt(v).."x"); root.setScaleX(v); root.setScaleY(v) end, onStartTrackingTouch=function(view) end, onStopTrackingTouch=function(view) end })); sidebar.addView(scaleSlider,lp(dp(140),dp(25)))
local freezeBtn=makeButton(sidebar,"Freeze game in menu",function() safeToast("Freeze requested. No verified native Freeze hook in MorganMod.") end,UI.theme.btn,dp(155)); freezeBtn.setTextSize(1,12)
local saveBtn=makeButton(sidebar,"Save Config",saveConfig,UI.theme.btn,dp(155)); saveBtn.setTextSize(1,12)

local function clearContent()
  local n=content.getChildCount(); for k=n-1,0,-1 do content.removeViewAt(k) end
  -- reset search tracking rebuilt by renderers
  searchables={}; resetters={}; configEntries={}
end

local function renderVehicles()
  section(content,"GLOBAL VEHICLE PHYSICS")
  createSimpleRow(content,"Vehicle Gravity","-9.81")
  createSimpleRow(content,"Engine Power Multiplier","2.50")
  createSimpleRow(content,"Max Ground Speed","250.00")

  section(content,"HCR2 PHYSICS ENGINE")
  createStepperRow(content,"Traction Control",1500.0,50.0)
  createStepperRow(content,"Air Control Pitch Speed",350.0,25.0)

  section(content,"TURBO / BOOST SETTINGS")
  createStepperRow(content,"Nitro Boost Multiplier [ ? ]",1.50,0.25)
  local infFuel=J.CheckBox(activity); infFuel.setText("Infinite Fuel / Fuel Lock [ ? ]"); infFuel.setTextColor(UI.theme.text); infFuel.setBackgroundColor(UI.theme.bg); infFuel.setChecked(true); infFuel.setTextSize(1,13); content.addView(infFuel,margins(lp(MATCH_PARENT,dp(32)),0,6,0,4)); track(infFuel,"Infinite Fuel Fuel Lock")

  local warning=J.TextView(activity); warning.setText("[!] Fire boost in-game to capture engine defaults and unlock live property\ntuning."); warning.setTextColor(UI.theme.orange); warning.setTextSize(1,12); content.addView(warning,margins(lp(MATCH_PARENT,WRAP_CONTENT),0,10,0,10)); track(warning,"Fire boost in-game capture engine defaults unlock live property tuning")

  section(content,"ADVANCED VEHICLE SETTINGS")
  local searchPanel=J.LinearLayout(activity); searchPanel.setOrientation(J.LinearLayout.HORIZONTAL); searchPanel.setBackgroundColor(UI.theme.bg); searchPanel.setPadding(0,0,0,0); content.addView(searchPanel,lp(MATCH_PARENT,dp(30)))
  local search=J.EditText(activity); search.setHint("Search fields"); search.setSingleLine(true); search.setTextColor(UI.theme.text); search.setHintTextColor(UI.theme.gray); search.setBackgroundColor(UI.theme.input); search.setPadding(dp(8),dp(4),dp(8),dp(4)); searchPanel.addView(search,lp(0,dp(30),1.0))
  local resetAll=makeButton(searchPanel,"Reset All",function()
    for _,fn in ipairs(resetters) do pcall(fn) end; filterRows(fieldText(search))
  end,UI.theme.btn,dp(90)); resetAll.setTextSize(1,12)
  search.addTextChangedListener(luajava.createProxy(J.TextWatcher,{ beforeTextChanged=function(...) end, onTextChanged=function(...) end, afterTextChanged=function(editable) filterRows(fieldText(search)) end }))

  content.addView(J.View(activity),lp(MATCH_PARENT,dp(10)))
  content.addView(createTable(),lp(MATCH_PARENT,WRAP_CONTENT))
end

local function renderSimpleTab()
  local arch=detectArchitecture()
  section(content,string.upper(currentTab))
  makeLabel(content,MOD_NAME.." "..MOD_VERSION.." - Only devs - "..arch,UI.theme.text)
  if currentTab=="Toggles" then
    makeButton(content,"Unlock Everything",function() callFeature("Unlock Everything") end,UI.theme.accent)
  elseif currentTab=="Vehicles" then renderVehicles()
  else
    local keyMap={Tuning="parts",Missions="maps",Teleport="maps",Player="skins",Spawn="vehicles",Global="paints",["Coins/Gems"]="paints",Physics="vehicles",Time="maps"}
    local key=keyMap[currentTab]
    if key then makeButton(content,currentTab,function() callFeature(currentTab,key) end,UI.theme.accent) end
  end
end

function renderContent()
  clearContent()
  if currentTab=="Vehicles" then renderVehicles() else renderSimpleTab() end
end

-- extra MorganMod section available before tabs? Add Unlock + restore into Toggles rendering if selected.
local originalRenderContent=renderContent
function renderContent()
  clearContent()
  if currentTab=="Vehicles" then renderVehicles()
  elseif currentTab=="Toggles" then
    section(content,"MORGANMOD")
    makeButton(content,"Unlock Everything",function() callFeature("Unlock Everything") end,UI.theme.accent)
    makeButton(content,"Vehicles",function() callFeature("Vehicles","vehicles") end,UI.theme.btn)
    makeButton(content,"Characters / Skins",function() callFeature("Characters","skins") end,UI.theme.btn)
    makeButton(content,"Emotes",function() callFeature("Emotes","anims") end,UI.theme.btn)
    makeButton(content,"Paints",function() callFeature("Paints","paints") end,UI.theme.btn)
    makeButton(content,"Wheels / Tires",function() callFeature("Wheels","wheels") end,UI.theme.btn)
    makeButton(content,"Tuning Parts +666",function() callFeature("Tuning Parts","parts") end,UI.theme.btn)
    makeButton(content,"Name Styles",function() callFeature("Styles","styles") end,UI.theme.btn)
    makeButton(content,"Maps",function() callFeature("Maps","maps") end,UI.theme.btn)
    makeButton(content,"Themes",function() callFeature("Themes","themes") end,UI.theme.btn)
    section(content,"SYSTEM")
    makeButton(content,"Report",function() local ok,err=pcall(function() safeToast(report()) end); if not ok then safeToast(err) end end,UI.theme.btn)
    makeButton(content,"Restore All",function() local ok,err=pcall(function() restoreAll(); safeToast("Restored.") end); if not ok then safeToast(err) end end,UI.theme.btn)
  else renderSimpleTab() end
end

bubble.setOnClickListener(clickProxy(showMenu))
renderContent()

gg.setVisible(false)
runUI(function()
  showMenu()
  playStartupSound()
  toast("MorganMod v1.0.0 indev ready")
end)
