# LX HydeCo Underground Split-Screen Fix

**Your own breathing panel, in your own half, on your own gamepad**

![LX HydeCo Underground Split-Screen Fix](42/poster.png)

> HydeCo is better prepared for several players than most mods. This does not pretend otherwise - it fixes the one thing that was genuinely broken, and leaves the rest alone.

`Project Zomboid B42.21+` · `v1.0.0` · `CC0`

[English](#english) · [Español](#español) · [Русский](#русский)

---

## English

This mod is part of the **LX Split-Screen Suite**, seven mods that make Project Zomboid B42 playable in 2–4 player couch co-op, with or without a gamepad. Each one stands alone — install only what you need.

### Why split-screen?

Split-screen is the mode that carries the most bugs in stable B42 — and the mods worth playing with, like Bandits and Project A-Life, are built for singleplayer and online multiplayer. Nobody is fixing couch co-op. This suite exists to close that gap: to make split-screen as playable as the modes that get the attention.

### Why gamepad?

B42 keeps improving controller support, but it is still rough, and the aim-and-shoot rework left gunplay on a gamepad close to unusable — you cannot even shoot a zombie lying on the ground. Split-screen *with* a gamepad is the worst case the game offers. These mods give PZ back an aim that was designed for a stick: assist on the vertical axis, B41-style lock-on, per-player aim state, and a lot more.

### What it does

- **Player 2 could not open the breathing panel at all** — There was ONE panel for the whole game. It lived in a single global, was measured and centred against the WHOLE window, always read player 1's worn gear, and opened only on a key press. In split-screen the keyboard and the mouse both belong to player 1, so player 2 had no route in: not the key, not the mouse, not a gamepad. In a mod about air underground, that is being locked out of the dashboard.
- **Now every player has their own, in their own half** — One panel per player, kept in a per-player registry instead of that single global, centred inside the viewport of whoever opened it, and showing THAT character's mask and tank. Fitting a filter or flipping an SCBA on acts on the owner's gear, not on player 1's.
- **Your own gamepad opens it and drives it** — A new entry in your own context menu opens your panel, which is the one menu in Project Zomboid that belongs to the player who asked and takes that player's controller focus. The panel's buttons are hand-drawn rectangles, not ISButtons, so there was nothing for ordinary joypad navigation to find; its render fills a list of every enabled button, and that list is what the d-pad now walks. A presses, B closes. The panel only takes a controller that player actually has, and releases it on close or on any error.
- **Notices land in your half, not on the dividing line** — The notice dialog was centred against the whole window and always created as player 1's dialog, so with a vertical split it fell straight across the seam. It now measures against the right player's half and is built as that player's dialog, which is all its built-in gamepad support needed.
- **What HydeCo already gets right is left alone** — Most of what looks like a hardcoded player is not one, and none of it is touched. The tooltip follows the MOUSE, and in split-screen the mouse is player 1's. The depth meter and the mining row hang off vanilla's own clock, which is one widget for the window. The world temperature cannot have two values. And where the air reading is shared between players, the author says so in a comment, as a decision taken. Fixing those would have made the mod worse.
- **Nothing of HydeCo is redistributed** — Its files are read from your installed copy at load time, patched in memory and run from there. If HydeCo updates and a snippet no longer matches, that patch is skipped with a note in console.txt and the original code runs unchanged.

### Requirements

| Mod | Workshop | |
|---|---|---|
| HydeCo. Knox Underground! | [3811471690](https://steamcommunity.com/sharedfiles/filedetails/?id=3811471690) | required |

**Load order:** load this **after** `HydeCo. Knox Underground!`. `mod.info` already declares it.

### Installing

**From the Steam Workshop (recommended)**
Subscribe on the Workshop page. Steam downloads it; then start Project Zomboid, go to
**Mods** in the main menu and enable it. In split-screen, enabling it once covers all players.

**Manually**
1. Download this repository (green **Code** button -> **Download ZIP**) and unzip it.
2. Copy the folder `LX_HydeCoSplit` into your Zomboid mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
   The result must be `...\Zomboid\mods\LX_HydeCoSplit\42\mod.info`.
3. Start the game, open **Mods** in the main menu and enable **LX HydeCo Underground Split-Screen Fix**.

### Notes

- **Nothing is installed inside HydeCo's folder.** Each patch is matched against an exact snippet; if HydeCo updates and a snippet no longer matches, that patch is skipped with a note in `console.txt` and its original code runs unchanged. 10 changes across 2 files, both compiled before shipping.
- The key binding still works exactly as before for whoever plays on the keyboard. The context menu entry is an addition, not a replacement.
- Verified against a split-screen simulator: 24 checks covering per-player panels, per-player viewports, d-pad navigation, button activation and controller release. A player on keyboard and mouse is left untouched.
- Must load **after** HydeCo. Knox Underground!. `mod.info` already declares it.
- Credit where it is due: HydeCo. Knox Underground! is by HydeCo and is not mine. It is also one of the more split-screen-aware mods I have read, which is why this fixes two things rather than forty.

### License

**CC0 1.0 Universal** — public domain dedication. Do whatever you want with it: copy it, change it, put it in a modpack, publish it, sell it. No permission needed, no credit required (though it is always welcome). See `LICENSE`.

### Support

If these mods made your co-op run work, you can buy me a coffee — [![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/T2O829VMQJ)

### The rest of the suite

- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes) — Split-screen stability: vehicle crash, player 2 aiming, map stutter, error spam.
- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim) — Controller aim assist and B41-style lock-on, per local player.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING) — B41-style build menu in the context menu, because B42's window does not fit.
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit) — Project A-Life NPCs react to every local player, not just player 1.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit) — Bandits target the right player, companions follow who recruited them.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE) — A configurable starter kit per local character.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE) — A configurable skill floor per local character.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit) — Theodore, the family NPC, reacts to every local player and works with a gamepad.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit) — Bandit settlements open on your half of the screen, take a gamepad, and keep appearing as you travel.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit) — Both players can fly the helicopters, each on their own gamepad, with analog stick control.

