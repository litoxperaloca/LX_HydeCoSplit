-- LX_HydeCoSplit: reemplaza este archivo de HydeCo Knox Underground por un
-- cargador que lee el ORIGINAL instalado, le aplica los cambios en memoria y
-- lo ejecuta. Si un fragmento deja de coincidir porque HydeCo se actualizo,
-- ese parche se omite con aviso en console.txt y el aviso sigue andando.
--
-- El aviso modal se media y se centraba contra la ventana ENTERA, y se creaba
-- siempre como ISModalDialog del jugador 0. Con division vertical caia justo
-- sobre la linea que parte la pantalla, y con division horizontal en la mitad
-- de arriba pasara lo que pasara. Ademas le robaba el foco del mando al
-- jugador 1 aunque el aviso no fuera para el.
--
-- ISModalDialog ya sabe de mandos (deriva de ISPanelJoypad): lo unico que le
-- faltaba era recibir el numero de jugador correcto.
require "LXHC_Core"

LXHC.LoadPatched("media/lua/client/HydeCoUnderGround_Notice.lua", {
    {  -- se mide contra la mitad del jugador al que va dirigido
        id = "medir_contra_su_mitad", count = 1,
        find = [=[    local sw, sh = core:getScreenWidth(), core:getScreenHeight()]=],
        repl = [=[    local lxWho = opts.player or LXHC.anyLocal()
    local lxNum = LXHC.numOf(lxWho) or 0
    local lxLeft, lxTop, sw, sh = LXHC.viewport(lxWho)]=],
    },

    {  -- y se dibuja dentro de esa mitad, como dialogo de ESE jugador
        id = "centrar_en_su_mitad", count = 1,
        find = [=[    local L = NT.layout(text, remindLabel ~= nil, sw, sh, okLabel, remindLabel)
    local modal = MD:new(L.x, L.y, L.w, L.h, L.body, remindLabel ~= nil, nil, NT.onClick, 0, key)]=],
        repl = [=[    local L = NT.layout(text, remindLabel ~= nil, sw, sh, okLabel, remindLabel)
    L.x, L.y = L.x + lxLeft, L.y + lxTop
    local modal = MD:new(L.x, L.y, L.w, L.h, L.body, remindLabel ~= nil, nil, NT.onClick, lxNum, key)]=],
    },

    {  -- el foco del mando va al jugador del aviso, no siempre al 1
        id = "mirar_el_mando_correcto", count = 1,
        find = [=[JoypadState.players[1] and setJoypadFocus then]=],
        repl = [=[JoypadState.players[lxNum + 1] and setJoypadFocus then]=],
    },

    {  id = "foco_al_jugador_correcto", count = 1,
        find = [=[pcall(setJoypadFocus, 0, modal)]=],
        repl = [=[pcall(setJoypadFocus, lxNum, modal)]=],
    },
})
