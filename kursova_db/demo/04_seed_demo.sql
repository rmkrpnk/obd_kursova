SET client_min_messages = warning;
BEGIN;
INSERT INTO admin_user (telegram_id, name, role) VALUES (100000001, 'Власник (demo)', 'owner'), (100000002, 'Редактор (demo)', 'editor');

INSERT INTO tag (tag_id, name, tag_type) VALUES
  (1, 'GTA 6', 'game'),
  (2, 'Minecraft', 'game'),
  (3, 'Counter-Strike 2', 'game'),
  (4, 'Dota 2', 'game'),
  (5, 'The Witcher', 'game'),
  (6, 'Hollow Knight', 'game'),
  (7, 'Fable', 'game'),
  (8, 'Resident Evil', 'game'),
  (9, 'Half-Life', 'game'),
  (10, 'League of Legends', 'game'),
  (11, 'Red Dead Redemption', 'game'),
  (12, 'Dark Souls', 'game'),
  (13, 'Metro', 'game'),
  (14, 'World of Warcraft', 'game'),
  (15, 'Rockstar Games', 'company'),
  (16, 'Take-Two', 'company'),
  (17, 'Valve', 'company'),
  (18, 'Sony', 'company'),
  (19, 'Microsoft', 'company'),
  (20, 'Nintendo', 'company'),
  (21, 'Capcom', 'company'),
  (22, 'Ubisoft', 'company'),
  (23, 'Nvidia', 'company'),
  (24, 'Mojang', 'company'),
  (25, 'PC', 'platform'),
  (26, 'PlayStation 5', 'platform'),
  (27, 'Xbox Series', 'platform'),
  (28, 'Nintendo Switch', 'platform'),
  (29, 'Android', 'platform'),
  (30, 'Реліз', 'topic'),
  (31, 'Знижки', 'topic'),
  (32, 'Витоки', 'topic'),
  (33, 'Кіберспорт', 'topic'),
  (34, 'Україна', 'topic'),
  (35, 'ШІ', 'topic'),
  (36, 'Безкоштовно', 'topic'),
  (37, 'Продажі', 'topic');