---

## Español

> HydeCo esta mejor preparado para varios jugadores que la mayoria. Este mod no finge lo contrario: arregla lo unico que estaba realmente roto y no toca el resto.

Este mod es parte de la **LX Split-Screen Suite**, siete mods que hacen jugable Project Zomboid B42 en coop de sillón de 2 a 4 jugadores, con o sin mando. Cada uno funciona por separado — instalá solo lo que precises.

### ¿Por qué pantalla dividida?

Es la modalidad con más bugs en la B42 estable — y los mods que valen la pena, como Bandits y Project A-Life, están pensados para un jugador y multijugador online. Nadie arregla el coop de sillón. Esta suite existe para cerrar esa brecha: dejar la pantalla dividida a la par de las modalidades que sí reciben atención.

### ¿Por qué mando?

La B42 viene mejorando el soporte de mando, pero todavía deja mucho que desear, y el rework de apuntado y disparo dejó el tiroteo con mando casi imposible — ni siquiera podés dispararle a un zombi en el suelo. Pantalla dividida *con* mando es el peor escenario posible del juego. Estos mods le devuelven a PZ un apuntado pensado para stick: asistencia en el eje vertical, fijado de blanco estilo B41, estado de apuntado por jugador, y bastante más.

### Qué hace

- **El jugador 2 no podia ni abrir el panel de respiracion** — Habia UN SOLO panel para toda la partida. Vivia en una variable global unica, se media y se centraba contra la ventana ENTERA, leia siempre el equipo del jugador 1, y se abria solo con una tecla. En pantalla dividida el teclado y el mouse son los dos del jugador 1, asi que el jugador 2 no tenia por donde entrar: ni la tecla, ni el mouse, ni un mando. En un mod que trata del aire bajo tierra, eso es quedarse afuera del tablero.
- **Ahora cada jugador tiene el suyo, en su propia mitad** — Un panel por jugador, en un registro por jugador en vez de aquella global unica, centrado dentro del viewport de quien lo abrio, y mostrando la mascara y el tanque de ESE personaje. Calzar un filtro o encender un SCBA actua sobre el equipo del dueño, no sobre el del jugador 1.
- **Tu propio mando lo abre y lo maneja** — Una entrada nueva en tu propio menu contextual abre tu panel, que es el unico menu de Project Zomboid que pertenece al jugador que lo pidio y toma el foco de SU mando. Los botones del panel son rectangulos dibujados a mano, no ISButton, asi que la navegacion comun por joypad no encontraba nada; pero su render arma una lista con cada boton habilitado, y esa lista es la que ahora recorre la cruceta. A activa, B cierra. El panel solo toma el mando que ese jugador realmente tiene, y lo suelta al cerrar o ante cualquier error.
- **Los avisos caen en tu mitad, no sobre la linea divisoria** — El aviso modal se centraba contra la ventana entera y se creaba siempre como dialogo del jugador 1, asi que con division vertical caia justo sobre la union. Ahora se mide contra la mitad del jugador correcto y se construye como dialogo de ese jugador, que era lo unico que le faltaba a su soporte de mando, que ya traia.
- **Lo que HydeCo ya hace bien no se toca** — Casi todo lo que parece un jugador clavado no lo es, y nada de eso se toca. El tooltip sigue al MOUSE, y en pantalla dividida el mouse es del jugador 1. El medidor de profundidad y la fila de mineria se cuelgan del reloj de vanilla, que es uno solo para la ventana. La temperatura del mundo no puede tener dos valores. Y donde la lectura de aire se comparte entre jugadores, el autor lo dice en un comentario, como decision tomada. Arreglar eso habria empeorado el mod.
- **No se redistribuye nada de HydeCo** — Sus archivos se leen de tu copia instalada al cargar, se parchean en memoria y se ejecutan desde ahi. Si HydeCo se actualiza y un fragmento deja de coincidir, ese parche se omite con un aviso en console.txt y el codigo original corre sin cambios.

