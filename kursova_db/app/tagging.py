import re

TAGS = [

    ("GTA 6", "game", r"GTA|Grand Theft"), ("Minecraft", "game", r"Minecraft"),
    ("Counter-Strike 2", "game", r"CS2|Counter-Strike|Cobblestone|Dust 2"), ("Dota 2", "game", r"Dota"),
    ("The Witcher", "game", r"Witcher|Відьмак|Ґеральт|CD Projekt|CDPR"), ("Hollow Knight", "game", r"Silksong|Hollow Knight"),
    ("Fable", "game", r"Fable"), ("Resident Evil", "game", r"Resident Evil"), ("Half-Life", "game", r"Half-Life"),
    ("League of Legends", "game", r"League of Legends"), ("Red Dead Redemption", "game", r"Red Dead"),
    ("Dark Souls", "game", r"Dark Souls"), ("Metro", "game", r"\bMETRO\b"), ("World of Warcraft", "game", r"\bWoW\b|World of Warcraft"),
    ("Cyberpunk 2077", "game", r"Cyberpunk"), ("Elden Ring", "game", r"Elden Ring"), ("Baldur's Gate", "game", r"Baldur"),
    ("S.T.A.L.K.E.R.", "game", r"S\.T\.A\.L\.K\.E\.R|STALKER|Сталкер"), ("Fortnite", "game", r"Fortnite"),
    ("Call of Duty", "game", r"Call of Duty|\bCoD\b"), ("Battlefield", "game", r"Battlefield"), ("Zelda", "game", r"Zelda"),
    ("Pokémon", "game", r"Pok[eé]mon|Покемон"), ("Diablo", "game", r"Diablo"), ("Palworld", "game", r"Palworld"),
    ("Fallout", "game", r"Fallout"), ("The Elder Scrolls", "game", r"Elder Scrolls|Skyrim|Oblivion"), ("Starfield", "game", r"Starfield"),
    ("Marvel", "game", r"Marvel"), ("Assassin's Creed", "game", r"Assassin"), ("Hades", "game", r"\bHades\b"),
    ("Helldivers", "game", r"Helldivers"), ("Valorant", "game", r"Valorant"), ("Overwatch", "game", r"Overwatch"),

    ("Rockstar Games", "company", r"Rockstar"), ("Take-Two", "company", r"Take-Two|Зельник"), ("Valve", "company", r"Valve|Steam"),
    ("Sony", "company", r"Sony|PlayStation|PS5|PS4"), ("Microsoft", "company", r"Microsoft|Xbox"),
    ("Nintendo", "company", r"Nintendo|Switch"), ("Capcom", "company", r"Capcom"), ("Ubisoft", "company", r"Ubisoft"),
    ("Nvidia", "company", r"Nvidia"), ("Mojang", "company", r"Mojang|Minecraft"),
    ("EA", "company", r"\bEA\b|Electronic Arts"), ("Epic Games", "company", r"Epic Games|Epic Store|EGS"), ("Bethesda", "company", r"Bethesda"),
    ("Blizzard", "company", r"Blizzard"), ("Activision", "company", r"Activision"), ("GSC Game World", "company", r"GSC"),
    ("Square Enix", "company", r"Square Enix"), ("FromSoftware", "company", r"FromSoftware"), ("Larian", "company", r"Larian"),
    ("CD Projekt", "company", r"CD Projekt|CDPR"), ("AMD", "company", r"\bAMD\b|Radeon|Ryzen"),

    ("PC", "platform", r"\bПК\b|Steam|\bPC\b"), ("PlayStation 5", "platform", r"PS5|PlayStation 5"),
    ("Xbox Series", "platform", r"Xbox"), ("Nintendo Switch", "platform", r"Switch"), ("Android", "platform", r"Android"),
    ("iOS", "platform", r"\biOS\b|iPhone"), ("Steam Deck", "platform", r"Steam Deck"), ("VR", "platform", r"\bVR\b|Quest|Vision Pro"),

    ("Реліз", "topic", r"реліз|вийшл|вийде|вихід|вийшов|з'явил|з’явил"), ("Знижки", "topic", r"знижк|розпродаж|Black Friday|Чорн"),
    ("Витоки", "topic", r"витік|злив|сплив|інсайд"), ("Кіберспорт", "topic", r"турнір|CS2|NAVI|PGL|Major|чемпіонат|кіберспорт"),
    ("Україна", "topic", r"україн|Київ|Львів|ЗСУ"), ("ШІ", "topic", r"\bШІ\b|нейромереж|штучн\w+ інтелект|\bAI\b"),
    ("Безкоштовно", "topic", r"безкоштов|безплатн|роздають|роздаватимуть|free"), ("Продажі", "topic", r"продаж|тираж|копій"),
    ("Трейлер", "topic", r"трейлер|тизер|trailer"), ("Оновлення", "topic", r"патч|оновлен|апдейт|update"),
    ("Анонс", "topic", r"анонс|оголос|представил"), ("Перенесення", "topic", r"перенес|відклал|затрим"),
    ("Кіно та серіали", "topic", r"фільм|серіал|кіно|екранізац"),
]
_COMPILED = [(n, tp, re.compile(rx, re.I)) for n, tp, rx in TAGS]


def tags_for(text):
    return [n for n, _, rx in _COMPILED if rx.search(text or "")]