INSERT INTO article (article_id, source_id, url_norm, title, content, image_url, published_at, fetched_at, status, buzz, viral_score) VALUES
  (1, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/eac11fbd74', '🤖 ШІ зібрав новий шутер за вісім годин', '🤖 ШІ зібрав новий шутер за вісім годин

Нейромережа самостійно створила графіку, звук, інтерфейс та геймплей моделі Fable 5.2. На це витратили $550 і вісім годин роботи без будь-яких правок від людини.', 'https://t.me/img/eac11fbd74.jpg', '2026-11-10 05:34:00+02', '2026-11-10 07:29:00+02', 'published', 4, 8),
  (2, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/19e9f7d199', '🐛 Новий контент для Hollow Knight: Silksong', '🐛 Новий контент для Hollow Knight: Silksong

Team Cherry підтвердила, що додатковий контент до гри буде повністю безкоштовним. У нових локаціях гравців чекатимуть додаткові здібності та незвідані супротивники.

Реліз доповнення Sea of Sorrow відклали на 2027 рік.', 'https://www.dexerto.com/img/19e9f7d199.jpg', '2026-11-10 04:25:00+02', '2026-11-10 08:40:00+02', 'published', 1, 4),
  (3, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/57aef4d042', '🎮 Ocarina of Time запустили на емуляторі Lichii', '🎮 Ocarina of Time запустили на емуляторі Lichii

Гра працює у пристойній якості, хоч поки й не видає стабільних 60 FPS. Зате мультиплеєр уже доступний, а сам проєкт активно перекладають українською.', 'https://itc.ua/img/57aef4d042.jpg', '2026-11-10 05:17:00+02', '2026-11-10 10:48:00+02', 'published', 1, 6),
  (4, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/1db47f8f6a', '🎁 Дарувати цифрові ігри на Nintendo Switch', '🎁 Дарувати цифрові ігри на Nintendo Switch

Оновлення 23.5.0 додало підтримку дарування товарів у Nintendo eShop для членів сімейної групи до восьми людей. Функція запрацює після патчу 17 листопада, але аккаунти під наглядом відправляти подарунки не зможуть.', 'https://www.destructoid.com/img/1db47f8f6a.jpg', '2026-11-10 10:56:00+02', '2026-11-10 12:37:00+02', 'published', 2, 6),
  (5, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/e12b84b30e', 'Команди на PGL Cluj-Napoca 🇷🇴', 'Команди на PGL Cluj-Napoca 🇷🇴

Став відомий список колективів, що зіграють на майбутньому турнірі. Серед них опинилися NAVI, FUT та G2.', 'https://www.vg247.com/img/e12b84b30e.jpg', '2026-11-10 07:35:00+02', '2026-11-10 14:02:00+02', 'published', 1, 7),
  (6, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/5e49518531', 'Роздають ключі до Moonbow Idle 🌙', 'Роздають ключі до Moonbow Idle 🌙

Українська піксельна гра вийшла в Steam. Це рольовий інкрементальний автобатлер, де лучниця в червоному каптурі йде крізь орди монстрів.

У грі є понад двадцять босів, стільки ж компаньйонів і нескінченний режим з мутаціями. Безплатна демоверсія теж доступна.', 'https://itc.ua/img/5e49518531.jpg', '2026-11-10 07:50:00+02', '2026-11-10 14:47:00+02', 'published', 4, 6),
  (7, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/75a7a7d868', '🎮 GTA VI працюватиме в 30 кадрів', '🎮 GTA VI працюватиме в 30 кадрів

Гра видаватиме таку частоту на всіх платформах. Власники PlayStation 5 Pro отримають лише технологію масштабування та трасування променів для тіней.

Найдорожче слайд-шоу в історії', 'https://dotesports.com/img/75a7a7d868.jpg', '2026-11-10 12:35:00+02', '2026-11-10 16:34:00+02', 'published', 5, 10),
  (8, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/a7023567c0', '🎬 Новий ролик GTA VI', '🎬 Новий ролик GTA VI

Rockstar Games випустила короткий відеоряд про старт попереднього завантаження гри для PS5 та Xbox Series X|S. Реліз GTA VI призначено на 19 листопада.', 'https://www.polygon.com/img/a7023567c0.jpg', '2026-11-10 16:27:00+02', '2026-11-10 18:41:00+02', 'published', 4, 7),
  (9, (SELECT source_id FROM source WHERE code = 'windowscentral'), 'https://www.windowscentral.com/news/398ab2afe6', '30 fps на всіх платформах отримає GTA 6 🖥️', '30 fps на всіх платформах отримає GTA 6 🖥️

Розробники ціляться саме в такий показник частоти кадрів. На PS5 Pro гра видасть кращу чіткість завдяки PSSR, а ексклюзивом для цієї консолі стануть тіні з трасуванням променів. Також заявлені 3D-звук і тактильна віддача на PS5, а власники старих консолей зможуть грати через Xbox Cloud Gaming.

Консолі попереднього покоління тепер тягнуть сучасні ігри виключно через хмари.', 'https://www.windowscentral.com/img/398ab2afe6.jpg', '2026-11-10 13:17:00+02', '2026-11-10 20:18:00+02', 'published', 5, 6),
  (10, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/cfa89aeab1', '🕹️ Новий проєкт Mega Man Legends сплив у мережі', '🕹️ Новий проєкт Mega Man Legends сплив у мережі

У мережі з''явилися нові знахідки щодо серії Mega Man на тлі підготовки Capcom до сорокової річниці франшизи наступного року. Наразі офіційна мета проєкту залишається невідомою.', 'https://t.me/img/cfa89aeab1.jpg', '2026-11-11 07:03:00+02', '2026-11-11 07:46:00+02', 'published', 1, 8),
  (11, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/ef55072bed', '📊 Продажі Red Dead Redemption 2', '📊 Продажі Red Dead Redemption 2

Тираж вестерну перевищив 89 мільйонів копій, а за останній квартал гра додала ще два мільйони. Водночас показники GTA 5 наблизилися до 235 мільйонів. Загалом обидві франшизи подолали позначки у 118 та 480 мільйонів проданих копій.', 'https://ugames.org/img/ef55072bed.jpg', '2026-11-11 00:43:00+02', '2026-11-11 09:10:00+02', 'published', 2, 10),
  (12, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/8c1bad58fa', '🚗 GTA 6 можна буде запустити на Xbox One', '🚗 GTA 6 можна буде запустити на Xbox One

Гру дозволять грати на консолі минулого покоління через сервіс Xbox Cloud Gaming. Також обіцяють підтримку Remote Play для трансляції з Xbox на ПК чи інші пристрої.

Старенька коробка ще знадобиться.', 'https://itc.ua/img/8c1bad58fa.jpg', '2026-11-11 01:51:00+02', '2026-11-11 10:48:00+02', 'published', 3, 5),
  (13, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/f99c4417b5', '💰 Передпродажі GTA 6 перевершують очікування Take-Two', '💰 Передпродажі GTA 6 перевершують очікування Take-Two

Штраус Зельник заявив про шалений попит на гру. За оцінками Sensor Tower, продано вже 9,69 млн копій на $942 млн, з яких 75% припадає на PlayStation 5. Офіційні результати покажуть після релізу 19 листопада.', 'https://t.me/img/f99c4417b5.jpg', '2026-11-11 06:24:00+02', '2026-11-11 12:53:00+02', 'published', 3, 9),
  (14, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/1534ed3c02', 'Матч NBA перетворять на Вайс-Сіті на честь релізу GTA VI', 'Матч NBA перетворять на Вайс-Сіті на честь релізу GTA VI

Rockstar Games разом із баскетбольним клубом «Маямі Гіт» та NBA підготували колаборацію до виходу Grand Theft Auto VI. Гра проти «Мілуокі Бакс» стане спеціальною подією під назвою «Ніч у VICE CITY». Домашню арену «Касея-центр» на певний час повністю стилізують під атмосферу легендарного міста.', 'https://www.rockpapershotgun.com/img/1534ed3c02.jpg', '2026-11-11 11:32:00+02', '2026-11-11 15:05:00+02', 'published', 3, 8),
  (15, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/89c7cd7b61', '⏳ На GTA 7 чекатимемо не 13 років', '⏳ На GTA 7 чекатимемо не 13 років

Понад 10 років чекати наступну частину після релізу GTA 6 не доведеться. Генеральний директор Take-Two Interactive Штраус Зельник натякнув на зміну темпів розробки головних франшиз. Протягом наступного десятиліття компанія може суттєво пришвидшити випуск нових ігор.', 'https://www.pushsquare.com/img/89c7cd7b61.jpg', '2026-11-11 16:27:00+02', '2026-11-11 16:42:00+02', 'published', 3, 8),
  (16, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/799cd4b810', '🎁 Garry’s Mod 2 роздаватимуть безплатно', '🎁 Garry’s Mod 2 роздаватимуть безплатно

Платформа s&box переходить на модель free-to-play уже 10 грудня. Усім покупцям оригінальної гри автори обіцяють унікальні предмети в інвентар Steam як компенсацію.', 'https://www.rockpapershotgun.com/img/799cd4b810.jpg', '2026-11-11 15:31:00+02', '2026-11-11 17:55:00+02', 'published', 5, 9),
  (17, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/d7758be9c2', '🎮 Передзавантаження GTA VI обвалило інтернет', '🎮 Передзавантаження GTA VI обвалило інтернет

Провайдер Virgin Media O2 зафіксував найбільший добовий обсяг інтернет-трафіку у Великій Британії за всю історію. Попередній рекорд перевищили на 4%, а пікове навантаження зросло на 3,8%. YouFibre повідомив про перевантаження мережі в Йоркширі через масове завантаження.

Користувачі в Йоркширі відчули сповільнення інтернету через які качають гру.', 'https://feeds.arstechnica.com/img/d7758be9c2.jpg', '2026-11-11 10:42:00+02', '2026-11-11 19:31:00+02', 'published', 4, 10),
  (18, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/01eb23f9a2', '🕹️ METRO 2039 на Games Gathering Kyiv', '🕹️ METRO 2039 на Games Gathering Kyiv

Студія 4A Games привезе ранню версію гри на грудневий фестиваль у Києві. Гості зможуть особисто зіграти в ознайомчу частину постапокаліптичного шутера та відвідати презентацію.', 'https://t.me/img/01eb23f9a2.jpg', '2026-11-11 14:46:00+02', '2026-11-11 20:57:00+02', 'published', 5, 4),
  (19, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/c0da32fb37', '🚀 Intergalactic: The Heretic Prophet вже на фініші у Naughty Dog', '🚀 Intergalactic: The Heretic Prophet вже на фініші у Naughty Dog

Ніл Дракман заявив, що гра перебуває на останньому етапі виробництва. Команда давно хотіла створити sci-fi, чого не робила ще з часів Jak and Daxter. Новий проєкт поєднує фантастику Jak & Daxter, пригоди Uncharted та серйозну драму The Last of Us.', 'https://www.pcgamer.com/img/c0da32fb37.jpg', '2026-11-11 23:34:00+02', '2026-11-12 07:41:00+02', 'published', 2, 10),
  (20, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/9ce20e0a79', '🎮 У Discord з''явиться можливість грати замість друга', '🎮 У Discord з''явиться можливість грати замість друга

Розробники месенджера готують нову функцію Pass the Controller.

Працює це як Remote Play у Steam: один гравець вмикає стрим зі свого ПК, а інший запитує доступ і грає сам. Інструмент зараз у розробці, але реліз обіцяють незабаром.

Тепер складного боса можна просто передати другові.', 'https://playua.net/img/9ce20e0a79.jpg', '2026-11-11 23:56:00+02', '2026-11-12 09:26:00+02', 'published', 1, 5),
  (21, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/3aeb133b55', '🏆 Resident Evil Requiem здобула титул «Гра року» на Golden Joystick Awards 2026', '🏆 Resident Evil Requiem здобула титул «Гра року» на Golden Joystick Awards 2026

Тайтл забрав одразу чотири статуетки, включно з найкращою консольною грою та перемогою Capcom у категорії студії року. У головній номінації хорор випередив Phantom Blade Zero лише на 1%.

ПК-грою року обрали Crimson Desert, а найочікуванішим проєктом — The Witcher 4.

Той самий вирішальний один відсоток.', 'https://insider-gaming.com/img/3aeb133b55.jpg', '2026-11-12 07:23:00+02', '2026-11-12 10:46:00+02', 'published', 2, 9),
  (22, (SELECT source_id FROM source WHERE code = 'vergegames'), 'https://www.theverge.com/news/519e80a26b', '🏆 Steam оновив систему ачівок для всіх', '🏆 Steam оновив систему ачівок для всіх

В Steam вийшла з бети й стала доступною кожному перероблена система досягнень.

Ачівки розділили за категоріями: основна гра, DLC, сезони й персонажі. За закриття окремого набору дають трофей у профіль, а для вітрини перфекціоніста вистачить 100% в одній категорії. Недоступні завдання дозволили відправляти в архів.

Більше ніяких 99% через мертвий онлайн.', 'https://www.theverge.com/img/519e80a26b.jpg', '2026-11-12 08:46:00+02', '2026-11-12 12:06:00+02', 'published', 1, 7),
  (23, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/c595492020', 'CDPR використають ШІ для озвучки Ґеральта', 'CDPR використають ШІ для озвучки Ґеральта

Розробники CD Projekt Red залучили українську компанію Respeecher, щоб адаптувати репліки головного героя для доповнення The Witcher 3: Songs of the Past. Актор польської версії Яцек Розенек отримав дозвіл на використання своїх даних, оскільки через інсульт його голос змінився. Нейромережі допоможуть привести нові фрази до звучання оригінальної гри.

Тепер голос відьмака офіційно має власну копію.', 'https://t.me/img/c595492020.jpg', '2026-11-12 05:47:00+02', '2026-11-12 13:52:00+02', 'published', 2, 10),
  (24, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/ad6bc469a5', '🎮 Продажі PlayStation 5 перевалили за 100 мільйонів пристроїв', '🎮 Продажі PlayStation 5 перевалили за 100 мільйонів пристроїв

Sony Interactive Entertainment поділилася цифрами у свіжому фінансовому пресрелізі. Консоль уже майже наздогнала першу PlayStation з її 102,4 мільйона проданих одиниць. Проте до рекорду PlayStation 2 зі 160 мільйонами їй усе ще далеко.', 'https://www.eurogamer.net/img/ad6bc469a5.jpg', '2026-11-12 09:44:00+02', '2026-11-12 14:34:00+02', 'published', 4, 10),
  (25, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/3f071ffa93', '🏆 Чемпіонат України зіграють у Львові', '🏆 Чемпіонат України зіграють у Львові

Плей-оф Stage 5 пройде 21-22 листопада у Львові наживо. Учасники вже відомі, матчі пройдуть на LAN-арені.', 'https://t.me/img/3f071ffa93.jpg', '2026-11-12 07:35:00+02', '2026-11-12 17:03:00+02', 'published', 3, 10),
  (26, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/957c03e33c', '🛒 Nintendo готує святкові знижки', '🛒 Nintendo готує святкові знижки

Наприкінці листопада стартують розпродажі на честь Чорної п''ятниці. Серед пропозицій з''явиться спеціальний комплект із консоллю Switch 2 та Mario Kart World.', 'https://www.gamesradar.com/img/957c03e33c.jpg', '2026-11-12 16:44:00+02', '2026-11-12 18:46:00+02', 'published', 2, 6),
  (27, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/b9642be425', '🎬 GTA 6 може серйозно вдарити по Голлівуду', '🎬 GTA 6 може серйозно вдарити по Голлівуду

Вихід гри здатний відтягнути значну частину аудиторії від кінотеатрів і платформ потокового відео. На це звернув увагу ведучий Джефф Кілі, припустивши рекордні прибутки та охоплення проєкту Rockstar Games.

Автентичні кінохіти на кшталт Avengers: Doomsday ризикують залишитися в тіні віртуального відкритий світу.', 'https://itc.ua/img/b9642be425.jpg', '2026-11-12 11:01:00+02', '2026-11-12 20:40:00+02', 'published', 3, 10),
  (28, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/57b2264ad6', '🔫 Machine Games готують Wolfenstein 3', '🔫 Machine Games готують Wolfenstein 3

Студія Machine Games працює над третьою частиною серії, анонс зробила CEO Xbox Аша Шарма. У новій грі до своїх ролей повернуться актори Брайан Блум і Дебра Вілсон.', 'https://www.vg247.com/img/57b2264ad6.jpg', '2026-11-13 05:37:00+02', '2026-11-13 07:35:00+02', 'published', 2, 6),
  (29, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/e9f820cf9d', '🗺 Нові локації у GTA 6', '🗺 Нові локації у GTA 6

У вітрині лондонського універмагу засвітилася рекламна карта штату Леоніда від Rockstar Games. На ній розгледіли принаймні три раніше невідомі населені пункти та регіони, зокрема Southwind.', 'https://t.me/img/e9f820cf9d.jpg', '2026-11-13 09:07:00+02', '2026-11-13 09:31:00+02', 'published', 4, 10),
  (30, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/008eb5f69b', '⚔️ Чотири хвилини геймплею Fable', '⚔️ Чотири хвилини геймплею Fable

Аша Шарма показала запис ігрового процесу на ПК із ультра-налаштуваннями графіки. Реліз відбудеться 23 лютого наступного року на ПК, Xbox Series X|S та PlayStation 5.', 'https://t.me/img/008eb5f69b.jpg', '2026-11-13 05:10:00+02', '2026-11-13 11:18:00+02', 'published', 1, 7),
  (31, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/3e06a206ed', '📺 Іспанський стрімер запустив код GTA 6 у прямому ефірі', '📺 Іспанський стрімер запустив код GTA 6 у прямому ефірі

Один іспанський стример вирішив похизуватися GTA 6 і ввів активаційний код гри просто на трансляції. Хтось із глядачів виявився спритнішим і активував гру першим прямо на очах у власника.

Чужий код активувався швидше за глядачів у чаті', 'https://insider-gaming.com/img/3e06a206ed.jpg', '2026-11-13 08:55:00+02', '2026-11-13 12:45:00+02', 'published', 4, 7),
  (32, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/b6d608a70e', '🤖 Horizon Steel Frontiers майже доробили', '🤖 Horizon Steel Frontiers майже доробили

NCSoft разом із Guerrilla та Sony завершують розробку спільної MMORPG. Вихід запланували на наступний рік для ПК та мобільних пристроїв. А от реліз для PS5 чомусь досі офіційно не підтвердили.

Гра від Sony без власної консолі.', 'https://insider-gaming.com/img/b6d608a70e.jpg', '2026-11-13 08:20:00+02', '2026-11-13 14:34:00+02', 'published', 1, 9),
  (33, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/16368dffe6', '💰 GTA 6 зібрала $1 млрд ще до релізу', '💰 GTA 6 зібрала $1 млрд ще до релізу

Гравці оформили понад 10,31 млн цифрових передзамовлень для PlayStation 5 та Xbox Series X|S. Sony і Microsoft вже підтвердили: гра Rockstar стала найпопулярнішим попереднім замовленням за всю історію їхніх цифрових магазинів.', 'https://mezha.media/img/16368dffe6.jpg', '2026-11-13 08:48:00+02', '2026-11-13 16:04:00+02', 'published', 3, 4),
  (34, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/fa4cc35f5e', '⚔️ God of War Sons of Sparta завітає на PS4', '⚔️ God of War Sons of Sparta завітає на PS4

Екшен-приквел про юного Кратоса виходить на консолях минулого покоління 16 листопада. Студія Mega Cat Studios також додасть два нові режими. Hermes Mode пропонує забіги на час і розблоковується комбінацією кнопок. В Erebus Mode будь-який удар стає смертельним і для героя, і для ворогів.', 'https://kotaku.com/img/fa4cc35f5e.jpg', '2026-11-13 15:57:00+02', '2026-11-13 18:15:00+02', 'published', 2, 8),
  (35, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/7e697ef9d1', '🚗 Нові кадри GTA 6', '🚗 Нові кадри GTA 6

Rockstar виклала свіжі відеоролики з автомобілями на вулицях Vice City. Реліз проєкту запланований на 19 листопада для PS5 та Xbox Series.', 'https://www.videogameschronicle.com/img/7e697ef9d1.jpg', '2026-11-13 13:13:00+02', '2026-11-13 19:56:00+02', 'published', 3, 10),
  (36, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/a6598056a3', '📦 GTA VI у коробці з диском', '📦 GTA VI у коробці з диском

Код гри можна отримати, не розпаковуючи фізичне видання. Його легко просвітити крізь упаковку за допомогою звичайного ліхтарика.', 'https://insider-gaming.com/img/a6598056a3.jpg', '2026-11-13 13:56:00+02', '2026-11-13 20:52:00+02', 'published', 6, 10),
  (37, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/5825998a29', '🤖 Nvidia може повністю перейти на ШІ', '🤖 Nvidia може повністю перейти на ШІ

Тимчасова очільниця компанії Колетт Кресс у першому зверненні жодного разу не згадала геймерський напрямок. У центрі уваги тепер розвиток штучного інтелекту та постачання чипів для дата-центрів.

Тепер відеокарти доведеться шукати у вкладці з серверами.', 'https://www.dexerto.com/img/5825998a29.jpg', '2026-11-14 05:13:00+02', '2026-11-14 07:44:00+02', 'published', 5, 8),
  (38, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/a5b7dc183f', '🐦 Rockstar North розкрила нові деталі GTA 6', '🐦 Rockstar North розкрила нові деталі GTA 6

У грі з''явиться 62 види птахів, за якими можна спостерігати через бінокль і заносити до журналу дикої природи. Також проєкт заохочуватиме до емпатії завдяки впливу ваших дій на сюжет, а кожен персонаж на вулицях створений вручну.

Спостереження за птахами займе більше часу, ніж проходження сюжету.', 'https://www.gamedeveloper.com/img/a5b7dc183f.jpg', '2026-11-14 00:30:00+02', '2026-11-14 09:32:00+02', 'published', 5, 6),
  (39, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/a06e24fe6a', '🏆 Номінантів The Game Awards 2026 оголосять 17 листопада', '🏆 Номінантів The Game Awards 2026 оголосять 17 листопада

Список претендентів на премію Джеффа Кілі покажуть у прямому ефірі вже наступного тижня. Саме шоу пройде 10 грудня 2026 року. Серед ігор, які проходять за критеріями до відбору, є Zelda та GTA 6.', 'https://playua.net/img/a06e24fe6a.jpg', '2026-11-14 02:45:00+02', '2026-11-14 11:35:00+02', 'published', 4, 9),
  (40, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/7db9f5e842', '🥩 Анонсовано Super Meat Boy Again+', '🥩 Анонсовано Super Meat Boy Again+

Team Meat анонсувала нову версію гри Super Meat Boy Again+. Проєкт повністю повторює оригінал, але отримав понад 300 рівнів, нові та старі секрети, катсцени, оновлену графіку та саундтрек від Денні Бі.

Складнощі тепер вистачить і тим, хто пройшов оригінал на повну.', 'https://www.gamedeveloper.com/img/7db9f5e842.jpg', '2026-11-14 06:34:00+02', '2026-11-14 13:07:00+02', 'published', 1, 9),
  (41, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/de5f647a77', '🔊 BioShock Remastered отримала український дубляж', '🔊 BioShock Remastered отримала український дубляж

Студія Vocal Games випустила повноцінне україномовне озвучення для BioShock Remastered. Завантажити його можна через Nexus, Telegram або застосунок ЛБК.

Зараз автори вже збирають кошти на дубляж другої частини серії.', 'https://playua.net/img/de5f647a77.jpg', '2026-11-14 12:08:00+02', '2026-11-14 15:00:00+02', 'published', 2, 5),
  (42, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/ea9cb58c58', '⚔️ Серія Dark Souls розійшлася тиражем у 41,8 мільйона копій', '⚔️ Серія Dark Souls розійшлася тиражем у 41,8 мільйона копій

Видавець Bandai Namco поділився даними зі свого нового фінансового звіту. За останній рік гравці придбали ще 2,09 мільйона копій ігор серії. Завдяки цьому загальний тираж Dark Souls офіційно перевищив позначку в 41,8 мільйона примірників.', 'https://www.gamespot.com/img/ea9cb58c58.jpg', '2026-11-14 13:59:00+02', '2026-11-14 17:05:00+02', 'published', 1, 6),
  (43, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/ea0f0154a4', '🎮 Генрі Кавілл випустив безкоштовну гру Mustache Protocol', '🎮 Генрі Кавілл випустив безкоштовну гру Mustache Protocol

Актор спільно з Google створив 16-бітний платформер про порятунок світу від CGI-художників. Проєкт складається з трьох рівнів, а зіграти в нього можна просто в браузері.

До 30 листопада компанія жертвує по 11 доларів на чоловіче здоров''я за кожну зіграну сесію.

Звісно, Кавілл знайшов спосіб поєднати улюблені вуса з благодійністю.', 'https://t.me/img/ea0f0154a4.jpg', '2026-11-14 14:48:00+02', '2026-11-14 18:40:00+02', 'published', 4, 9),
  (44, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/b5c72fd1f0', 'Dust Vein з''явилася в ранньому доступі Steam', 'Dust Vein з''явилася в ранньому доступі Steam

Кооперативний горор від Morenty розрахований на компанію від одного до чотирьох гравців. Команді доведеться виживати в покинутих підземних бункерах, збираючи ресурси та тікаючи від монстрів. Чудовиська вміють копіювати голоси та зовнішність союзників, а всі експедиції генеруються процедурно.

Коли союзник занадто часто просить позичити патрони, починаєш підозрювати найгірше', 'https://dotesports.com/img/b5c72fd1f0.jpg', '2026-11-14 17:35:00+02', '2026-11-14 20:26:00+02', 'published', 5, 4),
  (45, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/b94dc6f1b1', '🎵 Треки Lana Del Rey і Playboi Carti з''являться в GTA 6', '🎵 Треки Lana Del Rey і Playboi Carti з''являться в GTA 6

Витік саундтреку гри отримав підтвердження завдяки новим трекам виконавців, а також композиціям Keith Richards.

Кіт Річардс у кримінальному мегаполісі виглядає найживішою локацією всього відкритий світу.', 'https://mezha.media/img/b94dc6f1b1.jpg', '2026-11-15 04:10:00+02', '2026-11-15 07:34:00+02', 'published', 3, 6),
  (46, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/67c1759bf2', '✨ Масштабне оновлення League of Legends: New Dawn', '✨ Масштабне оновлення League of Legends: New Dawn

Riot Games анонсувала глобальне оновлення для League of Legends, яке вийде у 2027 році. Воно повністю змінить інтерфейс, графіку, карту Summoner’s Rift та ігрові механіки. Трейлер показали під час фіналу чемпіонату світу 2026 року, а повноцінну презентацію проведуть у січні 2027 року.', 'https://kotaku.com/img/67c1759bf2.jpg', '2026-11-15 00:18:00+02', '2026-11-15 08:39:00+02', 'published', 5, 6),
  (47, (SELECT source_id FROM source WHERE code = 'gameinformer'), 'https://gameinformer.com/news/acbf13f715', '🪃 У Minecraft з''явиться метальний диск', '🪃 У Minecraft з''явиться метальний диск

Студія Mojang готує оновлення з новою зброєю та розширенням функцій другої руки на початок 2027 року.

Диск працює за принципом бумеранга: рикошетить від поверхонь, завдає шкоди кільком противникам і повертається до гравця. Перші подробиці розробники показали на фестивалі TwitchCon.', 'https://gameinformer.com/img/acbf13f715.jpg', '2026-11-15 01:43:00+02', '2026-11-15 10:41:00+02', 'published', 1, 6),
  (48, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/1b04ba82fc', '⛏️ Minecraft на Switch 2 підтримуватиме мишку', '⛏️ Minecraft на Switch 2 підтримуватиме мишку

Для версії гри під нову консоль розробляють режим миші за допомогою Joy-Con 2. Функцію вже випробовують у закритій беті, а згодом додадуть у повноцінному оновленні.

Тепер будувати замки можна прямо з дивану.', 'https://www.destructoid.com/img/1b04ba82fc.jpg', '2026-11-15 11:13:00+02', '2026-11-15 12:28:00+02', 'published', 1, 5),
  (49, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/19426463c4', 'FalleN завершує кар''єру гравця в CS2', 'FalleN завершує кар''єру гравця в CS2

Бразильський кіберспортсмен FalleN остаточно піде зі сцени одразу після завершення Мейджору. Кубок на турнірі BLAST Rivals може стати його останнім здобутим трофеєм у професійній кар''єрі.', 'https://t.me/img/19426463c4.jpg', '2026-11-15 11:36:00+02', '2026-11-15 13:35:00+02', 'published', 4, 9),
  (50, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/7aa1ab9f19', '🚗 Повне проходження GTA VI забере понад 200 годин', '🚗 Повне проходження GTA VI забере понад 200 годин

Журналіст Том Хендерсон розповів, що закриття гри на 100% вимагатиме більше ніж дві сотні годин. Також у грі нібито з''являться досягнення, пов''язані з пошуком тварин — як це було в Red Dead Redemption 2.

Час писати заяву на тривалу відпустку.', 'https://dotesports.com/img/7aa1ab9f19.jpg', '2026-11-15 11:16:00+02', '2026-11-15 15:38:00+02', 'published', 6, 9),
  (51, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/cd1a50c694', 'Знижки на апаратне забезпечення PlayStation до Black Friday', 'Знижки на апаратне забезпечення PlayStation до Black Friday

Sony розкрила офіційні знижки на залізо до майбутнього листопадового розпродажу. Подешевшають контролери DualSense, гарнітури PlayStation VR2 та інше обладнання.', 'https://t.me/img/cd1a50c694.jpg', '2026-11-15 08:59:00+02', '2026-11-15 17:35:00+02', 'published', 3, 6),
  (52, (SELECT source_id FROM source WHERE code = 'gamerant'), 'https://gamerant.com/news/ce82776216', '📺 У GTA 6 зʼявиться власний мультсеріал', '📺 У GTA 6 зʼявиться власний мультсеріал

У грі запустять анімаційне шоу Macca & Friends, яке крутитимуть прямо на внутрішніх телевізорах. Автори вже випустили тизер-трейлер майбутнього проєкту.

Тепер можна буде грати в приставку всередині самої гри.', 'https://gamerant.com/img/ce82776216.jpg', '2026-11-15 10:43:00+02', '2026-11-15 19:18:00+02', 'published', 4, 5),
  (53, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/3d85a6b95b', '🎮 Project Helix від Xbox зможе запускати ігри з ПК. Віцепрезидент компанії Джейсон Рональд заявив, що пристрій створюють насамперед як консоль із миттєвим доступом до ігор. Проте просунуті геймери отримають гнучкі налаштування продуктивності, а інтерфейс побудують на основі досвіду тестування Xbox A', '🎮 Project Helix від Xbox зможе запускати ігри з ПК. Віцепрезидент компанії Джейсон Рональд заявив, що пристрій створюють насамперед як консоль із миттєвим доступом до ігор. Проте просунуті геймери отримають гнучкі налаштування продуктивності, а інтерфейс побудують на основі досвіду тестування Xbox Ally.', 'https://insider-gaming.com/img/3d85a6b95b.jpg', '2026-11-15 14:59:00+02', '2026-11-15 21:39:00+02', 'published', 1, 7),
  (54, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/6fe48127b9', '🎮 Xbox Backwards Compatibility на ПК', '🎮 Xbox Backwards Compatibility на ПК

Каталог сумісності поповнили 21 грою з оригінальної консолі. Серед них є Star Wars: Knights of the Old Republic, трилогія Jedi Knight та The Elder Scrolls III: Morrowind.

Для перших чотирьох проєктів також додали досягнення.', 'https://itc.ua/img/6fe48127b9.jpg', '2026-11-16 04:54:00+02', '2026-11-16 07:32:00+02', 'published', 2, 6),
  (55, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/1eca89f124', '🎮 Експлойт у Dota 2 дозволяє красти речі', '🎮 Експлойт у Dota 2 дозволяє красти речі

У матчах Dota 2 знайшли вразливість, яка дає змогу дистанційно керувати інвентарем чужих персонажів. Помилка дозволяє пересувати предмети між активними слотами та сховищем іншого гравця. Один такий випадок уже зафіксували під час рейтингової гри.

Грати стає все тривожніше, коли суперник починає сам розбирати твій закупи.', 'https://t.me/img/1eca89f124.jpg', '2026-11-16 01:18:00+02', '2026-11-16 09:17:00+02', 'published', 2, 7),
  (56, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/5ae9f3c0b2', '🏙️ Унікальні перехожі в GTA 6', '🏙️ Унікальні перехожі в GTA 6

За даними The Guardian, кожного NPC у грі опрацювали вручну до найменших деталей. Жодних однаковісіньких клонів на вулицях.

Тепер випадково збити перехожого буде майже особистою трагедією.', 'https://insider-gaming.com/img/5ae9f3c0b2.jpg', '2026-11-16 01:05:00+02', '2026-11-16 10:34:00+02', 'published', 4, 7),
  (57, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/34afb0e39a', '🎮 У WoW секс-іграшка допомагає створити персонажа за Орду', '🎮 У WoW секс-іграшка допомагає створити персонажа за Орду

Через дисбаланс Blizzard заблокувала реєстрацію нових ординців. Гравцям доводиться сидіти й беззупинно тиснути Enter, чекаючи на вільне місце. Одна з геймерок автоматизувала цей процес і прикріпила вібратор, який тисне клавішу за неї.

Найкращий девайс для MMO ще не вигадували.', 'https://www.vg247.com/img/34afb0e39a.jpg', '2026-11-16 02:26:00+02', '2026-11-16 12:08:00+02', 'published', 3, 5),
  (58, (SELECT source_id FROM source WHERE code = 'hltv'), 'https://www.hltv.org/news/9fa383cdc8', '🕹 Нова гра Unbound вийде у 2027 році', '🕹 Нова гра Unbound вийде у 2027 році

Шінджі Мікамі очікує реліз проєкту своєї студії Unbound у середині або другій половині 2027 року. За його словами, розробники готують невелику, але дуже цікаву та оригінальну гру.', 'https://www.hltv.org/img/9fa383cdc8.jpg', '2026-11-16 12:59:00+02', '2026-11-16 13:47:00+02', 'published', 3, 9),
  (59, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/b4dab714d4', 'Gothic 3 матиме досягнення в Steam через 20 років після релізу', 'Gothic 3 матиме досягнення в Steam через 20 років після релізу

Майже через два десятиліття після виходу культова RPG може отримати офіційну систему досягнень. У базі даних Valve на короткий час з''явилися понад 50 нагород, які згодом приховали. Оновлення пов''язують із майбутнім релізом Gothic 3 Classic на PlayStation 5 та Xbox Series X|S.

Перше досягнення — запустити гру без вильотів.', 'https://t.me/img/b4dab714d4.jpg', '2026-11-16 06:44:00+02', '2026-11-16 14:42:00+02', 'published', 2, 8),
  (60, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/81fd900430', '🍗 KFC влаштовує фальшивий похорон для фанатів GTA 6', '🍗 KFC влаштовує фальшивий похорон для фанатів GTA 6

19 листопада австралійська мережа KFC проведе фіктивну церемонію прощання з вигаданою жінкою на ім’я Ann Alibi. Все для того, щоб гравці мали офіційну причину прогуляти роботу в день релізу екшену на PS5 та Xbox Series X|S. Гостям обіцяють катафалк, труну й безкоштовне смажене курча.

Начальник точно не поставить зайвих запитань.', 'https://t.me/img/81fd900430.jpg', '2026-11-16 08:45:00+02', '2026-11-16 16:49:00+02', 'published', 3, 9),
  (61, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/0e345df5ef', 'Euro Truck Simulator 2 зібрала 100 тисяч гравців одночасно', 'Euro Truck Simulator 2 зібрала 100 тисяч гравців одночасно

Онлайн гри досяг 101 783 користувачів за даними SteamDB. Симулятор вийшов у жовтні 2012 року, і це його новий історичний рекорд.

Далекобійникам знадобилося лише дванадцять років, щоб зрозуміти всю принадність черг на кордоні.', 'https://www.vg247.com/img/0e345df5ef.jpg', '2026-11-16 08:49:00+02', '2026-11-16 18:31:00+02', 'published', 1, 4),
  (62, (SELECT source_id FROM source WHERE code = 'gameinformer'), 'https://gameinformer.com/news/5eb174624b', '⚖️ Хакер GTA 6 визнав провину', '⚖️ Хакер GTA 6 визнав провину

21-річний хакер, який зламав Rockstar Games і злив кадри неанонсованої GTA 6 у 2022 році, визнав свою провину за кількома пунктами звинувачень.

Судові засідання затягнулися на роки після першої появи Люсії в мережі.', 'https://gameinformer.com/img/5eb174624b.jpg', '2026-11-16 14:16:00+02', '2026-11-16 20:15:00+02', 'published', 3, 6),
  (63, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/c46fcd6976', '🏎️ Статут четвертого онлайн-турніру Fight & Flight', '🏎️ Статут четвертого онлайн-турніру Fight & Flight

21 листопада пройде черговий турнір з FPV-перегонів у симуляторі Ukrainian Fight Drone Simulator: Starter Edition. До участі запрошують цивільних і військових пілотів з усієї України. Організаторами виступають Drone Fight Group та KILLHOUSE Academy.

Головне щоб борти не довелося шукати по посадках.', 'https://itc.ua/img/c46fcd6976.jpg', '2026-11-16 12:59:00+02', '2026-11-16 21:30:00+02', 'published', 1, 7),
  (64, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/4ca9e2f6f4', '👀 Документалка The Final Hours може отримати продовження: Джефф Кейлі тизерить Half-Life', '👀 Документалка The Final Hours може отримати продовження: Джефф Кейлі тизерить Half-Life

Ведучий Джефф Кейлі знову натякає на щось пов''язане з культовим всесвітом, але сприймати це радять з великим скепсисом.

Схоже, усе зосереджено навколо його проєкту The Final Hours of Half-Life: Alyx. Є шанс, що він знову працював із Valve над матеріалом про загадковий HLX.', 'https://nintendoeverything.com/img/4ca9e2f6f4.jpg', '2026-11-17 03:49:00+02', '2026-11-17 07:42:00+02', 'published', 2, 10),
  (65, (SELECT source_id FROM source WHERE code = 'gematsu'), 'https://www.gematsu.com/news/0acfa85d73', '🌤 Погода у GTA VI', '🌤 Погода у GTA VI

Rockstar виклала шість нових кадрів із майбутньої гри. На зображеннях показали різні погодні умови.

Грози та дощі виглядають атмосферно.', 'https://www.gematsu.com/img/0acfa85d73.jpg', '2026-11-17 04:11:00+02', '2026-11-17 09:26:00+02', 'published', 7, 8),
  (66, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/4d5c5013e8', '🎮 Heroes of Might and Magic 3 отримає ремейк', '🎮 Heroes of Might and Magic 3 отримає ремейк

Ubisoft відкрила реєстрацію на закрите тестування оновленої стратегії, яке стартує 18 листопада. Повноцінний реліз гри запланований на 2027 рік.', 'https://nachasi.com/img/4d5c5013e8.jpg', '2026-11-17 02:03:00+02', '2026-11-17 11:48:00+02', 'published', 4, 5),
  (67, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/d22acbe2ce', '🗺️ Dust 2 тепер у Bodycam', '🗺️ Dust 2 тепер у Bodycam

Легендарну карту перенесли у фотореалістичний шутер із жорсткими перестрілками 5 на 5.

Автор зберіг оригінальне планування та обидві точки.', 'https://www.eurogamer.net/img/d22acbe2ce.jpg', '2026-11-17 11:26:00+02', '2026-11-17 13:24:00+02', 'published', 5, 5),
  (68, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/b1367a8c1d', '🌍 Землю перенесли в Minecraft у масштабі 1:1', '🌍 Землю перенесли в Minecraft у масштабі 1:1

Гравець навчив нейромережу на картографічних даних і 3D-аерофотознімках. За допомогою 250 AI-агентів у гру перенесли весь світ із точним відтворенням навіть віддалених куточків.

Для запуску потрібна Minecraft Java 26.2.

Тепер можна шукати свій будинок у кубиках.', 'https://t.me/img/b1367a8c1d.jpg', '2026-11-17 06:26:00+02', '2026-11-17 14:56:00+02', 'published', 1, 9),
  (69, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/47dc47831d', '💰 GTA 6 зібрала майже $1,5 млрд перед релізом', '💰 GTA 6 зібрала майже $1,5 млрд перед релізом

За два дні до релізу гри гравці оформили майже 15 млн передзамовлень. Вони принесли Rockstar Games близько $1,45 млрд.

У перший місяць після запуску щоденна активність у решті популярних ігор може впасти більш ніж на 10%.', 'https://feeds.ign.com/img/47dc47831d.jpg', '2026-11-17 07:35:00+02', '2026-11-17 16:57:00+02', 'published', 3, 8),
  (70, (SELECT source_id FROM source WHERE code = 'gematsu'), 'https://www.gematsu.com/news/a83a79b175', '🏆 GTA 6 потрапила до номінантів на «Гру року»', '🏆 GTA 6 потрапила до номінантів на «Гру року»

Оголосили шістку претендентів на головну нагороду The Game Awards. Серед них опинилася GTA 6, хоча гра ще навіть не вийшла.

Рішення ухвалило журі з понад 100 світових медіа та інфлюенсерів. Церемонія відбудеться 10 грудня.

Навіщо реліз, якщо вже є номінація.', 'https://www.gematsu.com/img/a83a79b175.jpg', '2026-11-17 18:14:00+02', '2026-11-17 18:59:00+02', 'published', 3, 6),
  (71, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/b9f7d3e257', '🛒 У Steam з''явився TOMIDER', '🛒 У Steam з''явився TOMIDER

Інді-студія STATIC BLOOM випустила психологічний горор про 90-і роки. Підліток на ім''я Томі намагається розгадати таємницю шкільної трагедії десятирічної давнини в містечку Офорд.

Шкільна драма в 90-х без містики навряд чи обійдеться без щоденників із замками.', 'https://www.eurogamer.net/img/b9f7d3e257.jpg', '2026-11-17 13:12:00+02', '2026-11-17 21:10:00+02', 'published', 1, 9),
  (72, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/32b82f7d0b', 'Наліпки PGL Singapore Major у CS2', 'Наліпки PGL Singapore Major у CS2

До гри додали стікери турніру, серед яких є перша наліпка Сашка «s1mple noob» із 2023 року. Тепер ціни фіксовані залежно від рідкості: від 11 гривень за паперові до 1290 за золоті. Прогнозні набори коштують 433 гривні або 780 із додатковими жетонами.', 'https://www.rockpapershotgun.com/img/32b82f7d0b.jpg', '2026-11-18 03:53:00+02', '2026-11-18 07:49:00+02', 'published', 2, 8),
  (73, (SELECT source_id FROM source WHERE code = 'esportsinsider'), 'https://esportsinsider.com/news/507999ede2', '❄️ Valve оновила Cobblestone для Counter-Strike 2', '❄️ Valve оновила Cobblestone для Counter-Strike 2

Valve опублікувала тизер культової мапи в засніженому оформленні. Розробники поки не назвали дату появи локації у шутері та не уточнили її статус у змагальному наборі карт.', 'https://esportsinsider.com/img/507999ede2.jpg', '2026-11-17 23:52:00+02', '2026-11-18 08:42:00+02', 'published', 1, 4),
  (74, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/0f791bcef9', '🏀 Консолі GTA 6 для Miami Heat', '🏀 Консолі GTA 6 для Miami Heat

Rockstar розіслали гравцям баскетбольного клубу унікальні приставки PS5 Pro, оформлені у стилі майбутньої гри.

баскетболісти тепер тренуватимуться швидше, бо гратимуться між матчами', 'https://nachasi.com/img/0f791bcef9.jpg', '2026-11-18 01:59:00+02', '2026-11-18 10:44:00+02', 'published', 3, 10),
  (75, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/a568d84219', '🏎️ GTA 6 розігнали до 120 FPS на консолях', '🏎️ GTA 6 розігнали до 120 FPS на консолях

Розробник безкоштовної програми SmoovPlay вигадав, як зробити картинку в GTA 6 плавнішою за базові 30 FPS на PS5 та Xbox Series X/S. Софт транслює гру з консолі на ПК і через ШІ генерує додаткові кадри. Однак керування від цього швидшим не стає і лишається на рівні 30 FPS.

Зате картинка красива.', 'https://nintendoeverything.com/img/a568d84219.jpg', '2026-11-18 03:12:00+02', '2026-11-18 11:48:00+02', 'published', 3, 5),
  (76, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/8dc9e14887', '🎮 Відбувся реліз GTA 6', '🎮 Відбувся реліз GTA 6

Гру випустили після 13 років очікування, і вона вже зібрала понад мільйон глядачів на Twitch. На повне проходження відкритого світу знадобиться близько 200 годин. За прогнозами аналітиків, завтра кожен п''ятий працівник у США залишиться вдома, а серед зумерів роботу готова пропустити третина.', 'https://t.me/img/8dc9e14887.jpg', '2026-11-18 04:47:00+02', '2026-11-18 12:28:00+02', 'published', 7, 8),
  (77, (SELECT source_id FROM source WHERE code = 'thegamer'), 'https://www.thegamer.com/news/b593e118f4', '📉 Sea of Thieves зменшить розмір вдвічі', '📉 Sea of Thieves зменшить розмір вдвічі

19 листопада студія Rare випустить патч, який скоротить обсяг гри приблизно на 50% на ПК та Xbox Series X. Для PS5 та Xbox Series S цей показник становитиме близько 30%. Зменшення досягли завдяки оновленому стисненню файлів, але після релізу гру доведеться завантажувати заново.', 'https://www.thegamer.com/img/b593e118f4.jpg', '2026-11-18 12:45:00+02', '2026-11-18 14:15:00+02', 'published', 1, 9),
  (78, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/f03fd675a5', 'GTA 6 втратить функцію повторного проходження місій', 'GTA 6 втратить функцію повторного проходження місій

У майбутній грі від Rockstar не вийде перегравати завершені сюжетні завдання через меню. Також там не буде нагород у вигляді медалей, а для збережень виділили 15 слотів.

Сюжет занадто розгалужений через попередні рішення гравців.', 'https://feeds.arstechnica.com/img/f03fd675a5.jpg', '2026-11-18 06:40:00+02', '2026-11-18 16:10:00+02', 'published', 7, 9),
  (79, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/153bc60ae8', '🔥🔥🔥GTA 6 офіційно вийшла в Україні', '🔥🔥🔥GTA 6 офіційно вийшла в Україні', 'https://mezha.media/img/153bc60ae8.jpg', '2026-11-18 15:37:00+02', '2026-11-18 23:55:00+02', 'published', 4, 6),
  (80, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/abc599a780', 'Marvel Rivals отримала велике оновлення', 'Marvel Rivals отримала велике оновлення

Розробники випустили оновлення для Marvel Rivals: виправлення, баланс і нові можливості.', 'https://www.pushsquare.com/img/abc599a780.jpg', '2026-10-21 06:52:00+02', '2026-10-21 14:54:00+02', 'published', 2, 8),
  (81, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/0477566751', 'Анонсовано нове DLC для Black Myth: Wukong', 'Анонсовано нове DLC для Black Myth: Wukong

Для Black Myth: Wukong анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/0477566751.jpg', '2026-10-21 00:32:00+02', '2026-10-21 09:42:00+02', 'published', 5, 8),
  (82, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/0d05321a01', 'Гравці знайшли секрет у Hades II', 'Гравці знайшли секрет у Hades II

Спільнота Hades II виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/0d05321a01.jpg', '2026-10-21 12:38:00+02', '2026-10-21 15:40:00+02', 'published', 2, 6),
  (83, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/950c83b88d', 'Показали новий трейлер Civilization VII', 'Показали новий трейлер Civilization VII

Студія опублікувала свіжий трейлер Civilization VII, у ньому видно нові локації та геймплей.', 'https://www.vg247.com/img/950c83b88d.jpg', '2026-10-21 15:50:00+02', '2026-10-21 20:07:00+02', 'published', 1, 7),
  (84, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/ec241b488f', 'Marvel Rivals подешевшала в Steam', 'Marvel Rivals подешевшала в Steam

У Steam діє знижка на Marvel Rivals. Акція триватиме кілька днів.', 'https://t.me/img/ec241b488f.jpg', '2026-10-21 06:30:00+02', '2026-10-21 14:47:00+02', 'published', 2, 7),
  (85, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/1c4a9c377e', 'Schedule I подешевшала в Steam', 'Schedule I подешевшала в Steam

У Steam діє знижка на Schedule I. Акція триватиме кілька днів.', 'https://playua.net/img/1c4a9c377e.jpg', '2026-10-22 11:13:00+02', '2026-10-22 15:56:00+02', 'published', 3, 10),
  (86, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/34ce5556dc', 'Вийшов патч для Dota 2', 'Вийшов патч для Dota 2

Вийшов патч для Dota 2: розробники виправили помилки й покращили продуктивність.', 'https://www.rockpapershotgun.com/img/34ce5556dc.jpg', '2026-10-22 07:00:00+02', '2026-10-22 09:03:00+02', 'published', 4, 10),
  (87, (SELECT source_id FROM source WHERE code = 'gamerant'), 'https://gamerant.com/news/960f67eceb', 'Black Myth: Wukong подешевшала в Steam', 'Black Myth: Wukong подешевшала в Steam

У Steam діє знижка на Black Myth: Wukong. Акція триватиме кілька днів.', 'https://gamerant.com/img/960f67eceb.jpg', '2026-10-22 07:45:00+02', '2026-10-22 10:46:00+02', 'published', 5, 4),
  (88, (SELECT source_id FROM source WHERE code = 'vergegames'), 'https://www.theverge.com/news/8f5e53fcff', 'Рекорд онлайну в The Sims 4', 'Рекорд онлайну в The Sims 4

За даними SteamDB, у The Sims 4 зафіксували новий рекорд одночасних гравців.', 'https://www.theverge.com/img/8f5e53fcff.jpg', '2026-10-23 05:00:00+02', '2026-10-23 13:23:00+02', 'published', 1, 4),
  (89, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/e1f19bbccb', 'Battlefield 6 отримала велике оновлення', 'Battlefield 6 отримала велике оновлення

Розробники випустили оновлення для Battlefield 6: виправлення, баланс і нові можливості.', 'https://insider-gaming.com/img/e1f19bbccb.jpg', '2026-10-23 02:39:00+02', '2026-10-23 12:08:00+02', 'published', 1, 9),
  (90, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/3f084596a8', 'Показали новий трейлер Diablo IV', 'Показали новий трейлер Diablo IV

Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', 'https://t.me/img/3f084596a8.jpg', '2026-10-23 06:14:00+02', '2026-10-23 15:53:00+02', 'published', 1, 9),
  (91, (SELECT source_id FROM source WHERE code = 'windowscentral'), 'https://www.windowscentral.com/news/48e828e98f', 'Counter-Strike 2: названо дату релізу нового контенту', 'Counter-Strike 2: названо дату релізу нового контенту

Автори Counter-Strike 2 назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.windowscentral.com/img/48e828e98f.jpg', '2026-10-24 08:07:00+02', '2026-10-24 16:16:00+02', 'published', 1, 6),
  (92, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/cf9cff2422', 'Рекорд онлайну в Subnautica 2', 'Рекорд онлайну в Subnautica 2

За даними SteamDB, у Subnautica 2 зафіксували новий рекорд одночасних гравців.', 'https://www.gamesradar.com/img/cf9cff2422.jpg', '2026-10-24 02:54:00+02', '2026-10-24 11:30:00+02', 'published', 2, 5),
  (93, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/e70105c4b6', 'Гравці знайшли секрет у Valorant', 'Гравці знайшли секрет у Valorant

Спільнота Valorant виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/e70105c4b6.jpg', '2026-10-24 14:23:00+02', '2026-10-24 14:54:00+02', 'published', 3, 5),
  (94, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/a7204007d5', 'Hollow Knight: Silksong отримала велике оновлення', 'Hollow Knight: Silksong отримала велике оновлення

Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', 'https://nachasi.com/img/a7204007d5.jpg', '2026-10-24 08:37:00+02', '2026-10-24 16:36:00+02', 'published', 2, 5),
  (95, (SELECT source_id FROM source WHERE code = 'desktop_tg'), 'https://t.me/news/f660c5aa8e', 'Hades II отримала велике оновлення', 'Hades II отримала велике оновлення

Розробники випустили оновлення для Hades II: виправлення, баланс і нові можливості.', 'https://t.me/img/f660c5aa8e.jpg', '2026-10-25 01:05:00+02', '2026-10-25 08:49:00+02', 'published', 2, 5),
  (96, (SELECT source_id FROM source WHERE code = 'vergegames'), 'https://www.theverge.com/news/aed9ca8455', 'Показали новий трейлер Schedule I', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'https://www.theverge.com/img/aed9ca8455.jpg', '2026-10-25 04:59:00+02', '2026-10-25 12:43:00+02', 'published', 3, 10),
  (97, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/12dd50a178', 'Гравці знайшли секрет у S.T.A.L.K.E.R. 2', 'Гравці знайшли секрет у S.T.A.L.K.E.R. 2

Спільнота S.T.A.L.K.E.R. 2 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/12dd50a178.jpg', '2026-10-25 11:15:00+02', '2026-10-25 14:54:00+02', 'published', 1, 9),
  (98, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/d3f9f70809', 'Показали новий трейлер Schedule I', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'https://feeds.ign.com/img/d3f9f70809.jpg', '2026-10-25 03:15:00+02', '2026-10-25 12:34:00+02', 'published', 1, 8),
  (99, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/4554734149', 'Гравці знайшли секрет у Black Myth: Wukong', 'Гравці знайшли секрет у Black Myth: Wukong

Спільнота Black Myth: Wukong виявила прихований секрет, про який не говорили розробники.', 'https://playua.net/img/4554734149.jpg', '2026-10-25 13:24:00+02', '2026-10-25 14:12:00+02', 'published', 3, 10),
  (100, (SELECT source_id FROM source WHERE code = 'thegamer'), 'https://www.thegamer.com/news/6bf2a2f4f1', 'Starfield отримала велике оновлення', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', 'https://www.thegamer.com/img/6bf2a2f4f1.jpg', '2026-10-25 08:03:00+02', '2026-10-25 13:58:00+02', 'published', 2, 10),
  (101, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/b359fef1e5', 'Гравці знайшли секрет у Subnautica 2', 'Гравці знайшли секрет у Subnautica 2

Спільнота Subnautica 2 виявила прихований секрет, про який не говорили розробники.', 'https://www.pushsquare.com/img/b359fef1e5.jpg', '2026-10-26 19:49:00+02', '2026-10-26 20:12:00+02', 'published', 2, 7),
  (102, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/97cabc292e', 'Dota 2 отримала велике оновлення', 'Dota 2 отримала велике оновлення

Розробники випустили оновлення для Dota 2: виправлення, баланс і нові можливості.', 'https://playua.net/img/97cabc292e.jpg', '2026-10-26 10:04:00+02', '2026-10-26 16:57:00+02', 'published', 2, 10),
  (103, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/02bc6d8c3b', 'Показали новий трейлер Helldivers 2', 'Показали новий трейлер Helldivers 2

Студія опублікувала свіжий трейлер Helldivers 2, у ньому видно нові локації та геймплей.', 'https://feeds.ign.com/img/02bc6d8c3b.jpg', '2026-10-26 09:20:00+02', '2026-10-26 15:25:00+02', 'published', 2, 9),
  (104, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/87bb803739', 'Call of Duty подешевшала в Steam', 'Call of Duty подешевшала в Steam

У Steam діє знижка на Call of Duty. Акція триватиме кілька днів.', 'https://kotaku.com/img/87bb803739.jpg', '2026-10-26 17:53:00+02', '2026-10-26 19:51:00+02', 'published', 4, 5),
  (105, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/b099f33c83', 'Показали новий трейлер Helldivers 2', 'Показали новий трейлер Helldivers 2

Студія опублікувала свіжий трейлер Helldivers 2, у ньому видно нові локації та геймплей.', 'https://playua.net/img/b099f33c83.jpg', '2026-10-26 14:45:00+02', '2026-10-26 16:36:00+02', 'published', 4, 8),
  (106, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/b22f54cf1b', 'Starfield отримала велике оновлення', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', 'https://www.dexerto.com/img/b22f54cf1b.jpg', '2026-10-27 07:57:00+02', '2026-10-27 08:55:00+02', 'published', 2, 7),
  (107, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/6e69b64ee5', 'Гравці знайшли секрет у Helldivers 2', 'Гравці знайшли секрет у Helldivers 2

Спільнота Helldivers 2 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/6e69b64ee5.jpg', '2026-10-27 05:33:00+02', '2026-10-27 10:57:00+02', 'published', 1, 10),
  (108, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/9454641fec', 'Анонсовано нове DLC для Ghost of Yotei', 'Анонсовано нове DLC для Ghost of Yotei

Для Ghost of Yotei анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.pcgamer.com/img/9454641fec.jpg', '2026-10-27 11:53:00+02', '2026-10-27 17:21:00+02', 'published', 1, 10),
  (109, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/7d295098c3', 'Анонсовано нове DLC для Marvel Rivals', 'Анонсовано нове DLC для Marvel Rivals

Для Marvel Rivals анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://mezha.media/img/7d295098c3.jpg', '2026-10-27 04:15:00+02', '2026-10-27 07:57:00+02', 'published', 3, 10),
  (110, (SELECT source_id FROM source WHERE code = 'gamerant'), 'https://gamerant.com/news/9258b117d1', 'Вийшов патч для S.T.A.L.K.E.R. 2', 'Вийшов патч для S.T.A.L.K.E.R. 2

Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', 'https://gamerant.com/img/9258b117d1.jpg', '2026-10-27 05:27:00+02', '2026-10-27 11:22:00+02', 'published', 3, 9),
  (111, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/71bccaccff', 'Рекорд онлайну в Valorant', 'Рекорд онлайну в Valorant

За даними SteamDB, у Valorant зафіксували новий рекорд одночасних гравців.', 'https://www.gamesradar.com/img/71bccaccff.jpg', '2026-10-27 06:17:00+02', '2026-10-27 14:10:00+02', 'published', 2, 8),
  (112, (SELECT source_id FROM source WHERE code = 'gamesindustry'), 'https://www.gamesindustry.biz/news/60ed245dd7', 'Рекорд онлайну в Valorant', 'Рекорд онлайну в Valorant

За даними SteamDB, у Valorant зафіксували новий рекорд одночасних гравців.', 'https://www.gamesindustry.biz/img/60ed245dd7.jpg', '2026-10-27 22:22:00+02', '2026-10-28 07:45:00+02', 'published', 5, 10),
  (113, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/a8bf5892b8', 'Анонсовано нове DLC для Warframe', 'Анонсовано нове DLC для Warframe

Для Warframe анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/a8bf5892b8.jpg', '2026-10-28 10:05:00+02', '2026-10-28 14:09:00+02', 'published', 1, 9),
  (114, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/bc02f97d8f', 'Battlefield 6 отримала велике оновлення', 'Battlefield 6 отримала велике оновлення

Розробники випустили оновлення для Battlefield 6: виправлення, баланс і нові можливості.', 'https://t.me/img/bc02f97d8f.jpg', '2026-10-28 13:57:00+02', '2026-10-28 16:06:00+02', 'published', 3, 4),
  (115, (SELECT source_id FROM source WHERE code = 'desktop_tg'), 'https://t.me/news/83b6f0fc9c', 'Rust: названо дату релізу нового контенту', 'Rust: названо дату релізу нового контенту

Автори Rust назвали дату виходу нового контенту та показали короткий ролик.', 'https://t.me/img/83b6f0fc9c.jpg', '2026-10-28 16:34:00+02', '2026-10-28 17:08:00+02', 'published', 3, 10),
  (116, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/01a298436b', 'Hollow Knight: Silksong подешевшала в Steam', 'Hollow Knight: Silksong подешевшала в Steam

У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'https://www.destructoid.com/img/01a298436b.jpg', '2026-10-28 01:01:00+02', '2026-10-28 07:57:00+02', 'published', 3, 4),
  (117, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/f8a1f06246', 'Battlefield 6 подешевшала в Steam', 'Battlefield 6 подешевшала в Steam

У Steam діє знижка на Battlefield 6. Акція триватиме кілька днів.', 'https://mezha.media/img/f8a1f06246.jpg', '2026-10-28 12:44:00+02', '2026-10-28 15:05:00+02', 'published', 2, 6),
  (118, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/c91a50fece', 'Вийшов патч для Helldivers 2', 'Вийшов патч для Helldivers 2

Вийшов патч для Helldivers 2: розробники виправили помилки й покращили продуктивність.', 'https://feeds.ign.com/img/c91a50fece.jpg', '2026-10-29 07:00:00+02', '2026-10-29 08:26:00+02', 'published', 4, 4),
  (119, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/5e9b32b1d2', 'Анонсовано нове DLC для Counter-Strike 2', 'Анонсовано нове DLC для Counter-Strike 2

Для Counter-Strike 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://itc.ua/img/5e9b32b1d2.jpg', '2026-10-29 01:19:00+02', '2026-10-29 10:45:00+02', 'published', 1, 5),
  (120, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/b8fe82aafc', 'Показали новий трейлер Call of Duty', 'Показали новий трейлер Call of Duty

Студія опублікувала свіжий трейлер Call of Duty, у ньому видно нові локації та геймплей.', 'https://playua.net/img/b8fe82aafc.jpg', '2026-10-29 09:13:00+02', '2026-10-29 15:34:00+02', 'published', 1, 10),
  (121, (SELECT source_id FROM source WHERE code = 'gameinformer'), 'https://gameinformer.com/news/c4c5548536', 'Анонсовано нове DLC для Hades II', 'Анонсовано нове DLC для Hades II

Для Hades II анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://gameinformer.com/img/c4c5548536.jpg', '2026-10-29 13:21:00+02', '2026-10-29 18:13:00+02', 'published', 2, 4),
  (122, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/cc8b3f58cf', 'Анонсовано нове DLC для Terraria', 'Анонсовано нове DLC для Terraria

Для Terraria анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://playua.net/img/cc8b3f58cf.jpg', '2026-10-29 17:02:00+02', '2026-10-29 18:25:00+02', 'published', 2, 6),
  (123, (SELECT source_id FROM source WHERE code = 'hltv'), 'https://www.hltv.org/news/e137500c32', 'Lethal Company: названо дату релізу нового контенту', 'Lethal Company: названо дату релізу нового контенту

Автори Lethal Company назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.hltv.org/img/e137500c32.jpg', '2026-10-29 23:22:00+02', '2026-10-30 08:45:00+02', 'published', 1, 6),
  (124, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/060f5f7ce2', 'Гравці знайшли секрет у Call of Duty', 'Гравці знайшли секрет у Call of Duty

Спільнота Call of Duty виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/060f5f7ce2.jpg', '2026-10-30 12:06:00+02', '2026-10-30 20:40:00+02', 'published', 5, 7),
  (125, (SELECT source_id FROM source WHERE code = 'siliconera'), 'https://www.siliconera.com/news/acbd022019', 'Анонсовано нове DLC для Terraria', 'Анонсовано нове DLC для Terraria

Для Terraria анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.siliconera.com/img/acbd022019.jpg', '2026-10-30 19:03:00+02', '2026-10-30 20:35:00+02', 'published', 2, 10),
  (126, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/0cbf0cbaaf', 'Рекорд онлайну в Call of Duty', 'Рекорд онлайну в Call of Duty

За даними SteamDB, у Call of Duty зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/0cbf0cbaaf.jpg', '2026-10-31 08:03:00+02', '2026-10-31 10:17:00+02', 'published', 1, 5),
  (127, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/a03075c97f', 'Call of Duty отримала велике оновлення', 'Call of Duty отримала велике оновлення

Розробники випустили оновлення для Call of Duty: виправлення, баланс і нові можливості.', 'https://t.me/img/a03075c97f.jpg', '2026-10-31 04:42:00+02', '2026-10-31 10:51:00+02', 'published', 1, 10),
  (128, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/6883384506', 'Hollow Knight: Silksong: названо дату релізу нового контенту', 'Hollow Knight: Silksong: названо дату релізу нового контенту

Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.rockpapershotgun.com/img/6883384506.jpg', '2026-10-31 13:16:00+02', '2026-10-31 20:12:00+02', 'published', 1, 6),
  (129, (SELECT source_id FROM source WHERE code = 'purexbox'), 'https://www.purexbox.com/news/8ad0522ba7', 'Рекорд онлайну в The Sims 4', 'Рекорд онлайну в The Sims 4

За даними SteamDB, у The Sims 4 зафіксували новий рекорд одночасних гравців.', 'https://www.purexbox.com/img/8ad0522ba7.jpg', '2026-10-31 11:25:00+02', '2026-10-31 17:13:00+02', 'published', 2, 10),
  (130, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/bbf3941e7e', 'Hollow Knight: Silksong: названо дату релізу нового контенту', 'Hollow Knight: Silksong: названо дату релізу нового контенту

Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', 'https://nintendoeverything.com/img/bbf3941e7e.jpg', '2026-10-31 06:36:00+02', '2026-10-31 11:43:00+02', 'published', 3, 9),
  (131, (SELECT source_id FROM source WHERE code = 'hltv'), 'https://www.hltv.org/news/8bd9ccf442', 'Показали новий трейлер Schedule I', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'https://www.hltv.org/img/8bd9ccf442.jpg', '2026-10-31 07:37:00+02', '2026-10-31 13:08:00+02', 'published', 2, 4),
  (132, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/2dc4e92a56', 'Гравці знайшли секрет у Warframe', 'Гравці знайшли секрет у Warframe

Спільнота Warframe виявила прихований секрет, про який не говорили розробники.', 'https://mezha.media/img/2dc4e92a56.jpg', '2026-11-01 19:37:00+02', '2026-11-01 20:00:00+02', 'published', 3, 5),
  (133, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/6e98a47c1a', 'Показали новий трейлер Lethal Company', 'Показали новий трейлер Lethal Company

Студія опублікувала свіжий трейлер Lethal Company, у ньому видно нові локації та геймплей.', 'https://mezha.media/img/6e98a47c1a.jpg', '2026-11-01 14:48:00+02', '2026-11-01 15:06:00+02', 'published', 1, 4),
  (134, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/00c33e3765', 'Dying Light отримала велике оновлення', 'Dying Light отримала велике оновлення

Розробники випустили оновлення для Dying Light: виправлення, баланс і нові можливості.', 'https://kotaku.com/img/00c33e3765.jpg', '2026-11-01 08:03:00+02', '2026-11-01 08:32:00+02', 'published', 1, 4),
  (135, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/eb8c57c89d', 'Terraria подешевшала в Steam', 'Terraria подешевшала в Steam

У Steam діє знижка на Terraria. Акція триватиме кілька днів.', 'https://t.me/img/eb8c57c89d.jpg', '2026-11-01 13:16:00+02', '2026-11-01 19:48:00+02', 'published', 2, 5),
  (136, (SELECT source_id FROM source WHERE code = 'gamingonlinux'), 'https://www.gamingonlinux.com/news/ad83833b20', 'Dying Light: названо дату релізу нового контенту', 'Dying Light: названо дату релізу нового контенту

Автори Dying Light назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.gamingonlinux.com/img/ad83833b20.jpg', '2026-11-01 12:47:00+02', '2026-11-01 19:47:00+02', 'published', 1, 4),
  (137, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/26d9d42897', 'Анонсовано нове DLC для S.T.A.L.K.E.R. 2', 'Анонсовано нове DLC для S.T.A.L.K.E.R. 2

Для S.T.A.L.K.E.R. 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://kotaku.com/img/26d9d42897.jpg', '2026-11-02 02:30:00+02', '2026-11-02 07:56:00+02', 'published', 1, 5),
  (138, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/14f75cb28d', 'Вийшов патч для Subnautica 2', 'Вийшов патч для Subnautica 2

Вийшов патч для Subnautica 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/14f75cb28d.jpg', '2026-11-02 05:07:00+02', '2026-11-02 12:47:00+02', 'published', 1, 9),
  (139, (SELECT source_id FROM source WHERE code = 'nintendolife'), 'https://www.nintendolife.com/news/74f9a4f44e', 'Starfield отримала велике оновлення', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', 'https://www.nintendolife.com/img/74f9a4f44e.jpg', '2026-11-02 16:32:00+02', '2026-11-02 19:39:00+02', 'published', 2, 8),
  (140, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/f5fa141f30', 'Elden Ring подешевшала в Steam', 'Elden Ring подешевшала в Steam

У Steam діє знижка на Elden Ring. Акція триватиме кілька днів.', 'https://www.gamesradar.com/img/f5fa141f30.jpg', '2026-11-02 03:46:00+02', '2026-11-02 11:05:00+02', 'published', 1, 8),
  (141, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/956ac8c4cb', 'Warframe отримала велике оновлення', 'Warframe отримала велике оновлення

Розробники випустили оновлення для Warframe: виправлення, баланс і нові можливості.', 'https://www.polygon.com/img/956ac8c4cb.jpg', '2026-11-03 07:28:00+02', '2026-11-03 12:04:00+02', 'published', 2, 6),
  (142, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/181d0df7c0', 'Schedule I подешевшала в Steam', 'Schedule I подешевшала в Steam

У Steam діє знижка на Schedule I. Акція триватиме кілька днів.', 'https://www.videogameschronicle.com/img/181d0df7c0.jpg', '2026-11-03 05:34:00+02', '2026-11-03 15:05:00+02', 'published', 3, 5),
  (143, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/628fed26d1', 'The Sims 4 подешевшала в Steam', 'The Sims 4 подешевшала в Steam

У Steam діє знижка на The Sims 4. Акція триватиме кілька днів.', 'https://mezha.media/img/628fed26d1.jpg', '2026-11-03 11:05:00+02', '2026-11-03 18:00:00+02', 'published', 4, 8),
  (144, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/7fe04c1ce6', 'Rust подешевшала в Steam', 'Rust подешевшала в Steam

У Steam діє знижка на Rust. Акція триватиме кілька днів.', 'https://t.me/img/7fe04c1ce6.jpg', '2026-11-04 03:11:00+02', '2026-11-04 08:22:00+02', 'published', 1, 5),
  (145, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/bc2750ed12', 'Гравці знайшли секрет у Dying Light', 'Гравці знайшли секрет у Dying Light

Спільнота Dying Light виявила прихований секрет, про який не говорили розробники.', 'https://feeds.ign.com/img/bc2750ed12.jpg', '2026-11-03 22:55:00+02', '2026-11-04 08:20:00+02', 'published', 5, 8),
  (146, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/8272f818de', 'Показали новий трейлер Subnautica 2', 'Показали новий трейлер Subnautica 2

Студія опублікувала свіжий трейлер Subnautica 2, у ньому видно нові локації та геймплей.', 'https://playua.net/img/8272f818de.jpg', '2026-11-04 09:31:00+02', '2026-11-04 15:32:00+02', 'published', 4, 7),
  (147, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/75a09c3c32', 'Starfield подешевшала в Steam', 'Starfield подешевшала в Steam

У Steam діє знижка на Starfield. Акція триватиме кілька днів.', 'https://feeds.ign.com/img/75a09c3c32.jpg', '2026-11-04 02:20:00+02', '2026-11-04 11:13:00+02', 'published', 1, 9),
  (148, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/95af178ed0', 'Diablo IV отримала велике оновлення', 'Diablo IV отримала велике оновлення

Розробники випустили оновлення для Diablo IV: виправлення, баланс і нові можливості.', 'https://t.me/img/95af178ed0.jpg', '2026-11-05 06:29:00+02', '2026-11-05 13:33:00+02', 'published', 5, 9),
  (149, (SELECT source_id FROM source WHERE code = 'purexbox'), 'https://www.purexbox.com/news/949d473e72', 'Рекорд онлайну в Hades II', 'Рекорд онлайну в Hades II

За даними SteamDB, у Hades II зафіксували новий рекорд одночасних гравців.', 'https://www.purexbox.com/img/949d473e72.jpg', '2026-11-05 11:03:00+02', '2026-11-05 11:47:00+02', 'published', 1, 10),
  (150, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/5d04036abc', 'Рекорд онлайну в Dying Light', 'Рекорд онлайну в Dying Light

За даними SteamDB, у Dying Light зафіксували новий рекорд одночасних гравців.', 'https://www.vg247.com/img/5d04036abc.jpg', '2026-11-05 11:32:00+02', '2026-11-05 13:48:00+02', 'published', 1, 10),
  (151, (SELECT source_id FROM source WHERE code = 'gamesindustry'), 'https://www.gamesindustry.biz/news/72e6921d0c', 'Гравці знайшли секрет у Death Stranding 2', 'Гравці знайшли секрет у Death Stranding 2

Спільнота Death Stranding 2 виявила прихований секрет, про який не говорили розробники.', 'https://www.gamesindustry.biz/img/72e6921d0c.jpg', '2026-11-05 06:31:00+02', '2026-11-05 13:37:00+02', 'published', 5, 4),
  (152, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/dd04cb7749', 'Cyberpunk 2077 подешевшала в Steam', 'Cyberpunk 2077 подешевшала в Steam

У Steam діє знижка на Cyberpunk 2077. Акція триватиме кілька днів.', 'https://ugames.org/img/dd04cb7749.jpg', '2026-11-05 12:32:00+02', '2026-11-05 18:44:00+02', 'published', 4, 4),
  (153, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/836a79ba6a', 'Показали новий трейлер Black Myth: Wukong', 'Показали новий трейлер Black Myth: Wukong

Студія опублікувала свіжий трейлер Black Myth: Wukong, у ньому видно нові локації та геймплей.', 'https://mezha.media/img/836a79ba6a.jpg', '2026-11-06 08:05:00+02', '2026-11-06 17:16:00+02', 'published', 1, 5),
  (154, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/8c9335f9ad', 'Helldivers 2 подешевшала в Steam', 'Helldivers 2 подешевшала в Steam

У Steam діє знижка на Helldivers 2. Акція триватиме кілька днів.', 'https://t.me/img/8c9335f9ad.jpg', '2026-11-06 01:07:00+02', '2026-11-06 10:11:00+02', 'published', 4, 9),
  (155, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/12e87d294b', 'Рекорд онлайну в Diablo IV', 'Рекорд онлайну в Diablo IV

За даними SteamDB, у Diablo IV зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/12e87d294b.jpg', '2026-11-06 13:47:00+02', '2026-11-06 20:05:00+02', 'published', 1, 5),
  (156, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/57bc871480', 'Diablo IV: названо дату релізу нового контенту', 'Diablo IV: названо дату релізу нового контенту

Автори Diablo IV назвали дату виходу нового контенту та показали короткий ролик.', 'https://nintendoeverything.com/img/57bc871480.jpg', '2026-11-06 07:29:00+02', '2026-11-06 10:19:00+02', 'published', 2, 10),
  (157, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/b2b688a233', 'Анонсовано нове DLC для Elden Ring', 'Анонсовано нове DLC для Elden Ring

Для Elden Ring анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/b2b688a233.jpg', '2026-11-07 07:02:00+02', '2026-11-07 13:52:00+02', 'published', 3, 9),
  (158, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/9c60831934', 'Гравці знайшли секрет у Elden Ring', 'Гравці знайшли секрет у Elden Ring

Спільнота Elden Ring виявила прихований секрет, про який не говорили розробники.', 'https://mezha.media/img/9c60831934.jpg', '2026-11-07 13:27:00+02', '2026-11-07 17:05:00+02', 'published', 2, 10),
  (159, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/5170ea6296', 'Показали новий трейлер Diablo IV', 'Показали новий трейлер Diablo IV

Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', 'https://kotaku.com/img/5170ea6296.jpg', '2026-11-07 15:54:00+02', '2026-11-07 20:52:00+02', 'published', 1, 7),
  (160, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/0271886570', 'Вийшов патч для Valorant', 'Вийшов патч для Valorant

Вийшов патч для Valorant: розробники виправили помилки й покращили продуктивність.', 'https://www.gamedeveloper.com/img/0271886570.jpg', '2026-11-07 07:26:00+02', '2026-11-07 07:40:00+02', 'published', 2, 7),
  (161, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/d87b8af7fd', 'Hollow Knight: Silksong отримала велике оновлення', 'Hollow Knight: Silksong отримала велике оновлення

Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', 'https://www.rockpapershotgun.com/img/d87b8af7fd.jpg', '2026-11-07 10:09:00+02', '2026-11-07 14:33:00+02', 'published', 2, 5),
  (162, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/1abce92b2a', 'Рекорд онлайну в Rust', 'Рекорд онлайну в Rust

За даними SteamDB, у Rust зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/1abce92b2a.jpg', '2026-11-07 02:52:00+02', '2026-11-07 12:44:00+02', 'published', 2, 10),
  (163, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/0045ac735b', 'Рекорд онлайну в Cyberpunk 2077', 'Рекорд онлайну в Cyberpunk 2077

За даними SteamDB, у Cyberpunk 2077 зафіксували новий рекорд одночасних гравців.', 'https://feeds.arstechnica.com/img/0045ac735b.jpg', '2026-11-08 02:38:00+02', '2026-11-08 10:02:00+02', 'published', 5, 5),
  (164, (SELECT source_id FROM source WHERE code = 'gamingonlinux'), 'https://www.gamingonlinux.com/news/7c7979ec22', 'Fortnite подешевшала в Steam', 'Fortnite подешевшала в Steam

У Steam діє знижка на Fortnite. Акція триватиме кілька днів.', 'https://www.gamingonlinux.com/img/7c7979ec22.jpg', '2026-11-08 00:21:00+02', '2026-11-08 08:29:00+02', 'published', 3, 6),
  (165, (SELECT source_id FROM source WHERE code = 'pcgamesn'), 'https://www.pcgamesn.com/news/0c0d5f10d6', 'Показали новий трейлер Terraria', 'Показали новий трейлер Terraria

Студія опублікувала свіжий трейлер Terraria, у ньому видно нові локації та геймплей.', 'https://www.pcgamesn.com/img/0c0d5f10d6.jpg', '2026-11-08 07:13:00+02', '2026-11-08 10:05:00+02', 'published', 1, 4),
  (166, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/3896be42e5', 'Battlefield 6: названо дату релізу нового контенту', 'Battlefield 6: названо дату релізу нового контенту

Автори Battlefield 6 назвали дату виходу нового контенту та показали короткий ролик.', 'https://t.me/img/3896be42e5.jpg', '2026-11-08 10:51:00+02', '2026-11-08 12:05:00+02', 'published', 2, 8),
  (167, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/361aabc2ca', 'Valorant: названо дату релізу нового контенту', 'Valorant: названо дату релізу нового контенту

Автори Valorant назвали дату виходу нового контенту та показали короткий ролик.', 'https://feeds.arstechnica.com/img/361aabc2ca.jpg', '2026-11-09 02:23:00+02', '2026-11-09 10:29:00+02', 'published', 4, 5),
  (168, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/864633de7c', 'Dota 2 отримала велике оновлення', 'Dota 2 отримала велике оновлення

Розробники випустили оновлення для Dota 2: виправлення, баланс і нові можливості.', 'https://www.destructoid.com/img/864633de7c.jpg', '2026-11-09 11:45:00+02', '2026-11-09 14:28:00+02', 'published', 2, 4),
  (169, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/3ec8874933', 'Вийшов патч для Ghost of Yotei', 'Вийшов патч для Ghost of Yotei

Вийшов патч для Ghost of Yotei: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/3ec8874933.jpg', '2026-11-09 08:58:00+02', '2026-11-09 12:50:00+02', 'published', 1, 5),
  (170, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/1d4db82178', 'Анонсовано нове DLC для Baldur''s Gate 3', 'Для Baldur''s Gate 3 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://nachasi.com/img/1d4db82178.jpg', '2026-11-03 03:25:55+02', '2026-11-03 17:52:55+02', 'seen', 3, 6),
  (171, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/de9439ca86', 'Анонсовано нове DLC для Death Stranding 2', 'Для Death Stranding 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://nintendoeverything.com/img/de9439ca86.jpg', '2026-11-01 19:21:41+02', '2026-11-02 06:27:41+02', 'seen', 1, 8),
  (172, (SELECT source_id FROM source WHERE code = 'esportsinsider'), 'https://esportsinsider.com/news/3287c84dd0', 'Показали новий трейлер Death Stranding 2', 'Студія опублікувала свіжий трейлер Death Stranding 2, у ньому видно нові локації та геймплей.', 'https://esportsinsider.com/img/3287c84dd0.jpg', '2026-11-18 05:45:34+02', '2026-11-18 10:08:34+02', 'seen', 1, 5),
  (173, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/ca793d4c01', 'Call of Duty отримала велике оновлення', 'Розробники випустили оновлення для Call of Duty: виправлення, баланс і нові можливості.', 'https://playua.net/img/ca793d4c01.jpg', '2026-11-07 17:29:04+02', '2026-11-08 02:32:04+02', 'rejected', 2, 1),
  (174, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/f5f93fe586', 'Lethal Company: названо дату релізу нового контенту', 'Автори Lethal Company назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.gamedeveloper.com/img/f5f93fe586.jpg', '2026-10-26 12:24:06+02', '2026-10-26 14:41:06+02', 'seen', 1, 5),
  (175, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/a969a288f2', 'Анонсовано нове DLC для Black Myth: Wukong', 'Для Black Myth: Wukong анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://feeds.arstechnica.com/img/a969a288f2.jpg', '2026-11-03 15:55:26+02', '2026-11-03 22:18:26+02', 'seen', 3, 5),
  (176, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/0e94886fde', 'Battlefield 6 подешевшала в Steam', 'У Steam діє знижка на Battlefield 6. Акція триватиме кілька днів.', 'https://playua.net/img/0e94886fde.jpg', '2026-11-12 17:08:02+02', '2026-11-12 23:27:02+02', 'seen', 1, 0),
  (177, (SELECT source_id FROM source WHERE code = 'gamesindustry'), 'https://www.gamesindustry.biz/news/56dd09615b', 'Subnautica 2 подешевшала в Steam', 'У Steam діє знижка на Subnautica 2. Акція триватиме кілька днів.', 'https://www.gamesindustry.biz/img/56dd09615b.jpg', '2026-11-17 09:32:47+02', '2026-11-17 18:28:47+02', 'seen', 2, 0),
  (178, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/00825689b5', 'Показали новий трейлер Palworld', 'Студія опублікувала свіжий трейлер Palworld, у ньому видно нові локації та геймплей.', 'https://playua.net/img/00825689b5.jpg', '2026-11-13 11:58:10+02', '2026-11-13 22:59:10+02', 'seen', 1, 6),
  (179, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/4ad80d8a9e', 'Гравці знайшли секрет у Ghost of Yotei', 'Спільнота Ghost of Yotei виявила прихований секрет, про який не говорили розробники.', 'https://www.pushsquare.com/img/4ad80d8a9e.jpg', '2026-11-15 05:35:43+02', '2026-11-15 11:29:43+02', 'seen', 3, 4),
  (180, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/854f2a0b0b', 'Black Myth: Wukong отримала велике оновлення', 'Розробники випустили оновлення для Black Myth: Wukong: виправлення, баланс і нові можливості.', 'https://t.me/img/854f2a0b0b.jpg', '2026-11-02 07:06:39+02', '2026-11-02 15:59:39+02', 'rejected', 1, 6),
  (181, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/22b5ae8e24', 'Dota 2: названо дату релізу нового контенту', 'Автори Dota 2 назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.eurogamer.net/img/22b5ae8e24.jpg', '2026-11-12 18:06:06+02', '2026-11-12 21:31:06+02', 'rejected', 1, 5),
  (182, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/f9c7e4c051', 'Civilization VII: названо дату релізу нового контенту', 'Автори Civilization VII назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.pcgamer.com/img/f9c7e4c051.jpg', '2026-11-11 16:53:36+02', '2026-11-11 23:05:36+02', 'seen', 1, 3),
  (183, (SELECT source_id FROM source WHERE code = 'nintendolife'), 'https://www.nintendolife.com/news/d247732d91', 'Cyberpunk 2077: названо дату релізу нового контенту', 'Автори Cyberpunk 2077 назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.nintendolife.com/img/d247732d91.jpg', '2026-11-08 12:59:44+02', '2026-11-09 00:23:44+02', 'seen', 1, 8),
  (184, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/31529878fc', 'Вийшов патч для Call of Duty', 'Вийшов патч для Call of Duty: розробники виправили помилки й покращили продуктивність.', 'https://www.destructoid.com/img/31529878fc.jpg', '2026-10-31 15:58:22+02', '2026-10-31 17:41:22+02', 'seen', 3, 3),
  (185, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/38d2884c08', 'Рекорд онлайну в Diablo IV', 'За даними SteamDB, у Diablo IV зафіксували новий рекорд одночасних гравців.', 'https://www.dexerto.com/img/38d2884c08.jpg', '2026-11-04 18:25:34+02', '2026-11-05 08:06:34+02', 'seen', 1, 6),
  (186, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/c255f75641', 'Анонсовано нове DLC для Cyberpunk 2077', 'Для Cyberpunk 2077 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/c255f75641.jpg', '2026-11-13 01:28:47+02', '2026-11-13 10:40:47+02', 'seen', 1, 1),
  (187, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/adc240321a', 'Анонсовано нове DLC для Battlefield 6', 'Для Battlefield 6 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://playua.net/img/adc240321a.jpg', '2026-10-26 10:50:49+02', '2026-10-26 16:31:49+02', 'seen', 1, 3),
  (188, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/224cec3ea3', 'Гравці знайшли секрет у Subnautica 2', 'Спільнота Subnautica 2 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/224cec3ea3.jpg', '2026-11-18 04:27:54+02', '2026-11-18 17:44:54+02', 'seen', 1, 0),
  (189, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/a104683660', 'Dota 2: названо дату релізу нового контенту', 'Автори Dota 2 назвали дату виходу нового контенту та показали короткий ролик.', 'https://insider-gaming.com/img/a104683660.jpg', '2026-11-04 23:09:32+02', '2026-11-05 01:57:32+02', 'rejected', 4, 4),
  (190, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/20632aa600', 'Baldur''s Gate 3 подешевшала в Steam', 'У Steam діє знижка на Baldur''s Gate 3. Акція триватиме кілька днів.', 'https://www.gamespot.com/img/20632aa600.jpg', '2026-11-15 01:23:46+02', '2026-11-15 15:58:46+02', 'seen', 1, 5),
  (191, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/b2070845dd', 'Subnautica 2 отримала велике оновлення', 'Розробники випустили оновлення для Subnautica 2: виправлення, баланс і нові можливості.', 'https://ugames.org/img/b2070845dd.jpg', '2026-11-14 15:10:59+02', '2026-11-15 02:10:59+02', 'seen', 1, 7),
  (192, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/1f5bfd167f', 'Рекорд онлайну в Fortnite', 'За даними SteamDB, у Fortnite зафіксували новий рекорд одночасних гравців.', 'https://www.gamedeveloper.com/img/1f5bfd167f.jpg', '2026-11-07 05:47:52+02', '2026-11-07 12:59:52+02', 'seen', 2, 1),
  (193, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/8ef0d4ba2e', 'Гравці знайшли секрет у S.T.A.L.K.E.R. 2', 'Спільнота S.T.A.L.K.E.R. 2 виявила прихований секрет, про який не говорили розробники.', 'https://www.polygon.com/img/8ef0d4ba2e.jpg', '2026-11-02 07:22:41+02', '2026-11-02 07:53:41+02', 'seen', 2, 5),
  (194, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/6339cf40a7', 'Вийшов патч для Civilization VII', 'Вийшов патч для Civilization VII: розробники виправили помилки й покращили продуктивність.', 'https://itc.ua/img/6339cf40a7.jpg', '2026-11-17 05:51:16+02', '2026-11-17 18:08:16+02', 'rejected', 2, 6),
  (195, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/5b9a5f3d57', 'Рекорд онлайну в Rust', 'За даними SteamDB, у Rust зафіксували новий рекорд одночасних гравців.', 'https://www.eurogamer.net/img/5b9a5f3d57.jpg', '2026-11-06 15:49:14+02', '2026-11-06 19:20:14+02', 'seen', 1, 4),
  (196, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/0c99d706fe', 'Рекорд онлайну в Starfield', 'За даними SteamDB, у Starfield зафіксували новий рекорд одночасних гравців.', 'https://www.polygon.com/img/0c99d706fe.jpg', '2026-10-31 13:08:47+02', '2026-10-31 18:13:47+02', 'seen', 1, 3),
  (197, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/d6c230cc55', 'Рекорд онлайну в Baldur''s Gate 3', 'За даними SteamDB, у Baldur''s Gate 3 зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/d6c230cc55.jpg', '2026-10-29 06:41:43+02', '2026-10-29 10:30:43+02', 'seen', 2, 7),
  (198, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/267015d666', 'Рекорд онлайну в Elden Ring', 'За даними SteamDB, у Elden Ring зафіксували новий рекорд одночасних гравців.', 'https://itc.ua/img/267015d666.jpg', '2026-11-14 09:08:14+02', '2026-11-14 23:05:14+02', 'seen', 1, 4),
  (199, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/f4f20fdb6b', 'Показали новий трейлер Cyberpunk 2077', 'Студія опублікувала свіжий трейлер Cyberpunk 2077, у ньому видно нові локації та геймплей.', 'https://www.videogameschronicle.com/img/f4f20fdb6b.jpg', '2026-11-18 11:37:41+02', '2026-11-18 21:46:41+02', 'seen', 1, 3),
  (200, (SELECT source_id FROM source WHERE code = 'gameinformer'), 'https://gameinformer.com/news/f793138a2e', 'Terraria подешевшала в Steam', 'У Steam діє знижка на Terraria. Акція триватиме кілька днів.', 'https://gameinformer.com/img/f793138a2e.jpg', '2026-11-05 13:26:35+02', '2026-11-05 18:33:35+02', 'rejected', 1, 1);
INSERT INTO article (article_id, source_id, url_norm, title, content, image_url, published_at, fetched_at, status, buzz, viral_score) VALUES
  (201, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/057aeb6be2', 'Показали новий трейлер Counter-Strike 2', 'Студія опублікувала свіжий трейлер Counter-Strike 2, у ньому видно нові локації та геймплей.', 'https://mezha.media/img/057aeb6be2.jpg', '2026-10-28 05:59:31+02', '2026-10-28 17:09:31+02', 'seen', 1, 3),
  (202, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/57ccffbcc0', 'Анонсовано нове DLC для Schedule I', 'Для Schedule I анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.dexerto.com/img/57ccffbcc0.jpg', '2026-11-06 07:07:14+02', '2026-11-06 10:47:14+02', 'rejected', 1, 1),
  (203, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/02a3f3c838', 'Dota 2 подешевшала в Steam', 'У Steam діє знижка на Dota 2. Акція триватиме кілька днів.', 'https://mezha.media/img/02a3f3c838.jpg', '2026-11-18 23:44:50+02', '2026-11-19 08:23:50+02', 'rejected', 1, 3),
  (204, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/8dae18abb4', 'Black Myth: Wukong отримала велике оновлення', 'Розробники випустили оновлення для Black Myth: Wukong: виправлення, баланс і нові можливості.', 'https://t.me/img/8dae18abb4.jpg', '2026-11-01 03:02:49+02', '2026-11-01 10:27:49+02', 'seen', 1, 8),
  (205, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/fd9eb4d1c3', 'Вийшов патч для Dying Light', 'Вийшов патч для Dying Light: розробники виправили помилки й покращили продуктивність.', 'https://ugames.org/img/fd9eb4d1c3.jpg', '2026-11-14 23:19:17+02', '2026-11-15 03:00:17+02', 'rejected', 1, 1),
  (206, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/0293864e61', 'Вийшов патч для Lethal Company', 'Вийшов патч для Lethal Company: розробники виправили помилки й покращили продуктивність.', 'https://dotesports.com/img/0293864e61.jpg', '2026-11-16 14:11:54+02', '2026-11-17 02:23:54+02', 'seen', 2, 5),
  (207, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/e818360fd2', 'Анонсовано нове DLC для Lethal Company', 'Для Lethal Company анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://mezha.media/img/e818360fd2.jpg', '2026-10-26 23:06:38+02', '2026-10-27 05:57:38+02', 'rejected', 1, 7),
  (208, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/1ee8d2406c', 'The Sims 4 подешевшала в Steam', 'У Steam діє знижка на The Sims 4. Акція триватиме кілька днів.', 'https://t.me/img/1ee8d2406c.jpg', '2026-10-26 02:06:05+02', '2026-10-26 13:16:05+02', 'rejected', 1, 5),
  (209, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/6e2306f0c0', 'Call of Duty: названо дату релізу нового контенту', 'Автори Call of Duty назвали дату виходу нового контенту та показали короткий ролик.', 'https://t.me/img/6e2306f0c0.jpg', '2026-10-30 00:50:02+02', '2026-10-30 06:57:02+02', 'rejected', 1, 5),
  (210, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/5ead70e8e1', 'Warframe отримала велике оновлення', 'Розробники випустили оновлення для Warframe: виправлення, баланс і нові можливості.', 'https://www.pushsquare.com/img/5ead70e8e1.jpg', '2026-10-28 23:49:52+02', '2026-10-29 12:18:52+02', 'seen', 1, 8),
  (211, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/ddc4d0af78', 'Анонсовано нове DLC для Rust', 'Для Rust анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://feeds.ign.com/img/ddc4d0af78.jpg', '2026-11-04 13:25:18+02', '2026-11-05 03:42:18+02', 'seen', 2, 3),
  (212, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/7ecccf8dec', 'Battlefield 6 отримала велике оновлення', 'Розробники випустили оновлення для Battlefield 6: виправлення, баланс і нові можливості.', 'https://ugames.org/img/7ecccf8dec.jpg', '2026-11-05 10:58:10+02', '2026-11-05 16:52:10+02', 'rejected', 3, 5),
  (213, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/95f986f20f', 'Вийшов патч для Stardew Valley', 'Вийшов патч для Stardew Valley: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/95f986f20f.jpg', '2026-11-15 16:14:44+02', '2026-11-15 20:30:44+02', 'seen', 1, 2),
  (214, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/b5e900771d', 'Black Myth: Wukong отримала велике оновлення', 'Розробники випустили оновлення для Black Myth: Wukong: виправлення, баланс і нові можливості.', 'https://mezha.media/img/b5e900771d.jpg', '2026-11-07 11:18:42+02', '2026-11-07 15:39:42+02', 'seen', 1, 4),
  (215, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/85398d48c0', 'Counter-Strike 2 отримала велике оновлення', 'Розробники випустили оновлення для Counter-Strike 2: виправлення, баланс і нові можливості.', 'https://itc.ua/img/85398d48c0.jpg', '2026-11-11 08:39:54+02', '2026-11-11 11:09:54+02', 'rejected', 1, 7),
  (216, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/f0daf7fc0a', 'Анонсовано нове DLC для Counter-Strike 2', 'Для Counter-Strike 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://playua.net/img/f0daf7fc0a.jpg', '2026-11-08 01:26:51+02', '2026-11-08 06:36:51+02', 'rejected', 1, 4),
  (217, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/1370f596e5', 'Гравці знайшли секрет у Dying Light', 'Спільнота Dying Light виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/1370f596e5.jpg', '2026-11-17 00:10:44+02', '2026-11-17 11:05:44+02', 'rejected', 2, 2),
  (218, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/fba339b8ae', 'Показали новий трейлер Death Stranding 2', 'Студія опублікувала свіжий трейлер Death Stranding 2, у ньому видно нові локації та геймплей.', 'https://feeds.arstechnica.com/img/fba339b8ae.jpg', '2026-11-06 06:06:11+02', '2026-11-06 13:22:11+02', 'seen', 1, 3),
  (219, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/f34b60e376', 'Вийшов патч для Cyberpunk 2077', 'Вийшов патч для Cyberpunk 2077: розробники виправили помилки й покращили продуктивність.', 'https://www.pcgamer.com/img/f34b60e376.jpg', '2026-11-05 01:13:03+02', '2026-11-05 08:36:03+02', 'rejected', 1, 5),
  (220, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/ac13cc2bd0', 'Гравці знайшли секрет у Elden Ring', 'Спільнота Elden Ring виявила прихований секрет, про який не говорили розробники.', 'https://www.pushsquare.com/img/ac13cc2bd0.jpg', '2026-11-11 21:22:14+02', '2026-11-12 11:25:14+02', 'rejected', 2, 3),
  (221, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/13ff3c1d9f', 'Starfield: названо дату релізу нового контенту', 'Автори Starfield назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.shacknews.com/img/13ff3c1d9f.jpg', '2026-10-27 16:20:13+02', '2026-10-28 06:25:13+02', 'seen', 1, 2),
  (222, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/c3c072a968', 'Вийшов патч для The Sims 4', 'Вийшов патч для The Sims 4: розробники виправили помилки й покращили продуктивність.', 'https://www.dexerto.com/img/c3c072a968.jpg', '2026-11-06 03:52:58+02', '2026-11-06 07:28:58+02', 'rejected', 1, 0),
  (223, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/e3eaae19fc', 'Рекорд онлайну в Stardew Valley', 'За даними SteamDB, у Stardew Valley зафіксували новий рекорд одночасних гравців.', 'https://www.eurogamer.net/img/e3eaae19fc.jpg', '2026-11-05 05:56:31+02', '2026-11-05 20:15:31+02', 'seen', 1, 2),
  (224, (SELECT source_id FROM source WHERE code = 'windowscentral'), 'https://www.windowscentral.com/news/c1986ff198', 'Valorant отримала велике оновлення', 'Розробники випустили оновлення для Valorant: виправлення, баланс і нові можливості.', 'https://www.windowscentral.com/img/c1986ff198.jpg', '2026-10-31 06:52:19+02', '2026-10-31 19:02:19+02', 'seen', 2, 7),
  (225, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/d0a8d66bd0', 'Call of Duty подешевшала в Steam', 'У Steam діє знижка на Call of Duty. Акція триватиме кілька днів.', 'https://t.me/img/d0a8d66bd0.jpg', '2026-10-29 04:58:17+02', '2026-10-29 07:51:17+02', 'rejected', 3, 6),
  (226, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/d322112907', 'Рекорд онлайну в Fortnite', 'За даними SteamDB, у Fortnite зафіксували новий рекорд одночасних гравців.', 'https://nachasi.com/img/d322112907.jpg', '2026-11-12 09:24:10+02', '2026-11-12 23:28:10+02', 'seen', 1, 6),
  (227, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/3202178b97', 'Показали новий трейлер Warframe', 'Студія опублікувала свіжий трейлер Warframe, у ньому видно нові локації та геймплей.', 'https://t.me/img/3202178b97.jpg', '2026-11-07 09:23:14+02', '2026-11-07 18:55:14+02', 'rejected', 2, 3),
  (228, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/30acfd1c64', 'Ghost of Yotei отримала велике оновлення', 'Розробники випустили оновлення для Ghost of Yotei: виправлення, баланс і нові можливості.', 'https://www.gamedeveloper.com/img/30acfd1c64.jpg', '2026-11-18 10:04:13+02', '2026-11-18 20:41:13+02', 'seen', 1, 1),
  (229, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/5c86fa4833', 'Dying Light: названо дату релізу нового контенту', 'Автори Dying Light назвали дату виходу нового контенту та показали короткий ролик.', 'https://dotesports.com/img/5c86fa4833.jpg', '2026-10-26 07:40:35+02', '2026-10-26 16:14:35+02', 'seen', 4, 4),
  (230, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/eaecac35f3', 'Рекорд онлайну в Marvel Rivals', 'За даними SteamDB, у Marvel Rivals зафіксували новий рекорд одночасних гравців.', 'https://insider-gaming.com/img/eaecac35f3.jpg', '2026-11-17 09:11:04+02', '2026-11-17 18:07:04+02', 'seen', 1, 1),
  (231, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/4965c0a67a', 'Valorant отримала велике оновлення', 'Розробники випустили оновлення для Valorant: виправлення, баланс і нові можливості.', 'https://www.polygon.com/img/4965c0a67a.jpg', '2026-10-29 22:55:15+02', '2026-10-30 02:30:15+02', 'rejected', 1, 6),
  (232, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/6a0fb9c000', 'Stardew Valley: названо дату релізу нового контенту', 'Автори Stardew Valley назвали дату виходу нового контенту та показали короткий ролик.', 'https://feeds.ign.com/img/6a0fb9c000.jpg', '2026-11-10 20:27:35+02', '2026-11-11 02:29:35+02', 'rejected', 1, 7),
  (233, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/1e93cb34cb', 'Рекорд онлайну в Hollow Knight: Silksong', 'За даними SteamDB, у Hollow Knight: Silksong зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/1e93cb34cb.jpg', '2026-11-06 00:08:38+02', '2026-11-06 03:40:38+02', 'seen', 1, 3),
  (234, (SELECT source_id FROM source WHERE code = 'gematsu'), 'https://www.gematsu.com/news/a700d3622e', 'Вийшов патч для Call of Duty', 'Вийшов патч для Call of Duty: розробники виправили помилки й покращили продуктивність.', 'https://www.gematsu.com/img/a700d3622e.jpg', '2026-10-25 15:19:29+02', '2026-10-25 17:16:29+02', 'seen', 1, 1),
  (235, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/5a1dd34f31', 'Вийшов патч для Subnautica 2', 'Вийшов патч для Subnautica 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/5a1dd34f31.jpg', '2026-10-30 20:26:04+02', '2026-10-30 21:39:04+02', 'seen', 1, 0),
  (236, (SELECT source_id FROM source WHERE code = 'esportsinsider'), 'https://esportsinsider.com/news/102055c304', 'Показали новий трейлер Hollow Knight: Silksong', 'Студія опублікувала свіжий трейлер Hollow Knight: Silksong, у ньому видно нові локації та геймплей.', 'https://esportsinsider.com/img/102055c304.jpg', '2026-11-03 00:46:52+02', '2026-11-03 12:29:52+02', 'seen', 1, 0),
  (237, (SELECT source_id FROM source WHERE code = 'pcgamesn'), 'https://www.pcgamesn.com/news/326e3f2b8f', 'Анонсовано нове DLC для Hollow Knight: Silksong', 'Для Hollow Knight: Silksong анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.pcgamesn.com/img/326e3f2b8f.jpg', '2026-11-11 15:27:29+02', '2026-11-12 05:42:29+02', 'seen', 2, 1),
  (238, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/77c7f1c780', 'Гравці знайшли секрет у Starfield', 'Спільнота Starfield виявила прихований секрет, про який не говорили розробники.', 'https://www.gamespot.com/img/77c7f1c780.jpg', '2026-10-27 02:04:56+02', '2026-10-27 10:52:56+02', 'rejected', 2, 5),
  (239, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/0b48351296', 'Call of Duty: названо дату релізу нового контенту', 'Автори Call of Duty назвали дату виходу нового контенту та показали короткий ролик.', 'https://nachasi.com/img/0b48351296.jpg', '2026-11-02 08:28:39+02', '2026-11-02 17:18:39+02', 'seen', 1, 6),
  (240, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/3c973cd8a6', 'Baldur''s Gate 3 подешевшала в Steam', 'У Steam діє знижка на Baldur''s Gate 3. Акція триватиме кілька днів.', 'https://t.me/img/3c973cd8a6.jpg', '2026-10-26 12:59:01+02', '2026-10-26 16:29:01+02', 'seen', 1, 7),
  (241, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/9a6e31979e', 'Valorant: названо дату релізу нового контенту', 'Автори Valorant назвали дату виходу нового контенту та показали короткий ролик.', 'https://t.me/img/9a6e31979e.jpg', '2026-11-17 00:51:56+02', '2026-11-17 07:37:56+02', 'seen', 1, 7),
  (242, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/f055bdb036', 'Показали новий трейлер Black Myth: Wukong', 'Студія опублікувала свіжий трейлер Black Myth: Wukong, у ньому видно нові локації та геймплей.', 'https://t.me/img/f055bdb036.jpg', '2026-11-09 00:26:58+02', '2026-11-09 01:17:58+02', 'seen', 2, 3),
  (243, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/c97b9ace32', 'Рекорд онлайну в Starfield', 'За даними SteamDB, у Starfield зафіксували новий рекорд одночасних гравців.', 'https://insider-gaming.com/img/c97b9ace32.jpg', '2026-11-01 15:01:04+02', '2026-11-01 17:40:04+02', 'rejected', 1, 0),
  (244, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/244f8341ed', 'Анонсовано нове DLC для Lethal Company', 'Для Lethal Company анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/244f8341ed.jpg', '2026-11-11 01:02:16+02', '2026-11-11 01:52:16+02', 'rejected', 1, 8),
  (245, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/bee2fad246', 'Гравці знайшли секрет у Marvel Rivals', 'Спільнота Marvel Rivals виявила прихований секрет, про який не говорили розробники.', 'https://itc.ua/img/bee2fad246.jpg', '2026-11-17 03:51:21+02', '2026-11-17 14:22:21+02', 'seen', 2, 7),
  (246, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/1be3e40866', 'Hollow Knight: Silksong отримала велике оновлення', 'Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', 'https://www.shacknews.com/img/1be3e40866.jpg', '2026-11-17 22:48:22+02', '2026-11-18 08:50:22+02', 'seen', 1, 7),
  (247, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/2144a9c482', 'Warframe: названо дату релізу нового контенту', 'Автори Warframe назвали дату виходу нового контенту та показали короткий ролик.', 'https://playua.net/img/2144a9c482.jpg', '2026-11-01 20:55:52+02', '2026-11-02 07:23:52+02', 'seen', 3, 4),
  (248, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/aba1c004b1', 'Рекорд онлайну в Dying Light', 'За даними SteamDB, у Dying Light зафіксували новий рекорд одночасних гравців.', 'https://www.eurogamer.net/img/aba1c004b1.jpg', '2026-11-18 01:50:20+02', '2026-11-18 10:22:20+02', 'rejected', 1, 4),
  (249, (SELECT source_id FROM source WHERE code = 'gamesindustry'), 'https://www.gamesindustry.biz/news/cd767cfbc6', 'Рекорд онлайну в Ghost of Yotei', 'За даними SteamDB, у Ghost of Yotei зафіксували новий рекорд одночасних гравців.', 'https://www.gamesindustry.biz/img/cd767cfbc6.jpg', '2026-11-11 22:43:22+02', '2026-11-12 01:55:22+02', 'seen', 4, 2),
  (250, (SELECT source_id FROM source WHERE code = 'pcgamesn'), 'https://www.pcgamesn.com/news/0a50ac3599', 'Hollow Knight: Silksong подешевшала в Steam', 'У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'https://www.pcgamesn.com/img/0a50ac3599.jpg', '2026-10-28 10:05:51+02', '2026-10-28 10:52:51+02', 'rejected', 1, 8),
  (251, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/5e9c33de69', 'Анонсовано нове DLC для Rust', 'Для Rust анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://itc.ua/img/5e9c33de69.jpg', '2026-11-07 22:45:55+02', '2026-11-08 11:47:55+02', 'seen', 2, 4),
  (252, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/f3b1773d40', 'Гравці знайшли секрет у Stardew Valley', 'Спільнота Stardew Valley виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/f3b1773d40.jpg', '2026-11-18 02:07:46+02', '2026-11-18 06:24:46+02', 'seen', 2, 1),
  (253, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/72d071a7ce', 'Valorant отримала велике оновлення', 'Розробники випустили оновлення для Valorant: виправлення, баланс і нові можливості.', 'https://www.videogameschronicle.com/img/72d071a7ce.jpg', '2026-11-01 01:47:13+02', '2026-11-01 03:38:13+02', 'seen', 2, 2),
  (254, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/ca0009af16', 'Вийшов патч для Death Stranding 2', 'Вийшов патч для Death Stranding 2: розробники виправили помилки й покращили продуктивність.', 'https://www.gamespot.com/img/ca0009af16.jpg', '2026-11-09 07:41:51+02', '2026-11-09 09:43:51+02', 'seen', 2, 6),
  (255, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/ffd2492427', 'Анонсовано нове DLC для Cyberpunk 2077', 'Для Cyberpunk 2077 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/ffd2492427.jpg', '2026-11-06 11:01:04+02', '2026-11-06 16:53:04+02', 'seen', 2, 4),
  (256, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/d63a09c87a', 'Terraria отримала велике оновлення', 'Розробники випустили оновлення для Terraria: виправлення, баланс і нові можливості.', 'https://www.pcgamer.com/img/d63a09c87a.jpg', '2026-10-25 08:30:53+02', '2026-10-25 20:48:53+02', 'seen', 2, 7),
  (257, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/a4180b1103', 'Рекорд онлайну в Hollow Knight: Silksong', 'За даними SteamDB, у Hollow Knight: Silksong зафіксували новий рекорд одночасних гравців.', 'https://ugames.org/img/a4180b1103.jpg', '2026-11-07 14:01:18+02', '2026-11-07 14:34:18+02', 'seen', 1, 0),
  (258, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/2c63acafbf', 'Вийшов патч для Elden Ring', 'Вийшов патч для Elden Ring: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/2c63acafbf.jpg', '2026-10-26 14:02:47+02', '2026-10-26 22:53:47+02', 'rejected', 3, 7),
  (259, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/b37a1ee351', 'Starfield: названо дату релізу нового контенту', 'Автори Starfield назвали дату виходу нового контенту та показали короткий ролик.', 'https://nachasi.com/img/b37a1ee351.jpg', '2026-10-29 02:21:09+02', '2026-10-29 16:53:09+02', 'rejected', 2, 2),
  (260, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/5a3ca72006', 'Вийшов патч для S.T.A.L.K.E.R. 2', 'Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/5a3ca72006.jpg', '2026-10-29 17:33:27+02', '2026-10-30 02:54:27+02', 'seen', 1, 4),
  (261, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/f0fdfab157', 'Вийшов патч для Terraria', 'Вийшов патч для Terraria: розробники виправили помилки й покращили продуктивність.', 'https://itc.ua/img/f0fdfab157.jpg', '2026-11-05 00:12:39+02', '2026-11-05 02:05:39+02', 'seen', 3, 1),
  (262, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/abe7d8bc83', 'The Sims 4: названо дату релізу нового контенту', 'Автори The Sims 4 назвали дату виходу нового контенту та показали короткий ролик.', 'https://playua.net/img/abe7d8bc83.jpg', '2026-11-03 12:29:35+02', '2026-11-04 03:06:35+02', 'seen', 1, 5),
  (263, (SELECT source_id FROM source WHERE code = 'gamerant'), 'https://gamerant.com/news/dd9c4d2983', 'Вийшов патч для Battlefield 6', 'Вийшов патч для Battlefield 6: розробники виправили помилки й покращили продуктивність.', 'https://gamerant.com/img/dd9c4d2983.jpg', '2026-11-11 18:08:39+02', '2026-11-12 08:34:39+02', 'seen', 1, 0),
  (264, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/4615706341', 'Diablo IV: названо дату релізу нового контенту', 'Автори Diablo IV назвали дату виходу нового контенту та показали короткий ролик.', 'https://t.me/img/4615706341.jpg', '2026-10-27 00:45:55+02', '2026-10-27 03:22:55+02', 'seen', 1, 1),
  (265, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/fffde41787', 'Показали новий трейлер Helldivers 2', 'Студія опублікувала свіжий трейлер Helldivers 2, у ньому видно нові локації та геймплей.', 'https://playua.net/img/fffde41787.jpg', '2026-11-01 01:50:04+02', '2026-11-01 16:39:04+02', 'seen', 2, 0),
  (266, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/4df1500e57', 'Вийшов патч для Counter-Strike 2', 'Вийшов патч для Counter-Strike 2: розробники виправили помилки й покращили продуктивність.', 'https://itc.ua/img/4df1500e57.jpg', '2026-11-10 04:08:02+02', '2026-11-10 17:57:02+02', 'seen', 2, 3),
  (267, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/3d0d41c176', 'Гравці знайшли секрет у Death Stranding 2', 'Спільнота Death Stranding 2 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/3d0d41c176.jpg', '2026-10-27 12:55:26+02', '2026-10-27 18:16:26+02', 'seen', 2, 2),
  (268, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/72ea235ad1', 'Анонсовано нове DLC для Helldivers 2', 'Для Helldivers 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://itc.ua/img/72ea235ad1.jpg', '2026-10-31 02:45:46+02', '2026-10-31 11:08:46+02', 'seen', 2, 2),
  (269, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/1f8587fc9c', 'Вийшов патч для Death Stranding 2', 'Вийшов патч для Death Stranding 2: розробники виправили помилки й покращили продуктивність.', 'https://ugames.org/img/1f8587fc9c.jpg', '2026-11-16 06:04:50+02', '2026-11-16 19:15:50+02', 'seen', 1, 6),
  (270, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/7b4997267e', 'Гравці знайшли секрет у The Sims 4', 'Спільнота The Sims 4 виявила прихований секрет, про який не говорили розробники.', 'https://playua.net/img/7b4997267e.jpg', '2026-10-30 08:43:50+02', '2026-10-30 15:13:50+02', 'rejected', 1, 1),
  (271, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/6aa96e04d2', 'Показали новий трейлер Baldur''s Gate 3', 'Студія опублікувала свіжий трейлер Baldur''s Gate 3, у ньому видно нові локації та геймплей.', 'https://t.me/img/6aa96e04d2.jpg', '2026-11-04 11:41:25+02', '2026-11-04 21:25:25+02', 'seen', 2, 4),
  (272, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/86ab0761c0', 'Dying Light: названо дату релізу нового контенту', 'Автори Dying Light назвали дату виходу нового контенту та показали короткий ролик.', 'https://mezha.media/img/86ab0761c0.jpg', '2026-11-05 00:39:03+02', '2026-11-05 15:38:03+02', 'rejected', 4, 1),
  (273, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/428979f1ec', 'Показали новий трейлер Schedule I', 'Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'https://www.gamesradar.com/img/428979f1ec.jpg', '2026-11-16 13:33:46+02', '2026-11-16 18:43:46+02', 'seen', 1, 8),
  (274, (SELECT source_id FROM source WHERE code = 'pcgamesn'), 'https://www.pcgamesn.com/news/e11671e6b5', 'Показали новий трейлер Black Myth: Wukong', 'Студія опублікувала свіжий трейлер Black Myth: Wukong, у ньому видно нові локації та геймплей.', 'https://www.pcgamesn.com/img/e11671e6b5.jpg', '2026-11-09 15:39:58+02', '2026-11-10 05:14:58+02', 'seen', 1, 0),
  (275, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/8c78a216d9', 'Анонсовано нове DLC для Warframe', 'Для Warframe анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/8c78a216d9.jpg', '2026-10-30 19:16:02+02', '2026-10-31 06:14:02+02', 'seen', 1, 1),
  (276, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/e2597f2e3c', 'Анонсовано нове DLC для Baldur''s Gate 3', 'Для Baldur''s Gate 3 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.dexerto.com/img/e2597f2e3c.jpg', '2026-11-05 21:04:30+02', '2026-11-06 07:16:30+02', 'seen', 2, 0),
  (277, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/ff49432222', 'Анонсовано нове DLC для Cyberpunk 2077', 'Для Cyberpunk 2077 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://itc.ua/img/ff49432222.jpg', '2026-11-12 09:40:38+02', '2026-11-12 18:56:38+02', 'seen', 1, 3),
  (278, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/4a731b7300', 'Показали новий трейлер Baldur''s Gate 3', 'Студія опублікувала свіжий трейлер Baldur''s Gate 3, у ньому видно нові локації та геймплей.', 'https://www.pushsquare.com/img/4a731b7300.jpg', '2026-11-15 09:12:29+02', '2026-11-15 10:32:29+02', 'seen', 1, 4),
  (279, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/b30d32f6e3', 'Вийшов патч для Cyberpunk 2077', 'Вийшов патч для Cyberpunk 2077: розробники виправили помилки й покращили продуктивність.', 'https://mezha.media/img/b30d32f6e3.jpg', '2026-11-02 06:39:17+02', '2026-11-02 08:40:17+02', 'seen', 1, 4),
  (280, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/ed4f46bc0b', 'Гравці знайшли секрет у Cyberpunk 2077', 'Спільнота Cyberpunk 2077 виявила прихований секрет, про який не говорили розробники.', 'https://nintendoeverything.com/img/ed4f46bc0b.jpg', '2026-10-31 03:33:46+02', '2026-10-31 06:22:46+02', 'seen', 4, 0),
  (281, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/929c1f6cd1', 'Рекорд онлайну в Cyberpunk 2077', 'За даними SteamDB, у Cyberpunk 2077 зафіксували новий рекорд одночасних гравців.', 'https://ugames.org/img/929c1f6cd1.jpg', '2026-11-02 08:33:34+02', '2026-11-02 09:05:34+02', 'seen', 2, 0),
  (282, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/a801c55efb', 'Вийшов патч для Dota 2', 'Вийшов патч для Dota 2: розробники виправили помилки й покращили продуктивність.', 'https://www.destructoid.com/img/a801c55efb.jpg', '2026-11-06 05:13:28+02', '2026-11-06 13:16:28+02', 'seen', 1, 7),
  (283, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/389aebba45', 'Анонсовано нове DLC для Hades II', 'Для Hades II анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/389aebba45.jpg', '2026-11-12 21:48:52+02', '2026-11-13 02:58:52+02', 'rejected', 1, 0),
  (284, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/4a295bd0e2', 'Вийшов патч для The Sims 4', 'Вийшов патч для The Sims 4: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/4a295bd0e2.jpg', '2026-11-10 03:36:44+02', '2026-11-10 13:44:44+02', 'seen', 4, 0),
  (285, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/c83d3c24ce', 'Анонсовано нове DLC для Valorant', 'Для Valorant анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.vg247.com/img/c83d3c24ce.jpg', '2026-11-12 07:04:28+02', '2026-11-12 09:22:28+02', 'seen', 1, 5),
  (286, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/2ab7b9dd79', 'Warframe: названо дату релізу нового контенту', 'Автори Warframe назвали дату виходу нового контенту та показали короткий ролик.', 'https://feeds.ign.com/img/2ab7b9dd79.jpg', '2026-11-14 23:43:31+02', '2026-11-15 14:12:31+02', 'seen', 1, 6),
  (287, (SELECT source_id FROM source WHERE code = 'esportsinsider'), 'https://esportsinsider.com/news/51f927ee58', 'Subnautica 2: названо дату релізу нового контенту', 'Автори Subnautica 2 назвали дату виходу нового контенту та показали короткий ролик.', 'https://esportsinsider.com/img/51f927ee58.jpg', '2026-11-11 03:01:12+02', '2026-11-11 13:17:12+02', 'seen', 1, 1),
  (288, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/62884c6448', 'Вийшов патч для Hollow Knight: Silksong', 'Вийшов патч для Hollow Knight: Silksong: розробники виправили помилки й покращили продуктивність.', 'https://mezha.media/img/62884c6448.jpg', '2026-11-16 19:38:49+02', '2026-11-17 04:28:49+02', 'rejected', 2, 2),
  (289, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/f7d1f6d604', 'Гравці знайшли секрет у Starfield', 'Спільнота Starfield виявила прихований секрет, про який не говорили розробники.', 'https://itc.ua/img/f7d1f6d604.jpg', '2026-11-14 17:17:06+02', '2026-11-14 18:36:06+02', 'seen', 1, 8),
  (290, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/eed4cbff52', 'Гравці знайшли секрет у Hollow Knight: Silksong', 'Спільнота Hollow Knight: Silksong виявила прихований секрет, про який не говорили розробники.', 'https://ugames.org/img/eed4cbff52.jpg', '2026-10-31 16:00:57+02', '2026-11-01 02:52:57+02', 'seen', 3, 7),
  (291, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/1fec683bc2', 'Рекорд онлайну в Diablo IV', 'За даними SteamDB, у Diablo IV зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/1fec683bc2.jpg', '2026-10-30 01:33:06+02', '2026-10-30 15:29:06+02', 'seen', 1, 1),
  (292, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/d334a90201', 'Гравці знайшли секрет у Helldivers 2', 'Спільнота Helldivers 2 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/d334a90201.jpg', '2026-11-08 05:51:52+02', '2026-11-08 18:47:52+02', 'rejected', 1, 3),
  (293, (SELECT source_id FROM source WHERE code = 'windowscentral'), 'https://www.windowscentral.com/news/9764b2cd32', 'Рекорд онлайну в Elden Ring', 'За даними SteamDB, у Elden Ring зафіксували новий рекорд одночасних гравців.', 'https://www.windowscentral.com/img/9764b2cd32.jpg', '2026-11-02 04:13:34+02', '2026-11-02 14:00:34+02', 'seen', 2, 8),
  (294, (SELECT source_id FROM source WHERE code = 'arsgaming'), 'https://feeds.arstechnica.com/news/85b729263f', 'Valorant отримала велике оновлення', 'Розробники випустили оновлення для Valorant: виправлення, баланс і нові можливості.', 'https://feeds.arstechnica.com/img/85b729263f.jpg', '2026-10-31 04:44:16+02', '2026-10-31 09:58:16+02', 'rejected', 2, 4),
  (295, (SELECT source_id FROM source WHERE code = 'desktop_tg'), 'https://t.me/news/a2c1cbb6d5', 'Гравці знайшли секрет у Valorant', 'Спільнота Valorant виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/a2c1cbb6d5.jpg', '2026-11-13 00:22:41+02', '2026-11-13 02:52:41+02', 'rejected', 1, 0),
  (296, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/d5822bc56d', 'Показали новий трейлер Warframe', 'Студія опублікувала свіжий трейлер Warframe, у ньому видно нові локації та геймплей.', 'https://www.pcgamer.com/img/d5822bc56d.jpg', '2026-11-04 15:47:25+02', '2026-11-04 16:13:25+02', 'rejected', 1, 2),
  (297, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/20e17d6dcd', 'Рекорд онлайну в Rust', 'За даними SteamDB, у Rust зафіксували новий рекорд одночасних гравців.', 'https://insider-gaming.com/img/20e17d6dcd.jpg', '2026-10-26 08:10:50+02', '2026-10-26 15:46:50+02', 'seen', 1, 6),
  (298, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/4713bf9bc8', 'Hollow Knight: Silksong подешевшала в Steam', 'У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'https://www.eurogamer.net/img/4713bf9bc8.jpg', '2026-10-29 17:26:00+02', '2026-10-30 07:43:00+02', 'seen', 1, 3),
  (299, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/3e858c6ad8', 'Гравці знайшли секрет у Starfield', 'Спільнота Starfield виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/3e858c6ad8.jpg', '2026-11-13 16:54:20+02', '2026-11-14 06:22:20+02', 'seen', 2, 4),
  (300, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/565a310d3a', 'The Sims 4 отримала велике оновлення', 'Розробники випустили оновлення для The Sims 4: виправлення, баланс і нові можливості.', 'https://www.shacknews.com/img/565a310d3a.jpg', '2026-11-17 05:07:43+02', '2026-11-17 08:02:43+02', 'seen', 2, 6),
  (301, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/39e10c618b', 'Рекорд онлайну в Helldivers 2', 'За даними SteamDB, у Helldivers 2 зафіксували новий рекорд одночасних гравців.', 'https://t.me/img/39e10c618b.jpg', '2026-11-08 04:58:24+02', '2026-11-08 06:05:24+02', 'seen', 3, 2),
  (302, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/8a3c54d4a6', 'Анонсовано нове DLC для Civilization VII', 'Для Civilization VII анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/8a3c54d4a6.jpg', '2026-11-06 13:08:01+02', '2026-11-06 16:22:01+02', 'seen', 2, 2),
  (303, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/0f20523cec', 'Гравці знайшли секрет у Terraria', 'Спільнота Terraria виявила прихований секрет, про який не говорили розробники.', 'https://nachasi.com/img/0f20523cec.jpg', '2026-11-09 02:30:04+02', '2026-11-09 06:10:04+02', 'rejected', 3, 2),
  (304, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/5b0d447024', 'Вийшов патч для Lethal Company', 'Вийшов патч для Lethal Company: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/5b0d447024.jpg', '2026-10-27 21:32:41+02', '2026-10-28 09:09:41+02', 'seen', 1, 0),
  (305, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/9fdf932e61', 'Гравці знайшли секрет у S.T.A.L.K.E.R. 2', 'Спільнота S.T.A.L.K.E.R. 2 виявила прихований секрет, про який не говорили розробники.', 'https://www.polygon.com/img/9fdf932e61.jpg', '2026-11-16 20:14:51+02', '2026-11-17 03:35:51+02', 'seen', 4, 1),
  (306, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/246ca2a43b', 'Показали новий трейлер Valorant', 'Студія опублікувала свіжий трейлер Valorant, у ньому видно нові локації та геймплей.', 'https://t.me/img/246ca2a43b.jpg', '2026-10-30 14:21:06+02', '2026-10-31 02:36:06+02', 'seen', 2, 5),
  (307, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/106e50e398', 'Black Myth: Wukong: названо дату релізу нового контенту', 'Автори Black Myth: Wukong назвали дату виходу нового контенту та показали короткий ролик.', 'https://feeds.ign.com/img/106e50e398.jpg', '2026-10-28 14:59:26+02', '2026-10-28 20:06:26+02', 'seen', 1, 5),
  (308, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/b5a680f258', 'Black Myth: Wukong подешевшала в Steam', 'У Steam діє знижка на Black Myth: Wukong. Акція триватиме кілька днів.', 'https://dotesports.com/img/b5a680f258.jpg', '2026-10-28 20:36:43+02', '2026-10-29 03:33:43+02', 'rejected', 1, 2),
  (309, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/d3afb0c54a', 'Rust: названо дату релізу нового контенту', 'Автори Rust назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.videogameschronicle.com/img/d3afb0c54a.jpg', '2026-11-17 15:16:20+02', '2026-11-17 20:58:20+02', 'seen', 2, 7),
  (310, (SELECT source_id FROM source WHERE code = 'purexbox'), 'https://www.purexbox.com/news/9e2166228a', 'Гравці знайшли секрет у Terraria', 'Спільнота Terraria виявила прихований секрет, про який не говорили розробники.', 'https://www.purexbox.com/img/9e2166228a.jpg', '2026-10-31 04:57:17+02', '2026-10-31 09:31:17+02', 'seen', 1, 8),
  (311, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/7d422cee83', 'Рекорд онлайну в Rust', 'За даними SteamDB, у Rust зафіксували новий рекорд одночасних гравців.', 'https://www.gamespot.com/img/7d422cee83.jpg', '2026-11-12 08:10:42+02', '2026-11-12 09:21:42+02', 'rejected', 1, 1),
  (312, (SELECT source_id FROM source WHERE code = 'destructoid'), 'https://www.destructoid.com/news/436dbe9ed2', 'Dota 2: названо дату релізу нового контенту', 'Автори Dota 2 назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.destructoid.com/img/436dbe9ed2.jpg', '2026-11-01 14:57:59+02', '2026-11-02 05:39:59+02', 'seen', 2, 1),
  (313, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/e6918d0a2b', 'Baldur''s Gate 3 подешевшала в Steam', 'У Steam діє знижка на Baldur''s Gate 3. Акція триватиме кілька днів.', 'https://www.rockpapershotgun.com/img/e6918d0a2b.jpg', '2026-10-26 05:45:02+02', '2026-10-26 07:21:02+02', 'seen', 2, 1),
  (314, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/5c157bec41', 'Гравці знайшли секрет у Cyberpunk 2077', 'Спільнота Cyberpunk 2077 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/5c157bec41.jpg', '2026-11-11 14:06:54+02', '2026-11-11 15:10:54+02', 'seen', 1, 1),
  (315, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/5d9aaeb4a1', 'Вийшов патч для Marvel Rivals', 'Вийшов патч для Marvel Rivals: розробники виправили помилки й покращили продуктивність.', 'https://nachasi.com/img/5d9aaeb4a1.jpg', '2026-10-26 05:52:58+02', '2026-10-26 11:03:58+02', 'seen', 1, 8),
  (316, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/df8ca32e02', 'Анонсовано нове DLC для Starfield', 'Для Starfield анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/df8ca32e02.jpg', '2026-11-01 23:13:13+02', '2026-11-02 06:08:13+02', 'rejected', 1, 1),
  (317, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/f9b4784d3b', 'Рекорд онлайну в Fortnite', 'За даними SteamDB, у Fortnite зафіксували новий рекорд одночасних гравців.', 'https://feeds.ign.com/img/f9b4784d3b.jpg', '2026-11-14 23:38:10+02', '2026-11-15 01:48:10+02', 'rejected', 1, 4),
  (318, (SELECT source_id FROM source WHERE code = 'thegamer'), 'https://www.thegamer.com/news/00b9ca1044', 'Показали новий трейлер Rust', 'Студія опублікувала свіжий трейлер Rust, у ньому видно нові локації та геймплей.', 'https://www.thegamer.com/img/00b9ca1044.jpg', '2026-10-31 22:44:30+02', '2026-11-01 01:40:30+02', 'rejected', 1, 4),
  (319, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/99d35f3e15', 'Показали новий трейлер Schedule I', 'Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'https://t.me/img/99d35f3e15.jpg', '2026-11-05 21:01:00+02', '2026-11-06 02:47:00+02', 'seen', 1, 8),
  (320, (SELECT source_id FROM source WHERE code = 'siliconera'), 'https://www.siliconera.com/news/67a56285af', 'Hollow Knight: Silksong подешевшала в Steam', 'У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'https://www.siliconera.com/img/67a56285af.jpg', '2026-11-11 00:48:53+02', '2026-11-11 09:27:53+02', 'seen', 4, 0),
  (321, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/f2fbcb52d5', 'Показали новий трейлер Counter-Strike 2', 'Студія опублікувала свіжий трейлер Counter-Strike 2, у ньому видно нові локації та геймплей.', 'https://t.me/img/f2fbcb52d5.jpg', '2026-11-10 23:19:28+02', '2026-11-11 14:18:28+02', 'seen', 1, 7),
  (322, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/16db395287', 'Анонсовано нове DLC для Call of Duty', 'Для Call of Duty анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.shacknews.com/img/16db395287.jpg', '2026-11-06 07:27:28+02', '2026-11-06 21:31:28+02', 'seen', 1, 1),
  (323, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/43b5d9c288', 'Анонсовано нове DLC для Valorant', 'Для Valorant анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.vg247.com/img/43b5d9c288.jpg', '2026-11-18 21:31:47+02', '2026-11-19 06:41:47+02', 'seen', 4, 5),
  (324, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/627ad4c36c', 'The Sims 4 отримала велике оновлення', 'Розробники випустили оновлення для The Sims 4: виправлення, баланс і нові можливості.', 'https://www.videogameschronicle.com/img/627ad4c36c.jpg', '2026-10-30 19:39:43+02', '2026-10-31 06:38:43+02', 'seen', 2, 7),
  (325, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/0e5bb1b099', 'Гравці знайшли секрет у Cyberpunk 2077', 'Спільнота Cyberpunk 2077 виявила прихований секрет, про який не говорили розробники.', 'https://t.me/img/0e5bb1b099.jpg', '2026-11-01 00:33:04+02', '2026-11-01 10:20:04+02', 'seen', 2, 5),
  (326, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/a018b345d1', 'Call of Duty: названо дату релізу нового контенту', 'Автори Call of Duty назвали дату виходу нового контенту та показали короткий ролик.', 'https://itc.ua/img/a018b345d1.jpg', '2026-10-26 22:22:20+02', '2026-10-27 12:18:20+02', 'seen', 1, 1),
  (327, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/106f843f3f', 'Вийшов патч для Counter-Strike 2', 'Вийшов патч для Counter-Strike 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/106f843f3f.jpg', '2026-11-07 18:57:56+02', '2026-11-07 23:23:56+02', 'seen', 1, 6),
  (328, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/0a60df6c66', 'Анонсовано нове DLC для Cyberpunk 2077', 'Для Cyberpunk 2077 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.eurogamer.net/img/0a60df6c66.jpg', '2026-10-27 05:45:25+02', '2026-10-27 08:03:25+02', 'rejected', 2, 4),
  (329, (SELECT source_id FROM source WHERE code = 'gamerant'), 'https://gamerant.com/news/5472527235', 'Показали новий трейлер Valorant', 'Студія опублікувала свіжий трейлер Valorant, у ньому видно нові локації та геймплей.', 'https://gamerant.com/img/5472527235.jpg', '2026-11-18 04:03:32+02', '2026-11-18 18:26:32+02', 'seen', 2, 5),
  (330, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/abdb8e40fc', 'Palworld отримала велике оновлення', 'Розробники випустили оновлення для Palworld: виправлення, баланс і нові можливості.', 'https://www.polygon.com/img/abdb8e40fc.jpg', '2026-10-30 11:40:37+02', '2026-10-30 22:33:37+02', 'seen', 1, 4),
  (331, (SELECT source_id FROM source WHERE code = 'kotaku'), 'https://kotaku.com/news/98faf7c2aa', 'Palworld подешевшала в Steam', 'У Steam діє знижка на Palworld. Акція триватиме кілька днів.', 'https://kotaku.com/img/98faf7c2aa.jpg', '2026-11-06 04:57:28+02', '2026-11-06 13:23:28+02', 'seen', 1, 4),
  (332, (SELECT source_id FROM source WHERE code = 'gamingonlinux'), 'https://www.gamingonlinux.com/news/b663e0f602', 'Stardew Valley: названо дату релізу нового контенту', 'Автори Stardew Valley назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.gamingonlinux.com/img/b663e0f602.jpg', '2026-11-15 00:50:30+02', '2026-11-15 08:19:30+02', 'seen', 1, 3),
  (333, (SELECT source_id FROM source WHERE code = 'ign'), 'https://feeds.ign.com/news/d33344a7d6', 'Рекорд онлайну в Hades II', 'За даними SteamDB, у Hades II зафіксували новий рекорд одночасних гравців.', 'https://feeds.ign.com/img/d33344a7d6.jpg', '2026-10-26 07:21:25+02', '2026-10-26 13:13:25+02', 'rejected', 1, 8),
  (334, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/97e284a4b8', 'Гравці знайшли секрет у The Sims 4', 'Спільнота The Sims 4 виявила прихований секрет, про який не говорили розробники.', 'https://nachasi.com/img/97e284a4b8.jpg', '2026-11-17 05:08:14+02', '2026-11-17 18:28:14+02', 'seen', 1, 2),
  (335, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/b696067ef1', 'Показали новий трейлер Terraria', 'Студія опублікувала свіжий трейлер Terraria, у ньому видно нові локації та геймплей.', 'https://t.me/img/b696067ef1.jpg', '2026-11-06 02:17:44+02', '2026-11-06 12:56:44+02', 'rejected', 1, 5),
  (336, (SELECT source_id FROM source WHERE code = 'vergegames'), 'https://www.theverge.com/news/b62ca3347c', 'Рекорд онлайну в Subnautica 2', 'За даними SteamDB, у Subnautica 2 зафіксували новий рекорд одночасних гравців.', 'https://www.theverge.com/img/b62ca3347c.jpg', '2026-11-15 23:39:16+02', '2026-11-16 07:06:16+02', 'seen', 1, 1),
  (337, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/d5167fdee7', 'Гравці знайшли секрет у Death Stranding 2', 'Спільнота Death Stranding 2 виявила прихований секрет, про який не говорили розробники.', 'https://playua.net/img/d5167fdee7.jpg', '2026-10-25 04:58:43+02', '2026-10-25 08:17:43+02', 'seen', 3, 0),
  (338, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/4f43bc7acb', 'Показали новий трейлер Hollow Knight: Silksong', 'Студія опублікувала свіжий трейлер Hollow Knight: Silksong, у ньому видно нові локації та геймплей.', 'https://nachasi.com/img/4f43bc7acb.jpg', '2026-11-07 20:33:58+02', '2026-11-08 03:00:58+02', 'rejected', 2, 8),
  (339, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/c5984e0e18', 'Показали новий трейлер Terraria', 'Студія опублікувала свіжий трейлер Terraria, у ньому видно нові локації та геймплей.', 'https://itc.ua/img/c5984e0e18.jpg', '2026-10-28 20:08:36+02', '2026-10-29 09:33:36+02', 'seen', 1, 2),
  (340, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/1b17831705', 'Показали новий трейлер Baldur''s Gate 3', 'Студія опублікувала свіжий трейлер Baldur''s Gate 3, у ньому видно нові локації та геймплей.', 'https://www.dexerto.com/img/1b17831705.jpg', '2026-11-06 15:21:45+02', '2026-11-07 04:33:45+02', 'seen', 1, 6),
  (341, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/ddba0acea0', 'The Sims 4 подешевшала в Steam', 'У Steam діє знижка на The Sims 4. Акція триватиме кілька днів.', 'https://t.me/img/ddba0acea0.jpg', '2026-11-09 06:19:46+02', '2026-11-09 17:18:46+02', 'rejected', 1, 1),
  (342, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/9df959c60b', 'Показали новий трейлер Stardew Valley', 'Студія опублікувала свіжий трейлер Stardew Valley, у ньому видно нові локації та геймплей.', 'https://nintendoeverything.com/img/9df959c60b.jpg', '2026-11-06 09:09:39+02', '2026-11-06 15:18:39+02', 'rejected', 2, 5),
  (343, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/38274ad1f1', 'Valorant отримала велике оновлення', 'Розробники випустили оновлення для Valorant: виправлення, баланс і нові можливості.', 'https://mezha.media/img/38274ad1f1.jpg', '2026-11-11 17:55:45+02', '2026-11-12 08:34:45+02', 'seen', 2, 2),
  (344, (SELECT source_id FROM source WHERE code = 'nintendolife'), 'https://www.nintendolife.com/news/cecd977f69', 'Rust подешевшала в Steam', 'У Steam діє знижка на Rust. Акція триватиме кілька днів.', 'https://www.nintendolife.com/img/cecd977f69.jpg', '2026-10-30 12:18:32+02', '2026-10-30 19:48:32+02', 'seen', 1, 0),
  (345, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/c98af8b826', 'Анонсовано нове DLC для Black Myth: Wukong', 'Для Black Myth: Wukong анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/c98af8b826.jpg', '2026-10-28 20:55:58+02', '2026-10-29 00:11:58+02', 'seen', 1, 4),
  (346, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/a56f274f3e', 'Анонсовано нове DLC для Ghost of Yotei', 'Для Ghost of Yotei анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/a56f274f3e.jpg', '2026-10-31 00:12:23+02', '2026-10-31 05:35:23+02', 'seen', 1, 6),
  (347, (SELECT source_id FROM source WHERE code = 'gamedeveloper'), 'https://www.gamedeveloper.com/news/5fed2bae4d', 'Terraria подешевшала в Steam', 'У Steam діє знижка на Terraria. Акція триватиме кілька днів.', 'https://www.gamedeveloper.com/img/5fed2bae4d.jpg', '2026-10-30 17:47:43+02', '2026-10-31 02:54:43+02', 'rejected', 3, 3),
  (348, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/43704a2aae', 'Гравці знайшли секрет у Civilization VII', 'Спільнота Civilization VII виявила прихований секрет, про який не говорили розробники.', 'https://itc.ua/img/43704a2aae.jpg', '2026-10-25 22:43:49+02', '2026-10-26 07:37:49+02', 'seen', 1, 2),
  (349, (SELECT source_id FROM source WHERE code = 'mezha'), 'https://mezha.media/news/a9fa02a258', 'Death Stranding 2 отримала велике оновлення', 'Розробники випустили оновлення для Death Stranding 2: виправлення, баланс і нові можливості.', 'https://mezha.media/img/a9fa02a258.jpg', '2026-11-06 02:46:22+02', '2026-11-06 07:26:22+02', 'seen', 3, 5),
  (350, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/f039b4da18', 'Вийшов патч для Lethal Company', 'Вийшов патч для Lethal Company: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/f039b4da18.jpg', '2026-11-02 07:16:54+02', '2026-11-02 13:25:54+02', 'rejected', 1, 4),
  (351, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/6fa6a88e2d', 'Анонсовано нове DLC для Death Stranding 2', 'Для Death Stranding 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/6fa6a88e2d.jpg', '2026-11-02 17:57:57+02', '2026-11-03 04:57:57+02', 'seen', 1, 0),
  (352, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/214257fb7e', 'Анонсовано нове DLC для Valorant', 'Для Valorant анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://itc.ua/img/214257fb7e.jpg', '2026-11-16 13:41:24+02', '2026-11-16 17:39:24+02', 'seen', 3, 0),
  (353, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/8272ff6784', 'Palworld: названо дату релізу нового контенту', 'Автори Palworld назвали дату виходу нового контенту та показали короткий ролик.', 'https://ugames.org/img/8272ff6784.jpg', '2026-10-31 02:09:54+02', '2026-10-31 11:19:54+02', 'seen', 1, 6),
  (354, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/2f3ffdbfeb', 'Анонсовано нове DLC для Subnautica 2', 'Для Subnautica 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/2f3ffdbfeb.jpg', '2026-10-25 20:03:32+02', '2026-10-26 06:54:32+02', 'rejected', 4, 6),
  (355, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/7b975fbb6b', 'Black Myth: Wukong подешевшала в Steam', 'У Steam діє знижка на Black Myth: Wukong. Акція триватиме кілька днів.', 'https://t.me/img/7b975fbb6b.jpg', '2026-11-04 08:31:42+02', '2026-11-04 12:09:42+02', 'rejected', 1, 1),
  (356, (SELECT source_id FROM source WHERE code = 'pushsquare'), 'https://www.pushsquare.com/news/84f1c98d8a', 'Рекорд онлайну в Lethal Company', 'За даними SteamDB, у Lethal Company зафіксували новий рекорд одночасних гравців.', 'https://www.pushsquare.com/img/84f1c98d8a.jpg', '2026-11-16 11:52:24+02', '2026-11-17 01:05:24+02', 'seen', 2, 0),
  (357, (SELECT source_id FROM source WHERE code = 'pcgamer'), 'https://www.pcgamer.com/news/e74b76e4bc', 'Показали новий трейлер Stardew Valley', 'Студія опублікувала свіжий трейлер Stardew Valley, у ньому видно нові локації та геймплей.', 'https://www.pcgamer.com/img/e74b76e4bc.jpg', '2026-11-16 06:57:32+02', '2026-11-16 09:07:32+02', 'seen', 4, 5),
  (358, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/4a35d28b78', 'Гравці знайшли секрет у Lethal Company', 'Спільнота Lethal Company виявила прихований секрет, про який не говорили розробники.', 'https://itc.ua/img/4a35d28b78.jpg', '2026-11-12 20:42:36+02', '2026-11-12 22:43:36+02', 'seen', 1, 6),
  (359, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/a04442344f', 'Palworld отримала велике оновлення', 'Розробники випустили оновлення для Palworld: виправлення, баланс і нові можливості.', 'https://ugames.org/img/a04442344f.jpg', '2026-11-14 09:30:59+02', '2026-11-14 14:09:59+02', 'seen', 1, 8),
  (360, (SELECT source_id FROM source WHERE code = 'kybertopor'), 'https://t.me/news/8513ef8701', 'Вийшов патч для Counter-Strike 2', 'Вийшов патч для Counter-Strike 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/8513ef8701.jpg', '2026-11-05 22:35:53+02', '2026-11-06 12:58:53+02', 'seen', 3, 2),
  (361, (SELECT source_id FROM source WHERE code = 'pekarnya'), 'https://t.me/news/b258692baa', 'Вийшов патч для Helldivers 2', 'Вийшов патч для Helldivers 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/b258692baa.jpg', '2026-11-08 03:44:57+02', '2026-11-08 06:18:57+02', 'seen', 2, 2),
  (362, (SELECT source_id FROM source WHERE code = 'gamingonlinux'), 'https://www.gamingonlinux.com/news/08dc2c6bff', 'Рекорд онлайну в Baldur''s Gate 3', 'За даними SteamDB, у Baldur''s Gate 3 зафіксували новий рекорд одночасних гравців.', 'https://www.gamingonlinux.com/img/08dc2c6bff.jpg', '2026-11-18 12:13:44+02', '2026-11-18 19:06:44+02', 'seen', 2, 3),
  (363, (SELECT source_id FROM source WHERE code = 'gameinformer'), 'https://gameinformer.com/news/08ad87ddb4', 'Schedule I: названо дату релізу нового контенту', 'Автори Schedule I назвали дату виходу нового контенту та показали короткий ролик.', 'https://gameinformer.com/img/08ad87ddb4.jpg', '2026-11-08 05:19:47+02', '2026-11-08 12:21:47+02', 'rejected', 2, 8),
  (364, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/e754352b97', 'Starfield: названо дату релізу нового контенту', 'Автори Starfield назвали дату виходу нового контенту та показали короткий ролик.', 'https://nintendoeverything.com/img/e754352b97.jpg', '2026-11-12 22:06:09+02', '2026-11-13 03:42:09+02', 'seen', 1, 7),
  (365, (SELECT source_id FROM source WHERE code = 'insidergaming'), 'https://insider-gaming.com/news/11795f71c2', 'Анонсовано нове DLC для Schedule I', 'Для Schedule I анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://insider-gaming.com/img/11795f71c2.jpg', '2026-10-28 05:24:31+02', '2026-10-28 14:12:31+02', 'seen', 1, 5),
  (366, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/f70b01307a', 'Dying Light: названо дату релізу нового контенту', 'Автори Dying Light назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.dexerto.com/img/f70b01307a.jpg', '2026-11-10 13:23:16+02', '2026-11-10 17:41:16+02', 'seen', 1, 4),
  (367, (SELECT source_id FROM source WHERE code = 'maincasterska'), 'https://t.me/news/80bfbd87ad', 'Вийшов патч для Stardew Valley', 'Вийшов патч для Stardew Valley: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/80bfbd87ad.jpg', '2026-11-08 01:23:43+02', '2026-11-08 13:10:43+02', 'seen', 2, 8),
  (368, (SELECT source_id FROM source WHERE code = 'gamespot'), 'https://www.gamespot.com/news/9213384e1a', 'Гравці знайшли секрет у Schedule I', 'Спільнота Schedule I виявила прихований секрет, про який не говорили розробники.', 'https://www.gamespot.com/img/9213384e1a.jpg', '2026-11-16 07:50:04+02', '2026-11-16 12:57:04+02', 'seen', 3, 3),
  (369, (SELECT source_id FROM source WHERE code = 'geekko'), 'https://t.me/news/fa150e9ae7', 'Вийшов патч для Hollow Knight: Silksong', 'Вийшов патч для Hollow Knight: Silksong: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/fa150e9ae7.jpg', '2026-11-12 01:05:49+02', '2026-11-12 11:26:49+02', 'seen', 3, 4),
  (370, (SELECT source_id FROM source WHERE code = 'nintendoeverything'), 'https://nintendoeverything.com/news/40bd94bb32', 'Вийшов патч для Starfield', 'Вийшов патч для Starfield: розробники виправили помилки й покращили продуктивність.', 'https://nintendoeverything.com/img/40bd94bb32.jpg', '2026-11-18 15:43:05+02', '2026-11-19 06:09:05+02', 'rejected', 2, 2),
  (371, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/e757a0ccea', 'Показали новий трейлер Cyberpunk 2077', 'Студія опублікувала свіжий трейлер Cyberpunk 2077, у ньому видно нові локації та геймплей.', 'https://t.me/img/e757a0ccea.jpg', '2026-11-10 09:43:01+02', '2026-11-10 12:57:01+02', 'seen', 1, 3),
  (372, (SELECT source_id FROM source WHERE code = 'pcgamesn'), 'https://www.pcgamesn.com/news/f663a553fd', 'Hollow Knight: Silksong: названо дату релізу нового контенту', 'Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.pcgamesn.com/img/f663a553fd.jpg', '2026-11-12 13:33:09+02', '2026-11-13 03:16:09+02', 'rejected', 2, 6),
  (373, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/1460d6c95b', 'Гравці знайшли секрет у Counter-Strike 2', 'Спільнота Counter-Strike 2 виявила прихований секрет, про який не говорили розробники.', 'https://itc.ua/img/1460d6c95b.jpg', '2026-11-13 05:31:40+02', '2026-11-13 18:52:40+02', 'rejected', 1, 3),
  (374, (SELECT source_id FROM source WHERE code = 'vgc'), 'https://www.videogameschronicle.com/news/2e94b39305', 'Анонсовано нове DLC для Valorant', 'Для Valorant анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.videogameschronicle.com/img/2e94b39305.jpg', '2026-10-26 11:24:57+02', '2026-10-26 14:38:57+02', 'rejected', 3, 5),
  (375, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/293b47a894', 'Показали новий трейлер Starfield', 'Студія опублікувала свіжий трейлер Starfield, у ньому видно нові локації та геймплей.', 'https://www.polygon.com/img/293b47a894.jpg', '2026-11-15 05:45:10+02', '2026-11-15 17:35:10+02', 'seen', 2, 6),
  (376, (SELECT source_id FROM source WHERE code = 'oldboy'), 'https://t.me/news/81e761f017', 'Helldivers 2 отримала велике оновлення', 'Розробники випустили оновлення для Helldivers 2: виправлення, баланс і нові можливості.', 'https://t.me/img/81e761f017.jpg', '2026-10-28 13:53:59+02', '2026-10-29 03:31:59+02', 'rejected', 1, 5),
  (377, (SELECT source_id FROM source WHERE code = 'nintendolife'), 'https://www.nintendolife.com/news/4aa50589b4', 'Гравці знайшли секрет у Death Stranding 2', 'Спільнота Death Stranding 2 виявила прихований секрет, про який не говорили розробники.', 'https://www.nintendolife.com/img/4aa50589b4.jpg', '2026-10-27 10:32:59+02', '2026-10-27 20:13:59+02', 'seen', 1, 5),
  (378, (SELECT source_id FROM source WHERE code = 'vergegames'), 'https://www.theverge.com/news/5f624b7d2f', 'Вийшов патч для S.T.A.L.K.E.R. 2', 'Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', 'https://www.theverge.com/img/5f624b7d2f.jpg', '2026-11-11 05:43:07+02', '2026-11-11 08:00:07+02', 'seen', 1, 5),
  (379, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/b9e2642bf9', 'Terraria подешевшала в Steam', 'У Steam діє знижка на Terraria. Акція триватиме кілька днів.', 'https://ugames.org/img/b9e2642bf9.jpg', '2026-10-31 09:39:22+02', '2026-10-31 13:46:22+02', 'rejected', 1, 4),
  (380, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/3ba0e4bce5', 'Анонсовано нове DLC для Fortnite', 'Для Fortnite анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://www.dexerto.com/img/3ba0e4bce5.jpg', '2026-10-29 07:47:26+02', '2026-10-29 21:00:26+02', 'seen', 1, 8),
  (381, (SELECT source_id FROM source WHERE code = 'vg247'), 'https://www.vg247.com/news/a09476a885', 'Baldur''s Gate 3 отримала велике оновлення', 'Розробники випустили оновлення для Baldur''s Gate 3: виправлення, баланс і нові можливості.', 'https://www.vg247.com/img/a09476a885.jpg', '2026-11-18 08:46:03+02', '2026-11-18 17:28:03+02', 'seen', 4, 7),
  (382, (SELECT source_id FROM source WHERE code = 'hraky'), 'https://t.me/news/1e46b2185c', 'Анонсовано нове DLC для Marvel Rivals', 'Для Marvel Rivals анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'https://t.me/img/1e46b2185c.jpg', '2026-10-28 16:39:29+02', '2026-10-29 03:07:29+02', 'rejected', 1, 5),
  (383, (SELECT source_id FROM source WHERE code = 'nachasi'), 'https://nachasi.com/news/6fe37ab557', 'Battlefield 6: названо дату релізу нового контенту', 'Автори Battlefield 6 назвали дату виходу нового контенту та показали короткий ролик.', 'https://nachasi.com/img/6fe37ab557.jpg', '2026-10-29 13:42:46+02', '2026-10-30 04:28:46+02', 'rejected', 4, 3),
  (384, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/a3fd0ff6b1', 'Marvel Rivals подешевшала в Steam', 'У Steam діє знижка на Marvel Rivals. Акція триватиме кілька днів.', 'https://itc.ua/img/a3fd0ff6b1.jpg', '2026-11-17 02:19:55+02', '2026-11-17 06:28:55+02', 'seen', 2, 5),
  (385, (SELECT source_id FROM source WHERE code = 'rps'), 'https://www.rockpapershotgun.com/news/99bb26bd22', 'Показали новий трейлер Counter-Strike 2', 'Студія опублікувала свіжий трейлер Counter-Strike 2, у ньому видно нові локації та геймплей.', 'https://www.rockpapershotgun.com/img/99bb26bd22.jpg', '2026-11-16 02:41:08+02', '2026-11-16 12:07:08+02', 'seen', 2, 8),
  (386, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/14c8251704', 'Hollow Knight: Silksong подешевшала в Steam', 'У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'https://www.gamesradar.com/img/14c8251704.jpg', '2026-11-17 09:16:12+02', '2026-11-17 14:53:12+02', 'seen', 1, 8),
  (387, (SELECT source_id FROM source WHERE code = 'gamesradar'), 'https://www.gamesradar.com/news/8c716f0637', 'Вийшов патч для Starfield', 'Вийшов патч для Starfield: розробники виправили помилки й покращили продуктивність.', 'https://www.gamesradar.com/img/8c716f0637.jpg', '2026-11-16 04:56:19+02', '2026-11-16 12:29:19+02', 'seen', 1, 0),
  (388, (SELECT source_id FROM source WHERE code = 'desktop_tg'), 'https://t.me/news/e96fef3076', 'Stardew Valley отримала велике оновлення', 'Розробники випустили оновлення для Stardew Valley: виправлення, баланс і нові можливості.', 'https://t.me/img/e96fef3076.jpg', '2026-10-25 17:06:43+02', '2026-10-26 01:39:43+02', 'seen', 1, 1),
  (389, (SELECT source_id FROM source WHERE code = 'dexerto'), 'https://www.dexerto.com/news/c10d5802e3', 'Dota 2 отримала велике оновлення', 'Розробники випустили оновлення для Dota 2: виправлення, баланс і нові можливості.', 'https://www.dexerto.com/img/c10d5802e3.jpg', '2026-11-11 13:55:37+02', '2026-11-11 14:29:37+02', 'seen', 2, 3),
  (390, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/7ef7ef4048', 'Рекорд онлайну в Ghost of Yotei', 'За даними SteamDB, у Ghost of Yotei зафіксували новий рекорд одночасних гравців.', 'https://dotesports.com/img/7ef7ef4048.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 2, 7),
  (391, (SELECT source_id FROM source WHERE code = 'thegamer'), 'https://www.thegamer.com/news/f9f31e6308', 'Показали новий трейлер Diablo IV', 'Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', 'https://www.thegamer.com/img/f9f31e6308.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 1, 9),
  (392, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/c1821c20e9', 'Показали новий трейлер Call of Duty', 'Студія опублікувала свіжий трейлер Call of Duty, у ньому видно нові локації та геймплей.', 'https://www.shacknews.com/img/c1821c20e9.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 4, 3),
  (393, (SELECT source_id FROM source WHERE code = 'hltv'), 'https://www.hltv.org/news/a5bc013b6e', 'Hollow Knight: Silksong: названо дату релізу нового контенту', 'Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', 'https://www.hltv.org/img/a5bc013b6e.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 2, 5),
  (394, (SELECT source_id FROM source WHERE code = 'shacknews'), 'https://www.shacknews.com/news/bab0c64846', 'Hollow Knight: Silksong отримала велике оновлення', 'Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', 'https://www.shacknews.com/img/bab0c64846.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 4, 3),
  (395, (SELECT source_id FROM source WHERE code = 'polygon'), 'https://www.polygon.com/news/adfa5f2a98', 'Dota 2 подешевшала в Steam', 'У Steam діє знижка на Dota 2. Акція триватиме кілька днів.', 'https://www.polygon.com/img/adfa5f2a98.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 3, 3),
  (396, (SELECT source_id FROM source WHERE code = 'eurogamer'), 'https://www.eurogamer.net/news/41f8c0524d', 'Palworld отримала велике оновлення', 'Розробники випустили оновлення для Palworld: виправлення, баланс і нові можливості.', 'https://www.eurogamer.net/img/41f8c0524d.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 2, 6),
  (397, (SELECT source_id FROM source WHERE code = 'xgtv'), 'https://t.me/news/8afa7b6dc2', 'Вийшов патч для Counter-Strike 2', 'Вийшов патч для Counter-Strike 2: розробники виправили помилки й покращили продуктивність.', 'https://t.me/img/8afa7b6dc2.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 1, 3),
  (398, (SELECT source_id FROM source WHERE code = 'dotesports'), 'https://dotesports.com/news/ab89889370', 'Вийшов патч для Baldur''s Gate 3', 'Вийшов патч для Baldur''s Gate 3: розробники виправили помилки й покращили продуктивність.', 'https://dotesports.com/img/ab89889370.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 3, 3),
  (399, (SELECT source_id FROM source WHERE code = 'playua'), 'https://playua.net/news/82a9f73874', 'Вийшов патч для Baldur''s Gate 3', 'Вийшов патч для Baldur''s Gate 3: розробники виправили помилки й покращили продуктивність.', 'https://playua.net/img/82a9f73874.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 4, 9),
  (400, (SELECT source_id FROM source WHERE code = 'itc'), 'https://itc.ua/news/663e6efbd4', 'Вийшов патч для S.T.A.L.K.E.R. 2', 'Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', 'https://itc.ua/img/663e6efbd4.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 2, 6);
INSERT INTO article (article_id, source_id, url_norm, title, content, image_url, published_at, fetched_at, status, buzz, viral_score) VALUES
  (401, (SELECT source_id FROM source WHERE code = 'purexbox'), 'https://www.purexbox.com/news/7dc2d1f173', 'Terraria отримала велике оновлення', 'Розробники випустили оновлення для Terraria: виправлення, баланс і нові можливості.', 'https://www.purexbox.com/img/7dc2d1f173.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 3, 6),
  (402, (SELECT source_id FROM source WHERE code = 'hltv'), 'https://www.hltv.org/news/4372eda268', 'Вийшов патч для Dying Light', 'Вийшов патч для Dying Light: розробники виправили помилки й покращили продуктивність.', 'https://www.hltv.org/img/4372eda268.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 2, 6),
  (403, (SELECT source_id FROM source WHERE code = 'ugames'), 'https://ugames.org/news/396f347eb7', 'Рекорд онлайну в Starfield', 'За даними SteamDB, у Starfield зафіксували новий рекорд одночасних гравців.', 'https://ugames.org/img/396f347eb7.jpg', '2026-11-19 03:00:00+02', '2026-11-19 06:00:00+02', 'selected', 1, 4);
INSERT INTO article_tag (article_id, tag_id) VALUES (1, 7), (1, 35), (2, 6), (2, 30), (2, 36), (3, 34), (4, 20), (4, 28), (5, 33), (6, 17), (6, 25), (6, 30), (6, 34), (6, 36), (7, 1), (7, 18), (7, 26), (8, 1), (8, 15), (8, 18), (8, 19), (8, 26), (8, 27), (8, 30), (9, 1), (9, 18), (9, 19), (9, 26), (9, 27), (10, 21), (10, 25), (10, 32), (11, 1), (11, 11), (11, 37), (12, 1), (12, 19), (12, 25), (12, 27), (12, 35), (13, 1), (13, 16), (13, 18), (13, 26), (13, 30), (13, 37), (14, 1), (14, 15), (14, 30), (15, 1), (15, 16), (15, 30), (16, 17), (16, 25), (16, 36), (17, 1), (18, 13), (19, 35), (20, 17), (20, 25), (20, 30), (21, 5), (21, 8), (21, 21), (21, 25), (22, 17), (22, 25), (22, 30), (23, 5), (23, 34), (23, 35), (24, 18), (24, 26), (24, 30), (24, 37), (25, 33), (25, 34), (26, 20), (26, 28), (26, 31), (26, 37), (27, 1), (27, 15), (27, 30), (28, 19), (28, 27), (29, 1), (29, 15), (30, 7), (30, 18), (30, 19), (30, 25), (30, 26), (30, 27), (30, 30), (31, 1), (32, 18), (32, 25), (32, 26), (32, 30), (33, 1), (33, 15), (33, 18), (33, 19), (33, 26), (33, 27), (33, 30), (35, 1), (35, 15), (35, 18), (35, 19), (35, 26), (35, 27), (35, 30), (36, 1), (37, 23), (37, 35), (38, 1), (38, 15), (39, 1), (41, 34), (42, 12), (42, 37), (43, 36), (44, 17), (44, 25), (45, 1), (45, 32), (46, 10), (46, 30), (46, 33), (47, 2), (47, 24), (47, 35), (48, 2), (48, 20), (48, 24), (48, 28), (48, 35), (49, 3), (49, 33), (50, 1), (50, 11), (51, 18), (51, 31), (51, 37), (52, 1), (53, 19), (53, 25), (53, 27), (54, 19), (54, 25), (54, 27), (55, 4), (55, 32), (56, 1), (56, 25), (57, 14), (58, 30), (58, 35), (59, 17), (59, 18), (59, 19), (59, 25), (59, 26), (59, 27), (59, 30), (60, 1), (60, 18), (60, 19), (60, 26), (60, 27), (60, 30), (60, 36), (61, 17), (61, 25), (61, 30), (62, 1), (62, 15), (62, 32), (63, 33), (63, 34), (64, 9), (64, 17), (65, 1), (65, 15), (65, 35), (66, 22), (66, 30), (67, 3), (68, 2), (68, 24), (68, 35), (69, 1), (69, 15), (69, 30), (70, 1), (70, 30), (70, 35), (71, 17);
INSERT INTO article_tag (article_id, tag_id) VALUES (71, 25), (72, 3), (72, 33), (73, 3), (73, 17), (74, 1), (74, 15), (74, 18), (74, 26), (75, 1), (75, 18), (75, 19), (75, 25), (75, 26), (75, 27), (75, 35), (75, 36), (76, 1), (76, 30), (77, 18), (77, 19), (77, 25), (77, 26), (77, 27), (77, 30), (78, 1), (78, 15), (78, 30), (79, 1), (79, 30), (79, 34), (84, 17), (84, 25), (84, 31), (85, 17), (85, 25), (85, 31), (86, 4), (86, 30), (87, 17), (87, 25), (87, 31), (88, 17), (88, 25), (91, 3), (91, 30), (92, 17), (92, 25), (94, 6), (102, 4), (104, 17), (104, 25), (104, 31), (110, 30), (111, 17), (111, 25), (112, 17), (112, 25), (115, 30), (116, 6), (116, 17), (116, 25), (116, 31), (117, 17), (117, 25), (117, 31), (118, 30), (119, 3), (123, 30), (126, 17), (126, 25), (128, 6), (128, 30), (129, 17), (129, 25), (130, 6), (130, 30), (135, 17), (135, 25), (135, 31), (136, 30), (138, 30), (140, 17), (140, 25), (140, 31), (142, 17), (142, 25), (142, 31), (143, 17), (143, 25), (143, 31), (144, 17), (144, 25), (144, 31), (147, 17), (147, 25), (147, 31), (149, 17), (149, 25), (150, 17), (150, 25), (152, 17), (152, 25), (152, 31), (154, 17), (154, 25), (154, 31), (155, 17), (155, 25), (156, 30), (160, 30), (161, 6), (162, 17), (162, 25), (163, 17), (163, 25), (164, 17), (164, 25), (164, 31), (166, 30), (167, 30), (168, 4), (169, 30), (170, 30), (171, 30), (172, 30), (173, 30), (174, 30), (175, 30), (176, 17), (176, 25), (177, 17), (177, 25), (178, 30), (179, 30), (180, 30), (181, 4), (181, 30), (182, 30), (183, 30), (184, 30), (185, 30), (186, 30), (187, 30), (188, 30), (189, 4), (189, 30), (190, 17), (190, 25), (191, 30), (192, 30), (193, 30), (194, 30), (195, 30), (196, 30), (197, 30), (198, 30), (199, 30), (200, 17), (200, 25), (201, 3), (202, 30), (203, 4), (203, 17), (203, 25), (204, 30), (205, 30), (206, 30), (207, 30), (208, 17), (208, 25), (209, 30), (210, 30), (211, 30), (212, 30), (213, 30), (214, 30), (215, 3), (216, 3), (217, 30), (218, 30), (219, 30), (220, 30), (221, 30), (222, 30), (223, 30), (224, 30), (225, 17), (225, 25), (226, 30), (227, 30), (228, 30), (229, 30), (230, 30), (231, 30), (232, 30), (233, 6), (234, 30), (235, 30), (236, 6);
INSERT INTO article_tag (article_id, tag_id) VALUES (237, 6), (238, 30), (239, 30), (240, 17), (240, 25), (241, 30), (242, 30), (243, 30), (244, 30), (245, 30), (246, 6), (247, 30), (248, 30), (249, 30), (250, 6), (250, 17), (250, 25), (251, 30), (252, 30), (253, 30), (254, 30), (255, 30), (256, 30), (257, 6), (258, 30), (259, 30), (260, 30), (261, 30), (262, 30), (263, 30), (264, 30), (265, 30), (266, 3), (266, 30), (267, 30), (268, 30), (269, 30), (270, 30), (271, 30), (272, 30), (273, 30), (274, 30), (275, 30), (276, 30), (277, 30), (278, 30), (279, 30), (280, 30), (281, 30), (282, 4), (282, 30), (283, 30), (284, 30), (285, 30), (286, 30), (287, 30), (288, 6), (288, 30), (289, 30), (290, 6), (291, 30), (292, 30), (293, 30), (294, 30), (295, 30), (296, 30), (297, 30), (298, 6), (298, 17), (298, 25), (299, 30), (300, 30), (301, 30), (302, 30), (303, 30), (304, 30), (305, 30), (306, 30), (307, 30), (308, 17), (308, 25), (309, 30), (310, 30), (311, 30), (312, 4), (312, 30), (313, 17), (313, 25), (314, 30), (315, 30), (316, 30), (317, 30), (318, 30), (319, 30), (320, 6), (320, 17), (320, 25), (321, 3), (322, 30), (323, 30), (324, 30), (325, 30), (326, 30), (327, 3), (327, 30), (328, 30), (329, 30), (330, 30), (331, 17), (331, 25), (332, 30), (333, 30), (334, 30), (335, 30), (336, 30), (337, 30), (338, 6), (339, 30), (340, 30), (341, 17), (341, 25), (342, 30), (343, 30), (344, 17), (344, 25), (345, 30), (346, 30), (347, 17), (347, 25), (348, 30), (349, 30), (350, 30), (351, 30), (352, 30), (353, 30), (354, 30), (355, 17), (355, 25), (356, 30), (357, 30), (358, 30), (359, 30), (360, 3), (360, 30), (361, 30), (362, 30), (363, 30), (364, 30), (365, 30), (366, 30), (367, 30), (368, 30), (369, 6), (369, 30), (370, 30), (371, 30), (372, 6), (372, 30), (373, 3), (374, 30), (375, 30), (376, 30), (377, 30), (378, 30), (379, 17), (379, 25), (380, 30), (381, 30), (382, 30), (383, 30), (384, 17), (384, 25), (385, 3), (386, 6), (386, 17), (386, 25), (387, 30), (388, 30), (389, 4), (390, 30), (391, 30), (392, 30), (393, 6), (393, 30), (394, 6), (395, 4), (395, 17), (395, 25), (396, 30), (397, 3), (397, 30), (398, 30), (399, 30), (400, 30), (401, 30), (402, 30), (403, 30);

ALTER TABLE publication DISABLE TRIGGER trg_publication_sync;
INSERT INTO draft (draft_id, article_id, created_by, kind, body, media_type, media_url, status, is_edited, created_at, updated_at) VALUES
  (1, 1, NULL, 'news', '🤖 ШІ зібрав новий шутер за вісім годин

Нейромережа самостійно створила графіку, звук, інтерфейс та геймплей моделі Fable 5.2. На це витратили $550 і вісім годин роботи без будь-яких правок від людини.', 'video', 'https://cdn.example.org/batonchik/1.mp4', 'published', FALSE, '2026-11-10 07:50:00+02', '2026-11-10 07:50:00+02'),
  (2, 2, 100000002, 'news', '🐛 Новий контент для Hollow Knight: Silksong

Team Cherry підтвердила, що додатковий контент до гри буде повністю безкоштовним. У нових локаціях гравців чекатимуть додаткові здібності та незвідані супротивники.

Реліз доповнення Sea of Sorrow відклали на 2027 рік.', 'photo', 'https://cdn.example.org/batonchik/2.jpg', 'published', TRUE, '2026-11-10 08:59:00+02', '2026-11-10 08:59:00+02'),
  (3, 3, NULL, 'news', '🎮 Ocarina of Time запустили на емуляторі Lichii

Гра працює у пристойній якості, хоч поки й не видає стабільних 60 FPS. Зате мультиплеєр уже доступний, а сам проєкт активно перекладають українською.', 'photo', 'https://cdn.example.org/batonchik/3.jpg', 'published', FALSE, '2026-11-10 11:08:00+02', '2026-11-10 11:08:00+02'),
  (4, 4, NULL, 'news', '🎁 Дарувати цифрові ігри на Nintendo Switch

Оновлення 23.5.0 додало підтримку дарування товарів у Nintendo eShop для членів сімейної групи до восьми людей. Функція запрацює після патчу 17 листопада, але аккаунти під наглядом відправляти подарунки не зможуть.', NULL, NULL, 'published', FALSE, '2026-11-10 12:52:00+02', '2026-11-10 12:52:00+02'),
  (5, 5, 100000002, 'news', 'Команди на PGL Cluj-Napoca 🇷🇴

Став відомий список колективів, що зіграють на майбутньому турнірі. Серед них опинилися NAVI, FUT та G2.', 'photo', 'https://cdn.example.org/batonchik/5.jpg', 'published', TRUE, '2026-11-10 14:07:00+02', '2026-11-10 14:07:00+02'),
  (6, 6, NULL, 'news', 'Роздають ключі до Moonbow Idle 🌙

Українська піксельна гра вийшла в Steam. Це рольовий інкрементальний автобатлер, де лучниця в червоному каптурі йде крізь орди монстрів.

У грі є понад двадцять босів, стільки ж компаньйонів і нескінченний режим з мутаціями. Безплатна демоверсія теж доступна.', 'photo', 'https://cdn.example.org/batonchik/6.jpg', 'published', FALSE, '2026-11-10 15:07:00+02', '2026-11-10 15:07:00+02'),
  (7, 7, 100000002, 'news', '🎮 GTA VI працюватиме в 30 кадрів

Гра видаватиме таку частоту на всіх платформах. Власники PlayStation 5 Pro отримають лише технологію масштабування та трасування променів для тіней.

Найдорожче слайд-шоу в історії', 'photo', 'https://cdn.example.org/batonchik/7.jpg', 'published', TRUE, '2026-11-10 16:57:00+02', '2026-11-10 16:57:00+02'),
  (8, 8, NULL, 'news', '🎬 Новий ролик GTA VI

Rockstar Games випустила короткий відеоряд про старт попереднього завантаження гри для PS5 та Xbox Series X|S. Реліз GTA VI призначено на 19 листопада.', 'video', 'https://cdn.example.org/batonchik/8.mp4', 'published', FALSE, '2026-11-10 18:53:00+02', '2026-11-10 18:53:00+02'),
  (9, 9, NULL, 'news', '30 fps на всіх платформах отримає GTA 6 🖥️

Розробники ціляться саме в такий показник частоти кадрів. На PS5 Pro гра видасть кращу чіткість завдяки PSSR, а ексклюзивом для цієї консолі стануть тіні з трасуванням променів. Також заявлені 3D-звук і тактильна віддача на PS5, а власники старих консолей зможуть грати через Xbox Cloud Gaming.

Консолі попереднього покоління тепер тягнуть сучасні ігри виключно через хмари.', 'photo', 'https://cdn.example.org/batonchik/9.jpg', 'published', FALSE, '2026-11-10 20:40:00+02', '2026-11-10 20:40:00+02'),
  (10, 10, NULL, 'news', '🕹️ Новий проєкт Mega Man Legends сплив у мережі

У мережі з''явилися нові знахідки щодо серії Mega Man на тлі підготовки Capcom до сорокової річниці франшизи наступного року. Наразі офіційна мета проєкту залишається невідомою.', 'photo', 'https://cdn.example.org/batonchik/10.jpg', 'published', FALSE, '2026-11-11 07:51:00+02', '2026-11-11 07:51:00+02'),
  (11, 11, NULL, 'news', '📊 Продажі Red Dead Redemption 2

Тираж вестерну перевищив 89 мільйонів копій, а за останній квартал гра додала ще два мільйони. Водночас показники GTA 5 наблизилися до 235 мільйонів. Загалом обидві франшизи подолали позначки у 118 та 480 мільйонів проданих копій.', 'photo', 'https://cdn.example.org/batonchik/11.jpg', 'published', FALSE, '2026-11-11 09:23:00+02', '2026-11-11 09:23:00+02'),
  (12, 12, NULL, 'news', '🚗 GTA 6 можна буде запустити на Xbox One

Гру дозволять грати на консолі минулого покоління через сервіс Xbox Cloud Gaming. Також обіцяють підтримку Remote Play для трансляції з Xbox на ПК чи інші пристрої.

Старенька коробка ще знадобиться.', 'photo', 'https://cdn.example.org/batonchik/12.jpg', 'published', FALSE, '2026-11-11 11:07:00+02', '2026-11-11 11:07:00+02'),
  (13, 13, NULL, 'news', '💰 Передпродажі GTA 6 перевершують очікування Take-Two

Штраус Зельник заявив про шалений попит на гру. За оцінками Sensor Tower, продано вже 9,69 млн копій на $942 млн, з яких 75% припадає на PlayStation 5. Офіційні результати покажуть після релізу 19 листопада.', 'photo', 'https://cdn.example.org/batonchik/13.jpg', 'published', FALSE, '2026-11-11 13:13:00+02', '2026-11-11 13:13:00+02'),
  (14, 14, 100000002, 'news', 'Матч NBA перетворять на Вайс-Сіті на честь релізу GTA VI

Rockstar Games разом із баскетбольним клубом «Маямі Гіт» та NBA підготували колаборацію до виходу Grand Theft Auto VI. Гра проти «Мілуокі Бакс» стане спеціальною подією під назвою «Ніч у VICE CITY». Домашню арену «Касея-центр» на певний час повністю стилізують під атмосферу легендарного міста.', 'photo', 'https://cdn.example.org/batonchik/14.jpg', 'published', TRUE, '2026-11-11 15:29:00+02', '2026-11-11 15:29:00+02'),
  (15, 15, NULL, 'news', '⏳ На GTA 7 чекатимемо не 13 років

Понад 10 років чекати наступну частину після релізу GTA 6 не доведеться. Генеральний директор Take-Two Interactive Штраус Зельник натякнув на зміну темпів розробки головних франшиз. Протягом наступного десятиліття компанія може суттєво пришвидшити випуск нових ігор.', 'photo', 'https://cdn.example.org/batonchik/15.jpg', 'published', FALSE, '2026-11-11 16:51:00+02', '2026-11-11 16:51:00+02'),
  (16, 16, NULL, 'news', '🎁 Garry’s Mod 2 роздаватимуть безплатно

Платформа s&box переходить на модель free-to-play уже 10 грудня. Усім покупцям оригінальної гри автори обіцяють унікальні предмети в інвентар Steam як компенсацію.', 'photo', 'https://cdn.example.org/batonchik/16.jpg', 'published', FALSE, '2026-11-11 18:18:00+02', '2026-11-11 18:18:00+02'),
  (17, 17, 100000002, 'news', '🎮 Передзавантаження GTA VI обвалило інтернет

Провайдер Virgin Media O2 зафіксував найбільший добовий обсяг інтернет-трафіку у Великій Британії за всю історію. Попередній рекорд перевищили на 4%, а пікове навантаження зросло на 3,8%. YouFibre повідомив про перевантаження мережі в Йоркширі через масове завантаження.

Користувачі в Йоркширі відчули сповільнення інтернету через які качають гру.', 'photo', 'https://cdn.example.org/batonchik/17.jpg', 'published', TRUE, '2026-11-11 19:45:00+02', '2026-11-11 19:45:00+02'),
  (18, 18, 100000002, 'news', '🕹️ METRO 2039 на Games Gathering Kyiv

Студія 4A Games привезе ранню версію гри на грудневий фестиваль у Києві. Гості зможуть особисто зіграти в ознайомчу частину постапокаліптичного шутера та відвідати презентацію.', 'photo', 'https://cdn.example.org/batonchik/18.jpg', 'published', TRUE, '2026-11-11 21:22:00+02', '2026-11-11 21:22:00+02'),
  (19, 19, 100000002, 'news', '🚀 Intergalactic: The Heretic Prophet вже на фініші у Naughty Dog

Ніл Дракман заявив, що гра перебуває на останньому етапі виробництва. Команда давно хотіла створити sci-fi, чого не робила ще з часів Jak and Daxter. Новий проєкт поєднує фантастику Jak & Daxter, пригоди Uncharted та серйозну драму The Last of Us.', 'photo', 'https://cdn.example.org/batonchik/19.jpg', 'published', TRUE, '2026-11-12 08:01:00+02', '2026-11-12 08:01:00+02'),
  (20, 20, NULL, 'news', '🎮 У Discord з''явиться можливість грати замість друга

Розробники месенджера готують нову функцію Pass the Controller.

Працює це як Remote Play у Steam: один гравець вмикає стрим зі свого ПК, а інший запитує доступ і грає сам. Інструмент зараз у розробці, але реліз обіцяють незабаром.

Тепер складного боса можна просто передати другові.', 'photo', 'https://cdn.example.org/batonchik/20.jpg', 'published', FALSE, '2026-11-12 09:33:00+02', '2026-11-12 09:33:00+02'),
  (21, 21, NULL, 'news', '🏆 Resident Evil Requiem здобула титул «Гра року» на Golden Joystick Awards 2026

Тайтл забрав одразу чотири статуетки, включно з найкращою консольною грою та перемогою Capcom у категорії студії року. У головній номінації хорор випередив Phantom Blade Zero лише на 1%.

ПК-грою року обрали Crimson Desert, а найочікуванішим проєктом — The Witcher 4.

Той самий вирішальний один відсоток.', 'photo', 'https://cdn.example.org/batonchik/21.jpg', 'published', FALSE, '2026-11-12 11:05:00+02', '2026-11-12 11:05:00+02'),
  (22, 22, NULL, 'news', '🏆 Steam оновив систему ачівок для всіх

В Steam вийшла з бети й стала доступною кожному перероблена система досягнень.

Ачівки розділили за категоріями: основна гра, DLC, сезони й персонажі. За закриття окремого набору дають трофей у профіль, а для вітрини перфекціоніста вистачить 100% в одній категорії. Недоступні завдання дозволили відправляти в архів.

Більше ніяких 99% через мертвий онлайн.', 'photo', 'https://cdn.example.org/batonchik/22.jpg', 'published', FALSE, '2026-11-12 12:32:00+02', '2026-11-12 12:32:00+02'),
  (23, 23, NULL, 'news', 'CDPR використають ШІ для озвучки Ґеральта

Розробники CD Projekt Red залучили українську компанію Respeecher, щоб адаптувати репліки головного героя для доповнення The Witcher 3: Songs of the Past. Актор польської версії Яцек Розенек отримав дозвіл на використання своїх даних, оскільки через інсульт його голос змінився. Нейромережі допоможуть привести нові фрази до звучання оригінальної гри.

Тепер голос відьмака офіційно має власну копію.', 'photo', 'https://cdn.example.org/batonchik/23.jpg', 'published', FALSE, '2026-11-12 14:05:00+02', '2026-11-12 14:05:00+02'),
  (24, 24, NULL, 'news', '🎮 Продажі PlayStation 5 перевалили за 100 мільйонів пристроїв

Sony Interactive Entertainment поділилася цифрами у свіжому фінансовому пресрелізі. Консоль уже майже наздогнала першу PlayStation з її 102,4 мільйона проданих одиниць. Проте до рекорду PlayStation 2 зі 160 мільйонами їй усе ще далеко.', 'photo', 'https://cdn.example.org/batonchik/24.jpg', 'published', FALSE, '2026-11-12 15:04:00+02', '2026-11-12 15:04:00+02'),
  (25, 25, NULL, 'news', '🏆 Чемпіонат України зіграють у Львові

Плей-оф Stage 5 пройде 21-22 листопада у Львові наживо. Учасники вже відомі, матчі пройдуть на LAN-арені.', 'photo', 'https://cdn.example.org/batonchik/25.jpg', 'published', FALSE, '2026-11-12 17:21:00+02', '2026-11-12 17:21:00+02'),
  (26, 26, NULL, 'news', '🛒 Nintendo готує святкові знижки

Наприкінці листопада стартують розпродажі на честь Чорної п''ятниці. Серед пропозицій з''явиться спеціальний комплект із консоллю Switch 2 та Mario Kart World.', 'photo', 'https://cdn.example.org/batonchik/26.jpg', 'published', FALSE, '2026-11-12 18:57:00+02', '2026-11-12 18:57:00+02'),
  (27, 27, NULL, 'news', '🎬 GTA 6 може серйозно вдарити по Голлівуду

Вихід гри здатний відтягнути значну частину аудиторії від кінотеатрів і платформ потокового відео. На це звернув увагу ведучий Джефф Кілі, припустивши рекордні прибутки та охоплення проєкту Rockstar Games.

Автентичні кінохіти на кшталт Avengers: Doomsday ризикують залишитися в тіні віртуального відкритий світу.', 'photo', 'https://cdn.example.org/batonchik/27.jpg', 'published', FALSE, '2026-11-12 21:06:00+02', '2026-11-12 21:06:00+02'),
  (28, 28, NULL, 'news', '🔫 Machine Games готують Wolfenstein 3

Студія Machine Games працює над третьою частиною серії, анонс зробила CEO Xbox Аша Шарма. У новій грі до своїх ролей повернуться актори Брайан Блум і Дебра Вілсон.', 'photo', 'https://cdn.example.org/batonchik/28.jpg', 'published', FALSE, '2026-11-13 08:00:00+02', '2026-11-13 08:00:00+02'),
  (29, 29, NULL, 'news', '🗺 Нові локації у GTA 6

У вітрині лондонського універмагу засвітилася рекламна карта штату Леоніда від Rockstar Games. На ній розгледіли принаймні три раніше невідомі населені пункти та регіони, зокрема Southwind.', 'photo', 'https://cdn.example.org/batonchik/29.jpg', 'published', FALSE, '2026-11-13 09:38:00+02', '2026-11-13 09:38:00+02'),
  (30, 30, NULL, 'news', '⚔️ Чотири хвилини геймплею Fable

Аша Шарма показала запис ігрового процесу на ПК із ультра-налаштуваннями графіки. Реліз відбудеться 23 лютого наступного року на ПК, Xbox Series X|S та PlayStation 5.', 'photo', 'https://cdn.example.org/batonchik/30.jpg', 'published', FALSE, '2026-11-13 11:41:00+02', '2026-11-13 11:41:00+02'),
  (31, 31, NULL, 'news', '📺 Іспанський стрімер запустив код GTA 6 у прямому ефірі

Один іспанський стример вирішив похизуватися GTA 6 і ввів активаційний код гри просто на трансляції. Хтось із глядачів виявився спритнішим і активував гру першим прямо на очах у власника.

Чужий код активувався швидше за глядачів у чаті', 'video', 'https://cdn.example.org/batonchik/31.mp4', 'published', FALSE, '2026-11-13 13:09:00+02', '2026-11-13 13:09:00+02'),
  (32, 32, NULL, 'news', '🤖 Horizon Steel Frontiers майже доробили

NCSoft разом із Guerrilla та Sony завершують розробку спільної MMORPG. Вихід запланували на наступний рік для ПК та мобільних пристроїв. А от реліз для PS5 чомусь досі офіційно не підтвердили.

Гра від Sony без власної консолі.', 'photo', 'https://cdn.example.org/batonchik/32.jpg', 'published', FALSE, '2026-11-13 14:48:00+02', '2026-11-13 14:48:00+02'),
  (33, 33, NULL, 'news', '💰 GTA 6 зібрала $1 млрд ще до релізу

Гравці оформили понад 10,31 млн цифрових передзамовлень для PlayStation 5 та Xbox Series X|S. Sony і Microsoft вже підтвердили: гра Rockstar стала найпопулярнішим попереднім замовленням за всю історію їхніх цифрових магазинів.', NULL, NULL, 'published', FALSE, '2026-11-13 16:18:00+02', '2026-11-13 16:18:00+02'),
  (34, 34, NULL, 'news', '⚔️ God of War Sons of Sparta завітає на PS4

Екшен-приквел про юного Кратоса виходить на консолях минулого покоління 16 листопада. Студія Mega Cat Studios також додасть два нові режими. Hermes Mode пропонує забіги на час і розблоковується комбінацією кнопок. В Erebus Mode будь-який удар стає смертельним і для героя, і для ворогів.', 'photo', 'https://cdn.example.org/batonchik/34.jpg', 'published', FALSE, '2026-11-13 18:21:00+02', '2026-11-13 18:21:00+02'),
  (35, 35, NULL, 'news', '🚗 Нові кадри GTA 6

Rockstar виклала свіжі відеоролики з автомобілями на вулицях Vice City. Реліз проєкту запланований на 19 листопада для PS5 та Xbox Series.', 'video', 'https://cdn.example.org/batonchik/35.mp4', 'published', FALSE, '2026-11-13 20:14:00+02', '2026-11-13 20:14:00+02'),
  (36, 36, 100000002, 'news', '📦 GTA VI у коробці з диском

Код гри можна отримати, не розпаковуючи фізичне видання. Його легко просвітити крізь упаковку за допомогою звичайного ліхтарика.', 'photo', 'https://cdn.example.org/batonchik/36.jpg', 'published', TRUE, '2026-11-13 21:14:00+02', '2026-11-13 21:14:00+02'),
  (37, 37, 100000002, 'news', '🤖 Nvidia може повністю перейти на ШІ

Тимчасова очільниця компанії Колетт Кресс у першому зверненні жодного разу не згадала геймерський напрямок. У центрі уваги тепер розвиток штучного інтелекту та постачання чипів для дата-центрів.

Тепер відеокарти доведеться шукати у вкладці з серверами.', NULL, NULL, 'published', TRUE, '2026-11-14 07:59:00+02', '2026-11-14 07:59:00+02'),
  (38, 38, 100000002, 'news', '🐦 Rockstar North розкрила нові деталі GTA 6

У грі з''явиться 62 види птахів, за якими можна спостерігати через бінокль і заносити до журналу дикої природи. Також проєкт заохочуватиме до емпатії завдяки впливу ваших дій на сюжет, а кожен персонаж на вулицях створений вручну.

Спостереження за птахами займе більше часу, ніж проходження сюжету.', 'photo', 'https://cdn.example.org/batonchik/38.jpg', 'published', TRUE, '2026-11-14 09:57:00+02', '2026-11-14 09:57:00+02'),
  (39, 39, NULL, 'news', '🏆 Номінантів The Game Awards 2026 оголосять 17 листопада

Список претендентів на премію Джеффа Кілі покажуть у прямому ефірі вже наступного тижня. Саме шоу пройде 10 грудня 2026 року. Серед ігор, які проходять за критеріями до відбору, є Zelda та GTA 6.', 'photo', 'https://cdn.example.org/batonchik/39.jpg', 'published', FALSE, '2026-11-14 11:47:00+02', '2026-11-14 11:47:00+02'),
  (40, 40, NULL, 'news', '🥩 Анонсовано Super Meat Boy Again+

Team Meat анонсувала нову версію гри Super Meat Boy Again+. Проєкт повністю повторює оригінал, але отримав понад 300 рівнів, нові та старі секрети, катсцени, оновлену графіку та саундтрек від Денні Бі.

Складнощі тепер вистачить і тим, хто пройшов оригінал на повну.', 'photo', 'https://cdn.example.org/batonchik/40.jpg', 'published', FALSE, '2026-11-14 13:18:00+02', '2026-11-14 13:18:00+02'),
  (41, 41, NULL, 'news', '🔊 BioShock Remastered отримала український дубляж

Студія Vocal Games випустила повноцінне україномовне озвучення для BioShock Remastered. Завантажити його можна через Nexus, Telegram або застосунок ЛБК.

Зараз автори вже збирають кошти на дубляж другої частини серії.', NULL, NULL, 'published', FALSE, '2026-11-14 15:11:00+02', '2026-11-14 15:11:00+02'),
  (42, 42, NULL, 'news', '⚔️ Серія Dark Souls розійшлася тиражем у 41,8 мільйона копій

Видавець Bandai Namco поділився даними зі свого нового фінансового звіту. За останній рік гравці придбали ще 2,09 мільйона копій ігор серії. Завдяки цьому загальний тираж Dark Souls офіційно перевищив позначку в 41,8 мільйона примірників.', 'photo', 'https://cdn.example.org/batonchik/42.jpg', 'published', FALSE, '2026-11-14 17:30:00+02', '2026-11-14 17:30:00+02'),
  (43, 43, NULL, 'news', '🎮 Генрі Кавілл випустив безкоштовну гру Mustache Protocol

Актор спільно з Google створив 16-бітний платформер про порятунок світу від CGI-художників. Проєкт складається з трьох рівнів, а зіграти в нього можна просто в браузері.

До 30 листопада компанія жертвує по 11 доларів на чоловіче здоров''я за кожну зіграну сесію.

Звісно, Кавілл знайшов спосіб поєднати улюблені вуса з благодійністю.', 'photo', 'https://cdn.example.org/batonchik/43.jpg', 'published', FALSE, '2026-11-14 19:02:00+02', '2026-11-14 19:02:00+02'),
  (44, 44, 100000002, 'news', 'Dust Vein з''явилася в ранньому доступі Steam

Кооперативний горор від Morenty розрахований на компанію від одного до чотирьох гравців. Команді доведеться виживати в покинутих підземних бункерах, збираючи ресурси та тікаючи від монстрів. Чудовиська вміють копіювати голоси та зовнішність союзників, а всі експедиції генеруються процедурно.

Коли союзник занадто часто просить позичити патрони, починаєш підозрювати найгірше', 'photo', 'https://cdn.example.org/batonchik/44.jpg', 'published', TRUE, '2026-11-14 20:52:00+02', '2026-11-14 20:52:00+02'),
  (45, 45, NULL, 'news', '🎵 Треки Lana Del Rey і Playboi Carti з''являться в GTA 6

Витік саундтреку гри отримав підтвердження завдяки новим трекам виконавців, а також композиціям Keith Richards.

Кіт Річардс у кримінальному мегаполісі виглядає найживішою локацією всього відкритий світу.', 'photo', 'https://cdn.example.org/batonchik/45.jpg', 'published', FALSE, '2026-11-15 08:02:00+02', '2026-11-15 08:02:00+02'),
  (46, 46, NULL, 'news', '✨ Масштабне оновлення League of Legends: New Dawn

Riot Games анонсувала глобальне оновлення для League of Legends, яке вийде у 2027 році. Воно повністю змінить інтерфейс, графіку, карту Summoner’s Rift та ігрові механіки. Трейлер показали під час фіналу чемпіонату світу 2026 року, а повноцінну презентацію проведуть у січні 2027 року.', 'photo', 'https://cdn.example.org/batonchik/46.jpg', 'published', FALSE, '2026-11-15 09:04:00+02', '2026-11-15 09:04:00+02'),
  (47, 47, NULL, 'news', '🪃 У Minecraft з''явиться метальний диск

Студія Mojang готує оновлення з новою зброєю та розширенням функцій другої руки на початок 2027 року.

Диск працює за принципом бумеранга: рикошетить від поверхонь, завдає шкоди кільком противникам і повертається до гравця. Перші подробиці розробники показали на фестивалі TwitchCon.', 'photo', 'https://cdn.example.org/batonchik/47.jpg', 'published', FALSE, '2026-11-15 11:09:00+02', '2026-11-15 11:09:00+02'),
  (48, 48, NULL, 'news', '⛏️ Minecraft на Switch 2 підтримуватиме мишку

Для версії гри під нову консоль розробляють режим миші за допомогою Joy-Con 2. Функцію вже випробовують у закритій беті, а згодом додадуть у повноцінному оновленні.

Тепер будувати замки можна прямо з дивану.', 'photo', 'https://cdn.example.org/batonchik/48.jpg', 'published', FALSE, '2026-11-15 12:44:00+02', '2026-11-15 12:44:00+02'),
  (49, 49, 100000002, 'news', 'FalleN завершує кар''єру гравця в CS2

Бразильський кіберспортсмен FalleN остаточно піде зі сцени одразу після завершення Мейджору. Кубок на турнірі BLAST Rivals може стати його останнім здобутим трофеєм у професійній кар''єрі.', 'photo', 'https://cdn.example.org/batonchik/49.jpg', 'published', TRUE, '2026-11-15 13:55:00+02', '2026-11-15 13:55:00+02'),
  (50, 50, NULL, 'news', '🚗 Повне проходження GTA VI забере понад 200 годин

Журналіст Том Хендерсон розповів, що закриття гри на 100% вимагатиме більше ніж дві сотні годин. Також у грі нібито з''являться досягнення, пов''язані з пошуком тварин — як це було в Red Dead Redemption 2.

Час писати заяву на тривалу відпустку.', 'photo', 'https://cdn.example.org/batonchik/50.jpg', 'published', FALSE, '2026-11-15 15:59:00+02', '2026-11-15 15:59:00+02'),
  (51, 51, NULL, 'news', 'Знижки на апаратне забезпечення PlayStation до Black Friday

Sony розкрила офіційні знижки на залізо до майбутнього листопадового розпродажу. Подешевшають контролери DualSense, гарнітури PlayStation VR2 та інше обладнання.', 'photo', 'https://cdn.example.org/batonchik/51.jpg', 'published', FALSE, '2026-11-15 18:05:00+02', '2026-11-15 18:05:00+02'),
  (52, 52, NULL, 'news', '📺 У GTA 6 зʼявиться власний мультсеріал

У грі запустять анімаційне шоу Macca & Friends, яке крутитимуть прямо на внутрішніх телевізорах. Автори вже випустили тизер-трейлер майбутнього проєкту.

Тепер можна буде грати в приставку всередині самої гри.', 'photo', 'https://cdn.example.org/batonchik/52.jpg', 'published', FALSE, '2026-11-15 19:44:00+02', '2026-11-15 19:44:00+02'),
  (53, 53, NULL, 'news', '🎮 Project Helix від Xbox зможе запускати ігри з ПК. Віцепрезидент компанії Джейсон Рональд заявив, що пристрій створюють насамперед як консоль із миттєвим доступом до ігор. Проте просунуті геймери отримають гнучкі налаштування продуктивності, а інтерфейс побудують на основі досвіду тестування Xbox Ally.', 'photo', 'https://cdn.example.org/batonchik/53.jpg', 'published', FALSE, '2026-11-15 21:57:00+02', '2026-11-15 21:57:00+02'),
  (54, 54, NULL, 'news', '🎮 Xbox Backwards Compatibility на ПК

Каталог сумісності поповнили 21 грою з оригінальної консолі. Серед них є Star Wars: Knights of the Old Republic, трилогія Jedi Knight та The Elder Scrolls III: Morrowind.

Для перших чотирьох проєктів також додали досягнення.', 'photo', 'https://cdn.example.org/batonchik/54.jpg', 'published', FALSE, '2026-11-16 07:45:00+02', '2026-11-16 07:45:00+02'),
  (55, 55, 100000002, 'news', '🎮 Експлойт у Dota 2 дозволяє красти речі

У матчах Dota 2 знайшли вразливість, яка дає змогу дистанційно керувати інвентарем чужих персонажів. Помилка дозволяє пересувати предмети між активними слотами та сховищем іншого гравця. Один такий випадок уже зафіксували під час рейтингової гри.

Грати стає все тривожніше, коли суперник починає сам розбирати твій закупи.', 'photo', 'https://cdn.example.org/batonchik/55.jpg', 'published', TRUE, '2026-11-16 09:40:00+02', '2026-11-16 09:40:00+02'),
  (56, 56, NULL, 'news', '🏙️ Унікальні перехожі в GTA 6

За даними The Guardian, кожного NPC у грі опрацювали вручну до найменших деталей. Жодних однаковісіньких клонів на вулицях.

Тепер випадково збити перехожого буде майже особистою трагедією.', 'photo', 'https://cdn.example.org/batonchik/56.jpg', 'published', FALSE, '2026-11-16 10:59:00+02', '2026-11-16 10:59:00+02'),
  (57, 57, NULL, 'news', '🎮 У WoW секс-іграшка допомагає створити персонажа за Орду

Через дисбаланс Blizzard заблокувала реєстрацію нових ординців. Гравцям доводиться сидіти й беззупинно тиснути Enter, чекаючи на вільне місце. Одна з геймерок автоматизувала цей процес і прикріпила вібратор, який тисне клавішу за неї.

Найкращий девайс для MMO ще не вигадували.', 'video', 'https://cdn.example.org/batonchik/57.mp4', 'published', FALSE, '2026-11-16 12:21:00+02', '2026-11-16 12:21:00+02'),
  (58, 58, 100000002, 'news', '🕹 Нова гра Unbound вийде у 2027 році

Шінджі Мікамі очікує реліз проєкту своєї студії Unbound у середині або другій половині 2027 року. За його словами, розробники готують невелику, але дуже цікаву та оригінальну гру.', 'photo', 'https://cdn.example.org/batonchik/58.jpg', 'published', TRUE, '2026-11-16 13:52:00+02', '2026-11-16 13:52:00+02'),
  (59, 59, NULL, 'news', 'Gothic 3 матиме досягнення в Steam через 20 років після релізу

Майже через два десятиліття після виходу культова RPG може отримати офіційну систему досягнень. У базі даних Valve на короткий час з''явилися понад 50 нагород, які згодом приховали. Оновлення пов''язують із майбутнім релізом Gothic 3 Classic на PlayStation 5 та Xbox Series X|S.

Перше досягнення — запустити гру без вильотів.', 'photo', 'https://cdn.example.org/batonchik/59.jpg', 'published', FALSE, '2026-11-16 15:12:00+02', '2026-11-16 15:12:00+02'),
  (60, 60, 100000002, 'news', '🍗 KFC влаштовує фальшивий похорон для фанатів GTA 6

19 листопада австралійська мережа KFC проведе фіктивну церемонію прощання з вигаданою жінкою на ім’я Ann Alibi. Все для того, щоб гравці мали офіційну причину прогуляти роботу в день релізу екшену на PS5 та Xbox Series X|S. Гостям обіцяють катафалк, труну й безкоштовне смажене курча.

Начальник точно не поставить зайвих запитань.', 'photo', 'https://cdn.example.org/batonchik/60.jpg', 'published', TRUE, '2026-11-16 17:01:00+02', '2026-11-16 17:01:00+02'),
  (61, 61, NULL, 'news', 'Euro Truck Simulator 2 зібрала 100 тисяч гравців одночасно

Онлайн гри досяг 101 783 користувачів за даними SteamDB. Симулятор вийшов у жовтні 2012 року, і це його новий історичний рекорд.

Далекобійникам знадобилося лише дванадцять років, щоб зрозуміти всю принадність черг на кордоні.', 'photo', 'https://cdn.example.org/batonchik/61.jpg', 'published', FALSE, '2026-11-16 18:54:00+02', '2026-11-16 18:54:00+02'),
  (62, 62, NULL, 'news', '⚖️ Хакер GTA 6 визнав провину

21-річний хакер, який зламав Rockstar Games і злив кадри неанонсованої GTA 6 у 2022 році, визнав свою провину за кількома пунктами звинувачень.

Судові засідання затягнулися на роки після першої появи Люсії в мережі.', 'photo', 'https://cdn.example.org/batonchik/62.jpg', 'published', FALSE, '2026-11-16 20:41:00+02', '2026-11-16 20:41:00+02'),
  (63, 63, NULL, 'news', '🏎️ Статут четвертого онлайн-турніру Fight & Flight

21 листопада пройде черговий турнір з FPV-перегонів у симуляторі Ukrainian Fight Drone Simulator: Starter Edition. До участі запрошують цивільних і військових пілотів з усієї України. Організаторами виступають Drone Fight Group та KILLHOUSE Academy.

Головне щоб борти не довелося шукати по посадках.', 'photo', 'https://cdn.example.org/batonchik/63.jpg', 'published', FALSE, '2026-11-16 21:55:00+02', '2026-11-16 21:55:00+02'),
  (64, 64, NULL, 'news', '👀 Документалка The Final Hours може отримати продовження: Джефф Кейлі тизерить Half-Life

Ведучий Джефф Кейлі знову натякає на щось пов''язане з культовим всесвітом, але сприймати це радять з великим скепсисом.

Схоже, усе зосереджено навколо його проєкту The Final Hours of Half-Life: Alyx. Є шанс, що він знову працював із Valve над матеріалом про загадковий HLX.', 'video', 'https://cdn.example.org/batonchik/64.mp4', 'published', FALSE, '2026-11-17 07:56:00+02', '2026-11-17 07:56:00+02'),
  (65, 65, 100000002, 'news', '🌤 Погода у GTA VI

Rockstar виклала шість нових кадрів із майбутньої гри. На зображеннях показали різні погодні умови.

Грози та дощі виглядають атмосферно.', 'photo', 'https://cdn.example.org/batonchik/65.jpg', 'published', TRUE, '2026-11-17 09:48:00+02', '2026-11-17 09:48:00+02'),
  (66, 66, NULL, 'news', '🎮 Heroes of Might and Magic 3 отримає ремейк

Ubisoft відкрила реєстрацію на закрите тестування оновленої стратегії, яке стартує 18 листопада. Повноцінний реліз гри запланований на 2027 рік.', 'photo', 'https://cdn.example.org/batonchik/66.jpg', 'published', FALSE, '2026-11-17 11:55:00+02', '2026-11-17 11:55:00+02'),
  (67, 67, 100000002, 'news', '🗺️ Dust 2 тепер у Bodycam

Легендарну карту перенесли у фотореалістичний шутер із жорсткими перестрілками 5 на 5.

Автор зберіг оригінальне планування та обидві точки.', 'video', 'https://cdn.example.org/batonchik/67.mp4', 'published', TRUE, '2026-11-17 13:49:00+02', '2026-11-17 13:49:00+02'),
  (68, 68, NULL, 'news', '🌍 Землю перенесли в Minecraft у масштабі 1:1

Гравець навчив нейромережу на картографічних даних і 3D-аерофотознімках. За допомогою 250 AI-агентів у гру перенесли весь світ із точним відтворенням навіть віддалених куточків.

Для запуску потрібна Minecraft Java 26.2.

Тепер можна шукати свій будинок у кубиках.', 'photo', 'https://cdn.example.org/batonchik/68.jpg', 'published', FALSE, '2026-11-17 15:25:00+02', '2026-11-17 15:25:00+02'),
  (69, 69, NULL, 'news', '💰 GTA 6 зібрала майже $1,5 млрд перед релізом

За два дні до релізу гри гравці оформили майже 15 млн передзамовлень. Вони принесли Rockstar Games близько $1,45 млрд.

У перший місяць після запуску щоденна активність у решті популярних ігор може впасти більш ніж на 10%.', 'photo', 'https://cdn.example.org/batonchik/69.jpg', 'published', FALSE, '2026-11-17 17:25:00+02', '2026-11-17 17:25:00+02'),
  (70, 70, NULL, 'news', '🏆 GTA 6 потрапила до номінантів на «Гру року»

Оголосили шістку претендентів на головну нагороду The Game Awards. Серед них опинилася GTA 6, хоча гра ще навіть не вийшла.

Рішення ухвалило журі з понад 100 світових медіа та інфлюенсерів. Церемонія відбудеться 10 грудня.

Навіщо реліз, якщо вже є номінація.', 'photo', 'https://cdn.example.org/batonchik/70.jpg', 'published', FALSE, '2026-11-17 19:29:00+02', '2026-11-17 19:29:00+02'),
  (71, 71, 100000002, 'news', '🛒 У Steam з''явився TOMIDER

Інді-студія STATIC BLOOM випустила психологічний горор про 90-і роки. Підліток на ім''я Томі намагається розгадати таємницю шкільної трагедії десятирічної давнини в містечку Офорд.

Шкільна драма в 90-х без містики навряд чи обійдеться без щоденників із замками.', 'photo', 'https://cdn.example.org/batonchik/71.jpg', 'published', TRUE, '2026-11-17 21:19:00+02', '2026-11-17 21:19:00+02'),
  (72, 72, 100000002, 'news', 'Наліпки PGL Singapore Major у CS2

До гри додали стікери турніру, серед яких є перша наліпка Сашка «s1mple noob» із 2023 року. Тепер ціни фіксовані залежно від рідкості: від 11 гривень за паперові до 1290 за золоті. Прогнозні набори коштують 433 гривні або 780 із додатковими жетонами.', 'photo', 'https://cdn.example.org/batonchik/72.jpg', 'published', TRUE, '2026-11-18 08:03:00+02', '2026-11-18 08:03:00+02'),
  (73, 73, 100000002, 'news', '❄️ Valve оновила Cobblestone для Counter-Strike 2

Valve опублікувала тизер культової мапи в засніженому оформленні. Розробники поки не назвали дату появи локації у шутері та не уточнили її статус у змагальному наборі карт.', 'photo', 'https://cdn.example.org/batonchik/73.jpg', 'published', TRUE, '2026-11-18 09:09:00+02', '2026-11-18 09:09:00+02'),
  (74, 74, 100000002, 'news', '🏀 Консолі GTA 6 для Miami Heat

Rockstar розіслали гравцям баскетбольного клубу унікальні приставки PS5 Pro, оформлені у стилі майбутньої гри.

баскетболісти тепер тренуватимуться швидше, бо гратимуться між матчами', 'video', 'https://cdn.example.org/batonchik/74.mp4', 'published', TRUE, '2026-11-18 10:54:00+02', '2026-11-18 10:54:00+02'),
  (75, 75, NULL, 'news', '🏎️ GTA 6 розігнали до 120 FPS на консолях

Розробник безкоштовної програми SmoovPlay вигадав, як зробити картинку в GTA 6 плавнішою за базові 30 FPS на PS5 та Xbox Series X/S. Софт транслює гру з консолі на ПК і через ШІ генерує додаткові кадри. Однак керування від цього швидшим не стає і лишається на рівні 30 FPS.

Зате картинка красива.', 'photo', 'https://cdn.example.org/batonchik/75.jpg', 'published', FALSE, '2026-11-18 12:00:00+02', '2026-11-18 12:00:00+02'),
  (76, 76, NULL, 'news', '🎮 Відбувся реліз GTA 6

Гру випустили після 13 років очікування, і вона вже зібрала понад мільйон глядачів на Twitch. На повне проходження відкритого світу знадобиться близько 200 годин. За прогнозами аналітиків, завтра кожен п''ятий працівник у США залишиться вдома, а серед зумерів роботу готова пропустити третина.', 'video', 'https://cdn.example.org/batonchik/76.mp4', 'published', FALSE, '2026-11-18 12:53:00+02', '2026-11-18 12:53:00+02'),
  (77, 77, NULL, 'news', '📉 Sea of Thieves зменшить розмір вдвічі

19 листопада студія Rare випустить патч, який скоротить обсяг гри приблизно на 50% на ПК та Xbox Series X. Для PS5 та Xbox Series S цей показник становитиме близько 30%. Зменшення досягли завдяки оновленому стисненню файлів, але після релізу гру доведеться завантажувати заново.', 'photo', 'https://cdn.example.org/batonchik/77.jpg', 'published', FALSE, '2026-11-18 14:44:00+02', '2026-11-18 14:44:00+02'),
  (78, 78, NULL, 'news', 'GTA 6 втратить функцію повторного проходження місій

У майбутній грі від Rockstar не вийде перегравати завершені сюжетні завдання через меню. Також там не буде нагород у вигляді медалей, а для збережень виділили 15 слотів.

Сюжет занадто розгалужений через попередні рішення гравців.', 'photo', 'https://cdn.example.org/batonchik/78.jpg', 'published', FALSE, '2026-11-18 16:15:00+02', '2026-11-18 16:15:00+02'),
  (79, 79, NULL, 'news', '🔥🔥🔥GTA 6 офіційно вийшла в Україні', 'video', 'https://cdn.example.org/batonchik/79.mp4', 'published', FALSE, '2026-11-19 00:00:00+02', '2026-11-19 00:00:00+02'),
  (80, 80, NULL, 'news', 'Marvel Rivals отримала велике оновлення

Розробники випустили оновлення для Marvel Rivals: виправлення, баланс і нові можливості.', 'video', 'https://cdn.example.org/batonchik/80.mp4', 'published', FALSE, '2026-10-21 15:01:00+02', '2026-10-21 15:01:00+02'),
  (81, 81, 100000002, 'news', 'Анонсовано нове DLC для Black Myth: Wukong

Для Black Myth: Wukong анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/81.jpg', 'published', TRUE, '2026-10-21 09:49:00+02', '2026-10-21 09:49:00+02'),
  (82, 82, 100000002, 'news', 'Гравці знайшли секрет у Hades II

Спільнота Hades II виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/82.jpg', 'published', TRUE, '2026-10-21 15:47:00+02', '2026-10-21 15:47:00+02'),
  (83, 83, NULL, 'news', 'Показали новий трейлер Civilization VII

Студія опублікувала свіжий трейлер Civilization VII, у ньому видно нові локації та геймплей.', 'video', 'https://cdn.example.org/batonchik/83.mp4', 'published', FALSE, '2026-10-21 20:27:00+02', '2026-10-21 20:27:00+02'),
  (84, 84, NULL, 'news', 'Marvel Rivals подешевшала в Steam

У Steam діє знижка на Marvel Rivals. Акція триватиме кілька днів.', NULL, NULL, 'published', FALSE, '2026-10-21 15:10:00+02', '2026-10-21 15:10:00+02'),
  (85, 85, NULL, 'news', 'Schedule I подешевшала в Steam

У Steam діє знижка на Schedule I. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/85.mp4', 'published', FALSE, '2026-10-22 16:11:00+02', '2026-10-22 16:11:00+02'),
  (86, 86, NULL, 'news', 'Вийшов патч для Dota 2

Вийшов патч для Dota 2: розробники виправили помилки й покращили продуктивність.', 'photo', 'https://cdn.example.org/batonchik/86.jpg', 'published', FALSE, '2026-10-22 09:20:00+02', '2026-10-22 09:20:00+02'),
  (87, 87, NULL, 'news', 'Black Myth: Wukong подешевшала в Steam

У Steam діє знижка на Black Myth: Wukong. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/87.mp4', 'published', FALSE, '2026-10-22 10:59:00+02', '2026-10-22 10:59:00+02'),
  (88, 88, 100000002, 'news', 'Рекорд онлайну в The Sims 4

За даними SteamDB, у The Sims 4 зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/88.jpg', 'published', TRUE, '2026-10-23 13:48:00+02', '2026-10-23 13:48:00+02'),
  (89, 89, NULL, 'news', 'Battlefield 6 отримала велике оновлення

Розробники випустили оновлення для Battlefield 6: виправлення, баланс і нові можливості.', NULL, NULL, 'published', FALSE, '2026-10-23 12:35:00+02', '2026-10-23 12:35:00+02'),
  (90, 90, NULL, 'news', 'Показали новий трейлер Diablo IV

Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/90.jpg', 'published', FALSE, '2026-10-23 16:10:00+02', '2026-10-23 16:10:00+02'),
  (91, 91, 100000002, 'news', 'Counter-Strike 2: названо дату релізу нового контенту

Автори Counter-Strike 2 назвали дату виходу нового контенту та показали короткий ролик.', 'video', 'https://cdn.example.org/batonchik/91.mp4', 'published', TRUE, '2026-10-24 16:26:00+02', '2026-10-24 16:26:00+02'),
  (92, 92, 100000002, 'news', 'Рекорд онлайну в Subnautica 2

За даними SteamDB, у Subnautica 2 зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/92.jpg', 'published', TRUE, '2026-10-24 11:40:00+02', '2026-10-24 11:40:00+02'),
  (93, 93, 100000002, 'news', 'Гравці знайшли секрет у Valorant

Спільнота Valorant виявила прихований секрет, про який не говорили розробники.', 'video', 'https://cdn.example.org/batonchik/93.mp4', 'published', TRUE, '2026-10-24 15:17:00+02', '2026-10-24 15:17:00+02'),
  (94, 94, NULL, 'news', 'Hollow Knight: Silksong отримала велике оновлення

Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/94.jpg', 'published', FALSE, '2026-10-24 16:46:00+02', '2026-10-24 16:46:00+02'),
  (95, 95, NULL, 'news', 'Hades II отримала велике оновлення

Розробники випустили оновлення для Hades II: виправлення, баланс і нові можливості.', 'video', 'https://cdn.example.org/batonchik/95.mp4', 'published', FALSE, '2026-10-25 08:54:00+02', '2026-10-25 08:54:00+02'),
  (96, 96, NULL, 'news', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', NULL, NULL, 'published', FALSE, '2026-10-25 13:12:00+02', '2026-10-25 13:12:00+02'),
  (97, 97, NULL, 'news', 'Гравці знайшли секрет у S.T.A.L.K.E.R. 2

Спільнота S.T.A.L.K.E.R. 2 виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/97.jpg', 'published', FALSE, '2026-10-25 14:59:00+02', '2026-10-25 14:59:00+02'),
  (98, 98, NULL, 'news', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/98.jpg', 'published', FALSE, '2026-10-25 12:49:00+02', '2026-10-25 12:49:00+02'),
  (99, 99, NULL, 'news', 'Гравці знайшли секрет у Black Myth: Wukong

Спільнота Black Myth: Wukong виявила прихований секрет, про який не говорили розробники.', NULL, NULL, 'published', FALSE, '2026-10-25 14:26:00+02', '2026-10-25 14:26:00+02'),
  (100, 100, NULL, 'news', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', 'video', 'https://cdn.example.org/batonchik/100.mp4', 'published', FALSE, '2026-10-25 14:19:00+02', '2026-10-25 14:19:00+02'),
  (101, 101, NULL, 'news', 'Гравці знайшли секрет у Subnautica 2

Спільнота Subnautica 2 виявила прихований секрет, про який не говорили розробники.', 'video', 'https://cdn.example.org/batonchik/101.mp4', 'published', FALSE, '2026-10-26 20:24:00+02', '2026-10-26 20:24:00+02'),
  (102, 102, 100000002, 'news', 'Dota 2 отримала велике оновлення

Розробники випустили оновлення для Dota 2: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/102.jpg', 'published', TRUE, '2026-10-26 17:17:00+02', '2026-10-26 17:17:00+02'),
  (103, 103, 100000002, 'news', 'Показали новий трейлер Helldivers 2

Студія опублікувала свіжий трейлер Helldivers 2, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/103.jpg', 'published', TRUE, '2026-10-26 15:49:00+02', '2026-10-26 15:49:00+02'),
  (104, 104, NULL, 'news', 'Call of Duty подешевшала в Steam

У Steam діє знижка на Call of Duty. Акція триватиме кілька днів.', NULL, NULL, 'published', FALSE, '2026-10-26 20:16:00+02', '2026-10-26 20:16:00+02'),
  (105, 105, NULL, 'news', 'Показали новий трейлер Helldivers 2

Студія опублікувала свіжий трейлер Helldivers 2, у ньому видно нові локації та геймплей.', 'video', 'https://cdn.example.org/batonchik/105.mp4', 'published', FALSE, '2026-10-26 16:55:00+02', '2026-10-26 16:55:00+02'),
  (106, 106, NULL, 'news', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', NULL, NULL, 'published', FALSE, '2026-10-27 09:03:00+02', '2026-10-27 09:03:00+02'),
  (107, 107, NULL, 'news', 'Гравці знайшли секрет у Helldivers 2

Спільнота Helldivers 2 виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/107.jpg', 'published', FALSE, '2026-10-27 11:21:00+02', '2026-10-27 11:21:00+02'),
  (108, 108, NULL, 'news', 'Анонсовано нове DLC для Ghost of Yotei

Для Ghost of Yotei анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'video', 'https://cdn.example.org/batonchik/108.mp4', 'published', FALSE, '2026-10-27 17:44:00+02', '2026-10-27 17:44:00+02'),
  (109, 109, NULL, 'news', 'Анонсовано нове DLC для Marvel Rivals

Для Marvel Rivals анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', NULL, NULL, 'published', FALSE, '2026-10-27 08:10:00+02', '2026-10-27 08:10:00+02'),
  (110, 110, NULL, 'news', 'Вийшов патч для S.T.A.L.K.E.R. 2

Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', 'photo', 'https://cdn.example.org/batonchik/110.jpg', 'published', FALSE, '2026-10-27 11:46:00+02', '2026-10-27 11:46:00+02'),
  (111, 111, NULL, 'news', 'Рекорд онлайну в Valorant

За даними SteamDB, у Valorant зафіксували новий рекорд одночасних гравців.', NULL, NULL, 'published', FALSE, '2026-10-27 14:28:00+02', '2026-10-27 14:28:00+02'),
  (112, 112, 100000002, 'news', 'Рекорд онлайну в Valorant

За даними SteamDB, у Valorant зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/112.jpg', 'published', TRUE, '2026-10-28 07:59:00+02', '2026-10-28 07:59:00+02'),
  (113, 113, NULL, 'news', 'Анонсовано нове DLC для Warframe

Для Warframe анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/113.jpg', 'published', FALSE, '2026-10-28 14:16:00+02', '2026-10-28 14:16:00+02'),
  (114, 114, NULL, 'news', 'Battlefield 6 отримала велике оновлення

Розробники випустили оновлення для Battlefield 6: виправлення, баланс і нові можливості.', 'video', 'https://cdn.example.org/batonchik/114.mp4', 'published', FALSE, '2026-10-28 16:18:00+02', '2026-10-28 16:18:00+02'),
  (115, 115, NULL, 'news', 'Rust: названо дату релізу нового контенту

Автори Rust назвали дату виходу нового контенту та показали короткий ролик.', 'photo', 'https://cdn.example.org/batonchik/115.jpg', 'published', FALSE, '2026-10-28 17:36:00+02', '2026-10-28 17:36:00+02'),
  (116, 116, NULL, 'news', 'Hollow Knight: Silksong подешевшала в Steam

У Steam діє знижка на Hollow Knight: Silksong. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/116.mp4', 'published', FALSE, '2026-10-28 08:07:00+02', '2026-10-28 08:07:00+02'),
  (117, 117, NULL, 'news', 'Battlefield 6 подешевшала в Steam

У Steam діє знижка на Battlefield 6. Акція триватиме кілька днів.', 'photo', 'https://cdn.example.org/batonchik/117.jpg', 'published', FALSE, '2026-10-28 15:35:00+02', '2026-10-28 15:35:00+02'),
  (118, 118, NULL, 'news', 'Вийшов патч для Helldivers 2

Вийшов патч для Helldivers 2: розробники виправили помилки й покращили продуктивність.', NULL, NULL, 'published', FALSE, '2026-10-29 08:43:00+02', '2026-10-29 08:43:00+02'),
  (119, 119, NULL, 'news', 'Анонсовано нове DLC для Counter-Strike 2

Для Counter-Strike 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/119.jpg', 'published', FALSE, '2026-10-29 10:53:00+02', '2026-10-29 10:53:00+02'),
  (120, 120, 100000002, 'news', 'Показали новий трейлер Call of Duty

Студія опублікувала свіжий трейлер Call of Duty, у ньому видно нові локації та геймплей.', NULL, NULL, 'published', TRUE, '2026-10-29 15:54:00+02', '2026-10-29 15:54:00+02'),
  (121, 121, NULL, 'news', 'Анонсовано нове DLC для Hades II

Для Hades II анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/121.jpg', 'published', FALSE, '2026-10-29 18:25:00+02', '2026-10-29 18:25:00+02'),
  (122, 122, NULL, 'news', 'Анонсовано нове DLC для Terraria

Для Terraria анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/122.jpg', 'published', FALSE, '2026-10-29 18:43:00+02', '2026-10-29 18:43:00+02'),
  (123, 123, NULL, 'news', 'Lethal Company: названо дату релізу нового контенту

Автори Lethal Company назвали дату виходу нового контенту та показали короткий ролик.', 'photo', 'https://cdn.example.org/batonchik/123.jpg', 'published', FALSE, '2026-10-30 08:56:00+02', '2026-10-30 08:56:00+02'),
  (124, 124, NULL, 'news', 'Гравці знайшли секрет у Call of Duty

Спільнота Call of Duty виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/124.jpg', 'published', FALSE, '2026-10-30 21:03:00+02', '2026-10-30 21:03:00+02'),
  (125, 125, NULL, 'news', 'Анонсовано нове DLC для Terraria

Для Terraria анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'video', 'https://cdn.example.org/batonchik/125.mp4', 'published', FALSE, '2026-10-30 21:04:00+02', '2026-10-30 21:04:00+02'),
  (126, 126, NULL, 'news', 'Рекорд онлайну в Call of Duty

За даними SteamDB, у Call of Duty зафіксували новий рекорд одночасних гравців.', NULL, NULL, 'published', FALSE, '2026-10-31 10:33:00+02', '2026-10-31 10:33:00+02'),
  (127, 127, NULL, 'news', 'Call of Duty отримала велике оновлення

Розробники випустили оновлення для Call of Duty: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/127.jpg', 'published', FALSE, '2026-10-31 11:11:00+02', '2026-10-31 11:11:00+02'),
  (128, 128, NULL, 'news', 'Hollow Knight: Silksong: названо дату релізу нового контенту

Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', NULL, NULL, 'published', FALSE, '2026-10-31 20:19:00+02', '2026-10-31 20:19:00+02'),
  (129, 129, NULL, 'news', 'Рекорд онлайну в The Sims 4

За даними SteamDB, у The Sims 4 зафіксували новий рекорд одночасних гравців.', 'video', 'https://cdn.example.org/batonchik/129.mp4', 'published', FALSE, '2026-10-31 17:25:00+02', '2026-10-31 17:25:00+02'),
  (130, 130, 100000002, 'news', 'Hollow Knight: Silksong: названо дату релізу нового контенту

Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', NULL, NULL, 'published', TRUE, '2026-10-31 11:56:00+02', '2026-10-31 11:56:00+02'),
  (131, 131, NULL, 'news', 'Показали новий трейлер Schedule I

Студія опублікувала свіжий трейлер Schedule I, у ньому видно нові локації та геймплей.', NULL, NULL, 'published', FALSE, '2026-10-31 13:26:00+02', '2026-10-31 13:26:00+02'),
  (132, 132, NULL, 'news', 'Гравці знайшли секрет у Warframe

Спільнота Warframe виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/132.jpg', 'published', FALSE, '2026-11-01 20:13:00+02', '2026-11-01 20:13:00+02'),
  (133, 133, NULL, 'news', 'Показали новий трейлер Lethal Company

Студія опублікувала свіжий трейлер Lethal Company, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/133.jpg', 'published', FALSE, '2026-11-01 15:23:00+02', '2026-11-01 15:23:00+02'),
  (134, 134, NULL, 'news', 'Dying Light отримала велике оновлення

Розробники випустили оновлення для Dying Light: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/134.jpg', 'published', FALSE, '2026-11-01 08:41:00+02', '2026-11-01 08:41:00+02'),
  (135, 135, 100000002, 'news', 'Terraria подешевшала в Steam

У Steam діє знижка на Terraria. Акція триватиме кілька днів.', NULL, NULL, 'published', TRUE, '2026-11-01 19:54:00+02', '2026-11-01 19:54:00+02'),
  (136, 136, 100000002, 'news', 'Dying Light: названо дату релізу нового контенту

Автори Dying Light назвали дату виходу нового контенту та показали короткий ролик.', NULL, NULL, 'published', TRUE, '2026-11-01 20:01:00+02', '2026-11-01 20:01:00+02'),
  (137, 137, NULL, 'news', 'Анонсовано нове DLC для S.T.A.L.K.E.R. 2

Для S.T.A.L.K.E.R. 2 анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', 'photo', 'https://cdn.example.org/batonchik/137.jpg', 'published', FALSE, '2026-11-02 08:01:00+02', '2026-11-02 08:01:00+02'),
  (138, 138, 100000002, 'news', 'Вийшов патч для Subnautica 2

Вийшов патч для Subnautica 2: розробники виправили помилки й покращили продуктивність.', 'photo', 'https://cdn.example.org/batonchik/138.jpg', 'published', TRUE, '2026-11-02 13:05:00+02', '2026-11-02 13:05:00+02'),
  (139, 139, 100000002, 'news', 'Starfield отримала велике оновлення

Розробники випустили оновлення для Starfield: виправлення, баланс і нові можливості.', 'video', 'https://cdn.example.org/batonchik/139.mp4', 'published', TRUE, '2026-11-02 20:07:00+02', '2026-11-02 20:07:00+02'),
  (140, 140, NULL, 'news', 'Elden Ring подешевшала в Steam

У Steam діє знижка на Elden Ring. Акція триватиме кілька днів.', NULL, NULL, 'published', FALSE, '2026-11-02 11:26:00+02', '2026-11-02 11:26:00+02'),
  (141, 141, 100000002, 'news', 'Warframe отримала велике оновлення

Розробники випустили оновлення для Warframe: виправлення, баланс і нові можливості.', NULL, NULL, 'published', TRUE, '2026-11-03 12:19:00+02', '2026-11-03 12:19:00+02'),
  (142, 142, NULL, 'news', 'Schedule I подешевшала в Steam

У Steam діє знижка на Schedule I. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/142.mp4', 'published', FALSE, '2026-11-03 15:18:00+02', '2026-11-03 15:18:00+02'),
  (143, 143, NULL, 'news', 'The Sims 4 подешевшала в Steam

У Steam діє знижка на The Sims 4. Акція триватиме кілька днів.', NULL, NULL, 'published', FALSE, '2026-11-03 18:18:00+02', '2026-11-03 18:18:00+02'),
  (144, 144, NULL, 'news', 'Rust подешевшала в Steam

У Steam діє знижка на Rust. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/144.mp4', 'published', FALSE, '2026-11-04 08:27:00+02', '2026-11-04 08:27:00+02'),
  (145, 145, NULL, 'news', 'Гравці знайшли секрет у Dying Light

Спільнота Dying Light виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/145.jpg', 'published', FALSE, '2026-11-04 08:28:00+02', '2026-11-04 08:28:00+02'),
  (146, 146, NULL, 'news', 'Показали новий трейлер Subnautica 2

Студія опублікувала свіжий трейлер Subnautica 2, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/146.jpg', 'published', FALSE, '2026-11-04 15:41:00+02', '2026-11-04 15:41:00+02'),
  (147, 147, NULL, 'news', 'Starfield подешевшала в Steam

У Steam діє знижка на Starfield. Акція триватиме кілька днів.', NULL, NULL, 'published', FALSE, '2026-11-04 11:38:00+02', '2026-11-04 11:38:00+02'),
  (148, 148, NULL, 'news', 'Diablo IV отримала велике оновлення

Розробники випустили оновлення для Diablo IV: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/148.jpg', 'published', FALSE, '2026-11-05 13:55:00+02', '2026-11-05 13:55:00+02'),
  (149, 149, NULL, 'news', 'Рекорд онлайну в Hades II

За даними SteamDB, у Hades II зафіксували новий рекорд одночасних гравців.', 'video', 'https://cdn.example.org/batonchik/149.mp4', 'published', FALSE, '2026-11-05 12:02:00+02', '2026-11-05 12:02:00+02'),
  (150, 150, NULL, 'news', 'Рекорд онлайну в Dying Light

За даними SteamDB, у Dying Light зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/150.jpg', 'published', FALSE, '2026-11-05 13:55:00+02', '2026-11-05 13:55:00+02'),
  (151, 151, NULL, 'news', 'Гравці знайшли секрет у Death Stranding 2

Спільнота Death Stranding 2 виявила прихований секрет, про який не говорили розробники.', 'photo', 'https://cdn.example.org/batonchik/151.jpg', 'published', FALSE, '2026-11-05 14:02:00+02', '2026-11-05 14:02:00+02'),
  (152, 152, NULL, 'news', 'Cyberpunk 2077 подешевшала в Steam

У Steam діє знижка на Cyberpunk 2077. Акція триватиме кілька днів.', 'photo', 'https://cdn.example.org/batonchik/152.jpg', 'published', FALSE, '2026-11-05 18:52:00+02', '2026-11-05 18:52:00+02'),
  (153, 153, NULL, 'news', 'Показали новий трейлер Black Myth: Wukong

Студія опублікувала свіжий трейлер Black Myth: Wukong, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/153.jpg', 'published', FALSE, '2026-11-06 17:21:00+02', '2026-11-06 17:21:00+02'),
  (154, 154, NULL, 'news', 'Helldivers 2 подешевшала в Steam

У Steam діє знижка на Helldivers 2. Акція триватиме кілька днів.', 'photo', 'https://cdn.example.org/batonchik/154.jpg', 'published', FALSE, '2026-11-06 10:38:00+02', '2026-11-06 10:38:00+02'),
  (155, 155, NULL, 'news', 'Рекорд онлайну в Diablo IV

За даними SteamDB, у Diablo IV зафіксували новий рекорд одночасних гравців.', NULL, NULL, 'published', FALSE, '2026-11-06 20:10:00+02', '2026-11-06 20:10:00+02'),
  (156, 156, NULL, 'news', 'Diablo IV: названо дату релізу нового контенту

Автори Diablo IV назвали дату виходу нового контенту та показали короткий ролик.', 'video', 'https://cdn.example.org/batonchik/156.mp4', 'published', FALSE, '2026-11-06 10:44:00+02', '2026-11-06 10:44:00+02'),
  (157, 157, NULL, 'news', 'Анонсовано нове DLC для Elden Ring

Для Elden Ring анонсували нове доповнення. Деталі та дату виходу обіцяють розкрити пізніше.', NULL, NULL, 'published', FALSE, '2026-11-07 14:04:00+02', '2026-11-07 14:04:00+02'),
  (158, 158, NULL, 'news', 'Гравці знайшли секрет у Elden Ring

Спільнота Elden Ring виявила прихований секрет, про який не говорили розробники.', NULL, NULL, 'published', FALSE, '2026-11-07 17:17:00+02', '2026-11-07 17:17:00+02'),
  (159, 159, NULL, 'news', 'Показали новий трейлер Diablo IV

Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', 'photo', 'https://cdn.example.org/batonchik/159.jpg', 'published', FALSE, '2026-11-07 21:09:00+02', '2026-11-07 21:09:00+02'),
  (160, 160, NULL, 'news', 'Вийшов патч для Valorant

Вийшов патч для Valorant: розробники виправили помилки й покращили продуктивність.', 'photo', 'https://cdn.example.org/batonchik/160.jpg', 'published', FALSE, '2026-11-07 08:06:00+02', '2026-11-07 08:06:00+02'),
  (161, 161, NULL, 'news', 'Hollow Knight: Silksong отримала велике оновлення

Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', NULL, NULL, 'published', FALSE, '2026-11-07 14:39:00+02', '2026-11-07 14:39:00+02'),
  (162, 162, NULL, 'news', 'Рекорд онлайну в Rust

За даними SteamDB, у Rust зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/162.jpg', 'published', FALSE, '2026-11-07 13:13:00+02', '2026-11-07 13:13:00+02'),
  (163, 163, NULL, 'news', 'Рекорд онлайну в Cyberpunk 2077

За даними SteamDB, у Cyberpunk 2077 зафіксували новий рекорд одночасних гравців.', 'photo', 'https://cdn.example.org/batonchik/163.jpg', 'published', FALSE, '2026-11-08 10:32:00+02', '2026-11-08 10:32:00+02'),
  (164, 164, NULL, 'news', 'Fortnite подешевшала в Steam

У Steam діє знижка на Fortnite. Акція триватиме кілька днів.', 'video', 'https://cdn.example.org/batonchik/164.mp4', 'published', FALSE, '2026-11-08 08:36:00+02', '2026-11-08 08:36:00+02'),
  (165, 165, NULL, 'news', 'Показали новий трейлер Terraria

Студія опублікувала свіжий трейлер Terraria, у ньому видно нові локації та геймплей.', NULL, NULL, 'published', FALSE, '2026-11-08 10:24:00+02', '2026-11-08 10:24:00+02'),
  (166, 166, NULL, 'news', 'Battlefield 6: названо дату релізу нового контенту

Автори Battlefield 6 назвали дату виходу нового контенту та показали короткий ролик.', NULL, NULL, 'published', FALSE, '2026-11-08 12:15:00+02', '2026-11-08 12:15:00+02'),
  (167, 167, NULL, 'news', 'Valorant: названо дату релізу нового контенту

Автори Valorant назвали дату виходу нового контенту та показали короткий ролик.', NULL, NULL, 'published', FALSE, '2026-11-09 10:39:00+02', '2026-11-09 10:39:00+02'),
  (168, 168, NULL, 'news', 'Dota 2 отримала велике оновлення

Розробники випустили оновлення для Dota 2: виправлення, баланс і нові можливості.', 'photo', 'https://cdn.example.org/batonchik/168.jpg', 'published', FALSE, '2026-11-09 14:44:00+02', '2026-11-09 14:44:00+02'),
  (169, 169, NULL, 'news', 'Вийшов патч для Ghost of Yotei

Вийшов патч для Ghost of Yotei: розробники виправили помилки й покращили продуктивність.', NULL, NULL, 'published', FALSE, '2026-11-09 13:07:00+02', '2026-11-09 13:07:00+02');
INSERT INTO publication (publication_id, draft_id, channel_id, channel_msg_id, published_at, views, views_24h, reactions) VALUES
  (1, 1, 1, 2003, '2026-11-10 08:08:00+02', 4136, 3809, 67),
  (2, 2, 1, 2005, '2026-11-10 09:19:00+02', 6984, 6411, 78),
  (3, 3, 1, 2008, '2026-11-10 11:31:00+02', 7166, 6199, 114),
  (4, 4, 1, 2011, '2026-11-10 13:17:00+02', 5190, 4343, 74),
  (5, 5, 1, 2012, '2026-11-10 14:18:00+02', 6578, 6078, 71),
  (6, 6, 1, 2014, '2026-11-10 15:28:00+02', 4480, 3976, 88),
  (7, 7, 1, 2017, '2026-11-10 16:59:00+02', 6786, 5648, 94),
  (8, 8, 1, 2018, '2026-11-10 19:10:00+02', 4269, 3866, 82),
  (9, 9, 1, 2019, '2026-11-10 20:50:00+02', 6936, 6357, 72),
  (10, 10, 1, 2020, '2026-11-11 08:01:00+02', 3992, 3658, 75),
  (11, 11, 1, 2022, '2026-11-11 09:31:00+02', 6712, 6234, 116),
  (12, 12, 1, 2025, '2026-11-11 11:12:00+02', 5469, 5037, 63),
  (13, 13, 1, 2026, '2026-11-11 13:23:00+02', 10990, 9133, 123),
  (14, 14, 1, 2028, '2026-11-11 15:33:00+02', 11905, 10542, 98),
  (15, 15, 1, 2029, '2026-11-11 17:04:00+02', 11913, 10754, 226),
  (16, 16, 1, 2032, '2026-11-11 18:35:00+02', 3956, 3284, 58),
  (17, 17, 1, 2034, '2026-11-11 20:05:00+02', 10117, 9459, 103),
  (18, 18, 1, 2037, '2026-11-11 21:35:00+02', 4515, 3960, 67),
  (19, 19, 1, 2038, '2026-11-12 08:06:00+02', 5058, 4525, 57),
  (20, 20, 1, 2040, '2026-11-12 09:57:00+02', 5385, 4527, 77),
  (21, 21, 1, 2041, '2026-11-12 11:08:00+02', 6384, 5836, 78),
  (22, 22, 1, 2043, '2026-11-12 12:39:00+02', 6447, 5958, 65),
  (23, 23, 1, 2044, '2026-11-12 14:12:00+02', 5494, 4847, 61),
  (24, 24, 1, 2046, '2026-11-12 15:22:00+02', 6049, 4963, 33),
  (25, 25, 1, 2048, '2026-11-12 17:33:00+02', 5868, 5407, 56),
  (26, 26, 1, 2050, '2026-11-12 19:16:00+02', 6324, 5616, 46),
  (27, 27, 1, 2053, '2026-11-12 21:16:00+02', 10737, 9686, 173),
  (28, 28, 1, 2054, '2026-11-13 08:07:00+02', 5703, 4720, 107),
  (29, 29, 1, 2056, '2026-11-13 09:48:00+02', 10106, 8572, 90),
  (30, 30, 1, 2059, '2026-11-13 12:00:00+02', 5096, 4579, 70),
  (31, 31, 1, 2062, '2026-11-13 13:21:00+02', 10446, 9645, 155),
  (32, 32, 1, 2063, '2026-11-13 15:02:00+02', 3724, 3064, 56),
  (33, 33, 1, 2065, '2026-11-13 16:23:00+02', 6531, 5921, 37),
  (34, 34, 1, 2067, '2026-11-13 18:26:00+02', 6701, 6022, 29),
  (35, 35, 1, 2069, '2026-11-13 20:27:00+02', 9514, 8421, 138),
  (36, 36, 1, 2070, '2026-11-13 21:37:00+02', 10536, 8669, 88),
  (37, 37, 1, 2072, '2026-11-14 08:09:00+02', 6172, 5702, 106),
  (38, 38, 1, 2073, '2026-11-14 10:09:00+02', 8605, 7924, 120),
  (39, 39, 1, 2075, '2026-11-14 11:50:00+02', 2116, 1976, 16),
  (40, 40, 1, 2076, '2026-11-14 13:30:00+02', 7467, 6850, 137),
  (41, 41, 1, 2078, '2026-11-14 15:22:00+02', 7159, 6691, 88),
  (42, 42, 1, 2080, '2026-11-14 17:33:00+02', 5243, 4465, 80),
  (43, 43, 1, 2081, '2026-11-14 19:04:00+02', 2373, 2054, 46),
  (44, 44, 1, 2084, '2026-11-14 21:14:00+02', 4209, 3821, 39),
  (45, 45, 1, 2085, '2026-11-15 08:05:00+02', 8972, 7775, 176),
  (46, 46, 1, 2086, '2026-11-15 09:25:00+02', 6822, 6332, 134),
  (47, 47, 1, 2088, '2026-11-15 11:16:00+02', 6705, 5912, 121),
  (48, 48, 1, 2089, '2026-11-15 12:46:00+02', 7707, 6874, 61),
  (49, 49, 1, 2092, '2026-11-15 14:07:00+02', 5106, 4258, 59),
  (50, 50, 1, 2094, '2026-11-15 16:18:00+02', 9892, 9200, 94),
  (51, 51, 1, 2097, '2026-11-15 18:09:00+02', 5386, 4743, 50),
  (52, 52, 1, 2099, '2026-11-15 20:09:00+02', 11456, 10030, 204),
  (53, 53, 1, 2100, '2026-11-15 22:10:00+02', 4795, 4085, 83),
  (54, 54, 1, 2103, '2026-11-16 08:01:00+02', 5278, 4943, 68),
  (55, 55, 1, 2106, '2026-11-16 09:51:00+02', 5475, 4710, 81),
  (56, 56, 1, 2108, '2026-11-16 11:22:00+02', 4882, 4196, 91),
  (57, 57, 1, 2110, '2026-11-16 12:23:00+02', 4307, 3933, 50),
  (58, 58, 1, 2111, '2026-11-16 14:04:00+02', 4058, 3742, 33),
  (59, 59, 1, 2112, '2026-11-16 15:20:00+02', 7090, 6272, 29),
  (60, 60, 1, 2113, '2026-11-16 17:13:00+02', 9646, 8267, 126),
  (61, 61, 1, 2116, '2026-11-16 19:17:00+02', 5078, 4611, 100),
  (62, 62, 1, 2118, '2026-11-16 20:58:00+02', 10042, 8542, 182),
  (63, 63, 1, 2120, '2026-11-16 21:58:00+02', 6506, 5490, 54),
  (64, 64, 1, 2121, '2026-11-17 08:10:00+02', 8679, 7184, 134),
  (65, 65, 1, 2123, '2026-11-17 10:11:00+02', 5426, 4660, 49),
  (66, 66, 1, 2124, '2026-11-17 12:02:00+02', 5097, 4769, 98),
  (67, 67, 1, 2127, '2026-11-17 14:03:00+02', 5284, 4875, 31),
  (68, 68, 1, 2129, '2026-11-17 15:35:00+02', 6679, 5737, 133),
  (69, 69, 1, 2130, '2026-11-17 17:46:00+02', 11536, 9641, 196),
  (70, 70, 1, 2131, '2026-11-17 19:32:00+02', 8757, 7368, 72),
  (71, 71, 1, 2133, '2026-11-17 21:32:00+02', 6346, 5692, 75),
  (72, 72, 1, 2136, '2026-11-18 08:05:00+02', 6835, 6162, 71),
  (73, 73, 1, 2137, '2026-11-18 09:15:00+02', 4108, 3712, 70),
  (74, 74, 1, 2139, '2026-11-18 10:56:00+02', 11395, 10251, 81),
  (75, 75, 1, 2140, '2026-11-18 12:09:00+02', 10440, 9136, 102),
  (76, 76, 1, 2143, '2026-11-18 13:04:00+02', 5537, 4601, 101),
  (77, 77, 1, 2145, '2026-11-18 14:49:00+02', 5669, 5084, 39),
  (78, 78, 1, 2147, '2026-11-18 16:30:00+02', 9177, 8223, 76),
  (79, 79, 1, 2149, '2026-11-19 00:14:00+02', 7568, 6926, 98),
  (80, 80, 1, 2152, '2026-10-21 15:24:00+02', 5256, 4641, 65),
  (81, 81, 1, 2155, '2026-10-21 09:52:00+02', 6857, 6412, 94),
  (82, 82, 1, 2158, '2026-10-21 16:01:00+02', 2806, 2316, 54),
  (83, 83, 1, 2161, '2026-10-21 20:38:00+02', 4414, 4068, 47),
  (84, 84, 1, 2162, '2026-10-21 15:15:00+02', 6188, 5444, 46),
  (85, 85, 1, 2163, '2026-10-22 16:29:00+02', 7075, 6242, 136),
  (86, 86, 1, 2165, '2026-10-22 09:36:00+02', 6339, 5502, 25),
  (87, 87, 1, 2167, '2026-10-22 11:03:00+02', 6581, 5840, 121),
  (88, 88, 1, 2170, '2026-10-23 13:56:00+02', 3087, 2555, 22),
  (89, 89, 1, 2172, '2026-10-23 12:39:00+02', 3614, 2986, 34),
  (90, 90, 1, 2173, '2026-10-23 16:25:00+02', 4790, 4026, 31),
  (91, 91, 1, 2175, '2026-10-24 16:48:00+02', 5271, 4680, 64),
  (92, 92, 1, 2177, '2026-10-24 11:52:00+02', 1259, 1089, 24),
  (93, 93, 1, 2178, '2026-10-24 15:40:00+02', 7611, 6784, 100),
  (94, 94, 1, 2181, '2026-10-24 17:11:00+02', 2867, 2609, 18),
  (95, 95, 1, 2184, '2026-10-25 09:04:00+02', 4749, 3963, 36),
  (96, 96, 1, 2186, '2026-10-25 13:28:00+02', 4124, 3602, 57),
  (97, 97, 1, 2189, '2026-10-25 15:18:00+02', 9729, 8240, 146),
  (98, 98, 1, 2191, '2026-10-25 13:10:00+02', 4590, 4266, 57),
  (99, 99, 1, 2192, '2026-10-25 14:44:00+02', 5917, 5264, 65),
  (100, 100, 1, 2194, '2026-10-25 14:40:00+02', 6501, 6098, 91),
  (101, 101, 1, 2197, '2026-10-26 20:42:00+02', 7174, 6696, 56),
  (102, 102, 1, 2198, '2026-10-26 17:24:00+02', 4365, 3848, 43),
  (103, 103, 1, 2201, '2026-10-26 16:05:00+02', 5313, 4358, 96),
  (104, 104, 1, 2203, '2026-10-26 20:21:00+02', 7362, 6526, 86),
  (105, 105, 1, 2204, '2026-10-26 17:11:00+02', 2188, 1818, 32),
  (106, 106, 1, 2207, '2026-10-27 09:28:00+02', 7783, 6620, 99),
  (107, 107, 1, 2210, '2026-10-27 11:27:00+02', 6002, 5593, 31),
  (108, 108, 1, 2211, '2026-10-27 18:05:00+02', 5801, 4883, 62),
  (109, 109, 1, 2214, '2026-10-27 08:35:00+02', 4565, 4026, 87),
  (110, 110, 1, 2216, '2026-10-27 12:07:00+02', 5671, 5084, 82),
  (111, 111, 1, 2218, '2026-10-27 14:41:00+02', 6508, 5910, 108),
  (112, 112, 1, 2221, '2026-10-28 08:23:00+02', 6116, 5579, 66),
  (113, 113, 1, 2224, '2026-10-28 14:19:00+02', 6526, 5708, 96),
  (114, 114, 1, 2227, '2026-10-28 16:33:00+02', 3777, 3457, 19),
  (115, 115, 1, 2230, '2026-10-28 17:55:00+02', 6777, 6235, 74),
  (116, 116, 1, 2231, '2026-10-28 08:26:00+02', 5016, 4458, 85),
  (117, 117, 1, 2234, '2026-10-28 15:40:00+02', 3304, 2790, 21),
  (118, 118, 1, 2236, '2026-10-29 08:56:00+02', 6510, 5861, 54),
  (119, 119, 1, 2239, '2026-10-29 11:12:00+02', 3787, 3167, 24),
  (120, 120, 1, 2242, '2026-10-29 16:16:00+02', 7203, 6217, 36),
  (121, 121, 1, 2244, '2026-10-29 18:38:00+02', 6091, 5644, 116),
  (122, 122, 1, 2245, '2026-10-29 19:06:00+02', 7425, 6954, 113),
  (123, 123, 1, 2248, '2026-10-30 09:18:00+02', 4990, 4243, 98),
  (124, 124, 1, 2251, '2026-10-30 21:26:00+02', 4976, 4117, 71),
  (125, 125, 1, 2254, '2026-10-30 21:23:00+02', 2556, 2111, 34),
  (126, 126, 1, 2256, '2026-10-31 10:55:00+02', 6524, 5854, 55),
  (127, 127, 1, 2259, '2026-10-31 11:29:00+02', 5828, 5200, 40),
  (128, 128, 1, 2261, '2026-10-31 20:27:00+02', 6772, 6047, 107),
  (129, 129, 1, 2263, '2026-10-31 17:49:00+02', 5135, 4319, 79),
  (130, 130, 1, 2266, '2026-10-31 11:59:00+02', 5765, 5303, 94),
  (131, 131, 1, 2267, '2026-10-31 13:44:00+02', 4787, 4224, 29),
  (132, 132, 1, 2268, '2026-11-01 20:36:00+02', 8453, 7209, 98),
  (133, 133, 1, 2270, '2026-11-01 15:33:00+02', 3726, 3058, 48),
  (134, 134, 1, 2272, '2026-11-01 09:03:00+02', 7149, 6371, 40),
  (135, 135, 1, 2274, '2026-11-01 20:03:00+02', 4098, 3581, 51),
  (136, 136, 1, 2275, '2026-11-01 20:06:00+02', 5678, 4782, 44),
  (137, 137, 1, 2278, '2026-11-02 08:03:00+02', 9185, 8074, 86),
  (138, 138, 1, 2279, '2026-11-02 13:11:00+02', 4560, 3821, 62),
  (139, 139, 1, 2281, '2026-11-02 20:28:00+02', 4390, 3986, 80),
  (140, 140, 1, 2283, '2026-11-02 11:31:00+02', 4265, 3566, 56),
  (141, 141, 1, 2286, '2026-11-03 12:31:00+02', 2309, 2119, 12),
  (142, 142, 1, 2287, '2026-11-03 15:26:00+02', 7434, 6501, 146),
  (143, 143, 1, 2289, '2026-11-03 18:43:00+02', 1226, 1131, 20),
  (144, 144, 1, 2291, '2026-11-04 08:33:00+02', 3739, 3489, 56),
  (145, 145, 1, 2293, '2026-11-04 08:50:00+02', 4690, 4021, 53),
  (146, 146, 1, 2295, '2026-11-04 16:03:00+02', 5566, 5157, 61),
  (147, 147, 1, 2296, '2026-11-04 11:41:00+02', 4648, 3863, 57),
  (148, 148, 1, 2298, '2026-11-05 14:03:00+02', 5586, 4983, 52),
  (149, 149, 1, 2301, '2026-11-05 12:14:00+02', 4903, 4434, 82),
  (150, 150, 1, 2304, '2026-11-05 14:12:00+02', 5549, 4706, 54),
  (151, 151, 1, 2306, '2026-11-05 14:21:00+02', 4755, 4119, 22),
  (152, 152, 1, 2308, '2026-11-05 18:59:00+02', 6074, 5503, 32),
  (153, 153, 1, 2309, '2026-11-06 17:41:00+02', 3568, 3279, 35),
  (154, 154, 1, 2312, '2026-11-06 10:46:00+02', 6343, 5573, 116),
  (155, 155, 1, 2314, '2026-11-06 20:34:00+02', 4112, 3513, 26),
  (156, 156, 1, 2316, '2026-11-06 10:48:00+02', 6588, 5789, 53),
  (157, 157, 1, 2319, '2026-11-07 14:25:00+02', 7014, 6058, 78),
  (158, 158, 1, 2321, '2026-11-07 17:26:00+02', 5442, 4855, 55),
  (159, 159, 1, 2322, '2026-11-07 21:30:00+02', 4974, 4602, 56),
  (160, 160, 1, 2324, '2026-11-07 08:20:00+02', 8765, 8179, 84),
  (161, 161, 1, 2325, '2026-11-07 14:46:00+02', 7119, 6594, 75),
  (162, 162, 1, 2328, '2026-11-07 13:15:00+02', 5614, 5054, 25),
  (163, 163, 1, 2331, '2026-11-08 10:54:00+02', 3998, 3752, 49),
  (164, 164, 1, 2334, '2026-11-08 08:44:00+02', 5793, 5308, 48),
  (165, 165, 1, 2336, '2026-11-08 10:40:00+02', 5693, 5347, 113),
  (166, 166, 1, 2339, '2026-11-08 12:28:00+02', 4357, 3989, 32),
  (167, 167, 1, 2341, '2026-11-09 10:46:00+02', 5884, 5444, 49),
  (168, 168, 1, 2343, '2026-11-09 15:05:00+02', 5034, 4231, 51),
  (169, 169, 1, 2344, '2026-11-09 13:31:00+02', 5836, 5411, 47);
ALTER TABLE publication ENABLE TRIGGER trg_publication_sync;

INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (170, 390, 'news', 'Рекорд онлайну в Ghost of Yotei

За даними SteamDB, у Ghost of Yotei зафіксували новий рекорд одночасних гравців.', now() - interval '61 hours');
UPDATE draft SET status = 'scheduled', publish_at = now() + interval '8 hours' WHERE draft_id = 170;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (171, 391, 'news', 'Показали новий трейлер Diablo IV

Студія опублікувала свіжий трейлер Diablo IV, у ньому видно нові локації та геймплей.', now() - interval '68 hours');
UPDATE draft SET status = 'scheduled', publish_at = now() + interval '6 hours' WHERE draft_id = 171;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (172, 392, 'news', 'Показали новий трейлер Call of Duty

Студія опублікувала свіжий трейлер Call of Duty, у ньому видно нові локації та геймплей.', now() - interval '29 hours');
UPDATE draft SET status = 'scheduled', publish_at = now() + interval '3 hours' WHERE draft_id = 172;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (173, 393, 'news', 'Hollow Knight: Silksong: названо дату релізу нового контенту

Автори Hollow Knight: Silksong назвали дату виходу нового контенту та показали короткий ролик.', now() - interval '20 hours');
UPDATE draft SET status = 'scheduled', publish_at = now() + interval '7 hours' WHERE draft_id = 173;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (174, 394, 'news', 'Hollow Knight: Silksong отримала велике оновлення

Розробники випустили оновлення для Hollow Knight: Silksong: виправлення, баланс і нові можливості.', now() - interval '45 hours');
UPDATE draft SET status = 'deleted' WHERE draft_id = 174;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (175, 395, 'news', 'Dota 2 подешевшала в Steam

У Steam діє знижка на Dota 2. Акція триватиме кілька днів.', now() - interval '15 hours');
UPDATE draft SET status = 'deleted' WHERE draft_id = 175;
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (176, 396, 'news', 'Palworld отримала велике оновлення

Розробники випустили оновлення для Palworld: виправлення, баланс і нові можливості.', now() - interval '70 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (177, 397, 'news', 'Вийшов патч для Counter-Strike 2

Вийшов патч для Counter-Strike 2: розробники виправили помилки й покращили продуктивність.', now() - interval '30 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (178, 398, 'news', 'Вийшов патч для Baldur''s Gate 3

Вийшов патч для Baldur''s Gate 3: розробники виправили помилки й покращили продуктивність.', now() - interval '45 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (179, 399, 'news', 'Вийшов патч для Baldur''s Gate 3

Вийшов патч для Baldur''s Gate 3: розробники виправили помилки й покращили продуктивність.', now() - interval '4 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (180, 400, 'news', 'Вийшов патч для S.T.A.L.K.E.R. 2

Вийшов патч для S.T.A.L.K.E.R. 2: розробники виправили помилки й покращили продуктивність.', now() - interval '68 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (181, 401, 'news', 'Terraria отримала велике оновлення

Розробники випустили оновлення для Terraria: виправлення, баланс і нові можливості.', now() - interval '40 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (182, 402, 'news', 'Вийшов патч для Dying Light

Вийшов патч для Dying Light: розробники виправили помилки й покращили продуктивність.', now() - interval '61 hours');
INSERT INTO draft (draft_id, article_id, kind, body, created_at) VALUES (183, 403, 'news', 'Рекорд онлайну в Starfield

За даними SteamDB, у Starfield зафіксували новий рекорд одночасних гравців.', now() - interval '22 hours');
SELECT setval(pg_get_serial_sequence('article', 'article_id'), (SELECT max(article_id) FROM article));
SELECT setval(pg_get_serial_sequence('draft', 'draft_id'), (SELECT max(draft_id) FROM draft));
SELECT setval(pg_get_serial_sequence('publication', 'publication_id'), (SELECT max(publication_id) FROM publication));
SELECT setval(pg_get_serial_sequence('tag', 'tag_id'), (SELECT max(tag_id) FROM tag));
UPDATE channel SET subscribers = 1850 WHERE handle = 'batonchiknews';
COMMIT;