### Requisitos

| Mod | Workshop | |
|---|---|---|
| HydeCo. Knox Underground! | [3811471690](https://steamcommunity.com/sharedfiles/filedetails/?id=3811471690) | obligatorio |

**Orden de carga:** cargá este **después** de `HydeCo. Knox Underground!`. El `mod.info` ya lo declara.

### Instalación

**Desde el Steam Workshop (recomendado)**
Suscribite en la página del Workshop. Steam lo descarga solo; después abrí Project Zomboid,
andá a **Mods** en el menú principal y activalo. En pantalla dividida, con activarlo una vez
alcanza para todos los jugadores.

**A mano**
1. Descargá este repositorio (botón verde **Code** -> **Download ZIP**) y descomprimilo.
2. Copiá la carpeta `LX_HydeCoSplit` a tu carpeta de mods de Zomboid:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
   Tiene que quedar `...\Zomboid\mods\LX_HydeCoSplit\42\mod.info`.
3. Abrí el juego, entrá a **Mods** en el menú principal y activá **LX HydeCo Underground Split-Screen Fix**.

### Notas

- **No se instala nada dentro de la carpeta de HydeCo.** Cada parche se compara contra un fragmento exacto; si HydeCo se actualiza y un fragmento deja de coincidir, ese parche se omite con un aviso en `console.txt` y su codigo original corre sin cambios. 10 cambios en 2 archivos, los dos compilados antes de publicar.
- La tecla sigue funcionando exactamente igual para quien juega con teclado. La entrada del menu contextual es un agregado, no un reemplazo.
- Verificado con un simulador de pantalla dividida: 24 pruebas sobre paneles por jugador, viewports por jugador, navegacion con cruceta, accionado de botones y liberacion del mando. A quien juega con teclado y mouse no se le cambia nada.
- Debe cargar **despues** de HydeCo. Knox Underground!. El `mod.info` ya lo declara.
- El credito donde corresponde: HydeCo. Knox Underground! es de HydeCo y no es mio. Ademas es uno de los mods mas conscientes de la pantalla dividida que lei, y por eso esto arregla dos cosas y no cuarenta.

### Licencia

**CC0 1.0 Universal** — dedicado al dominio público. Hacé lo que quieras: copialo, cambialo, metélo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver `LICENSE`.

### Apoyar

Si estos mods te arreglaron el coop, podés invitarme un café — [![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/T2O829VMQJ)

### El resto de la suite

- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes) — Estabilidad en pantalla dividida: crash de vehículos, apuntado del jugador 2, tirones del mapa, spam de errores.
- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim) — Asistencia de apuntado con mando y fijado de blanco estilo B41, por jugador local.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING) — Menú de construcción estilo B41 en el menú contextual, porque la ventana de B42 no entra.
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit) — Los NPCs de Project A-Life reaccionan a todos los jugadores locales, no solo al 1.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit) — Los bandidos apuntan al jugador correcto, los compañeros siguen a quien los reclutó.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE) — Un equipo inicial configurable por personaje local.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE) — Un piso de habilidades configurable por personaje local.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit) — Theodore, el NPC familiar, reacciona a todos los jugadores locales y anda con mando.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit) — Los asentamientos de bandidos se abren en tu mitad de pantalla, andan con mando, y siguen apareciendo mientras viajas.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit) — Los dos jugadores pueden volar los helicopteros, cada uno con su mando y control analogico.

---

## Русский

> HydeCo подготовлен к нескольким игрокам лучше большинства модов. Здесь это не замалчивается: исправлено лишь то, что действительно сломано.

Этот мод входит в набор **LX Split-Screen Suite** — семь модов, которые делают Project Zomboid B42 играбельным в совместной игре на диване для 2–4 человек, с геймпадом или без. Каждый работает сам по себе — ставьте только нужное.

### Почему разделённый экран?

Разделённый экран — режим с наибольшим числом ошибок в стабильной B42, а моды, ради которых стоит играть, вроде Bandits и Project A-Life, сделаны под одиночную игру и сетевой мультиплеер. Совместной игрой на диване не занимается никто. Этот набор существует, чтобы закрыть пробел: сделать разделённый экран таким же играбельным, как режимы, которым достаётся внимание.

### Почему геймпад?

B42 продолжает улучшать поддержку контроллеров, но она всё ещё сырая, а переработка прицеливания и стрельбы сделала перестрелки с геймпада почти невозможными — вы даже не можете выстрелить в зомби, лежащего на полу. Разделённый экран *вместе* с геймпадом — худший случай, который предлагает игра. Эти моды возвращают PZ прицеливание, рассчитанное на стик: помощь по вертикальной оси, захват цели в стиле B41, отдельное состояние прицеливания для каждого игрока и многое другое.

### Что делает

- **Второй игрок вообще не мог открыть панель дыхания** — Панель была ОДНА на всю игру. Она жила в единственной глобальной переменной, измерялась относительно ВСЕГО окна, всегда читала снаряжение первого игрока и открывалась только клавишей. На разделённом экране и клавиатура, и мышь принадлежат первому игроку, так что второму не было пути: ни клавиша, ни мышь, ни геймпад. В моде про воздух под землёй это значит остаться без приборной панели.
- **Теперь у каждого своя, в своей половине** — По панели на игрока, в реестре по игрокам вместо той единственной глобальной, отцентрованная в области того, кто её открыл, и показывающая маску и баллон ИМЕННО этого персонажа. Установка фильтра или включение SCBA действует на снаряжение владельца, а не первого игрока.
- **Ваш геймпад её открывает и ею управляет** — Новый пункт в вашем контекстном меню открывает вашу панель — это единственное меню в Project Zomboid, которое принадлежит вызвавшему игроку и забирает фокус ЕГО геймпада. Кнопки панели нарисованы вручную, а не сделаны из ISButton, поэтому обычной навигации было нечего найти; но её render собирает список всех активных кнопок, и именно по нему теперь ходит крестовина. A нажимает, B закрывает.
- **Уведомления появляются в вашей половине, а не на линии раздела** — Модальное уведомление центрировалось относительно всего окна и всегда создавалось как диалог первого игрока, так что при вертикальном разделении попадало прямо на стык. Теперь оно измеряется по половине нужного игрока и создаётся как его диалог.
- **То, что HydeCo уже делает правильно, не трогается** — Почти всё, что выглядит как жёстко заданный игрок, таковым не является. Подсказка следует за МЫШЬЮ, а она принадлежит первому игроку. Глубиномер и строка добычи крепятся к штатным часам игры. У мира не может быть двух температур. А там, где показание воздуха общее, автор прямо пишет об этом в комментарии.
- **Ничего из HydeCo не распространяется** — Его файлы читаются из вашей копии при загрузке, патчатся в памяти и запускаются оттуда. Если мод обновится и фрагмент перестанет совпадать, патч пропускается с записью в console.txt.

### Требования

| Mod | Workshop | |
|---|---|---|
| HydeCo. Knox Underground! | [3811471690](https://steamcommunity.com/sharedfiles/filedetails/?id=3811471690) | обязательно |

**Порядок загрузки:** загружайте этот мод **после** `HydeCo. Knox Underground!`. `mod.info` уже это объявляет.

### Установка

**Из Steam Workshop (рекомендуется)**
Подпишитесь на странице Workshop. Steam скачает мод сам; затем запустите Project Zomboid,
откройте **Моды** в главном меню и включите его. При разделённом экране достаточно включить
один раз — это работает для всех игроков.

**Вручную**
1. Скачайте этот репозиторий (зелёная кнопка **Code** -> **Download ZIP**) и распакуйте.
2. Скопируйте папку `LX_HydeCoSplit` в папку модов Zomboid:
   - Windows: `C:\Users\<вы>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
   Должно получиться `...\Zomboid\mods\LX_HydeCoSplit\42\mod.info`.
3. Запустите игру, откройте **Моды** в главном меню и включите **LX HydeCo Underground Split-Screen Fix**.

### Примечания

- **Внутрь папки HydeCo ничего не устанавливается.** Если мод обновится и фрагмент перестанет совпадать, этот патч пропускается. 10 изменений в 2 файлах, оба скомпилированы перед публикацией.
- Клавиша работает в точности как раньше для того, кто играет на клавиатуре. Пункт контекстного меню — дополнение, а не замена.
- Проверено на симуляторе разделённого экрана: 24 проверки. Игрока с клавиатурой и мышью это не затрагивает.
- Загружать **после** HydeCo. Knox Underground!.
- HydeCo. Knox Underground! — мод HydeCo, не мой. Это один из самых внимательных к разделённому экрану модов, которые я читал, поэтому здесь исправлены две вещи, а не сорок.

### Лицензия

**CC0 1.0 Universal** — передано в общественное достояние. Делайте что угодно: копируйте, изменяйте, включайте в сборки модов, публикуйте, продавайте. Разрешение не требуется, указание авторства не обязательно (но всегда приятно). См. `LICENSE`.

### Поддержать

Если эти моды помогли вашей совместной игре, можете угостить меня кофе — [![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/T2O829VMQJ)

### Остальные моды набора

- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes) — Стабильность разделённого экрана: вылет транспорта, прицеливание второго игрока, подтормаживания карты.
- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim) — Помощь прицеливания с геймпада и захват цели в стиле B41 для каждого локального игрока.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING) — Меню строительства в стиле B41 в контекстном меню, потому что окно B42 не помещается.
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit) — NPC из Project A-Life реагируют на всех локальных игроков, а не только на первого.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit) — Бандиты целятся в нужного игрока, напарники следуют за тем, кто их нанял.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE) — Настраиваемый стартовый набор для каждого локального персонажа.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE) — Настраиваемый минимальный уровень навыков для каждого локального персонажа.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit) — Theodore реагирует на всех локальных игроков и работает с геймпадом.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit) — Поселения бандитов открываются на вашей половине экрана, работают с геймпадом и продолжают появляться по мере путешествия.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit) — Оба игрока могут летать на вертолётах, каждый со своим геймпадом и аналоговым управлением.

