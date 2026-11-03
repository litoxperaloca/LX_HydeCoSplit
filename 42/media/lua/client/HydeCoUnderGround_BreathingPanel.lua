-- LX_HydeCoSplit: reemplaza este archivo de HydeCo Knox Underground por un
-- cargador que lee el ORIGINAL instalado, le aplica los cambios de pantalla
-- dividida y mando en memoria, y lo ejecuta. Si HydeCo cambia y un fragmento
-- deja de coincidir, ese parche se omite con aviso en console.txt y el panel
-- sigue funcionando como el original.
--
-- El panel de respiracion era UNO SOLO para toda la partida, guardado en
-- HydeCoUnderGround.__breathingPanel, centrado contra la ventana entera, con
-- los datos del jugador 0 fijos, y se abria unicamente con una tecla. En
-- pantalla dividida el teclado y el mouse son del jugador 1, asi que el
-- jugador 2 no tenia NINGUNA forma de abrirlo ni de usarlo.
--
-- Ahora hay un panel por jugador, cada uno en su mitad de pantalla, con los
-- datos de SU personaje, y navegable con su propio mando.
require "LXHC_Core"

LXHC.LoadPatched("media/lua/client/HydeCoUnderGround_BreathingPanel.lua", {
    {  -- abrir y cerrar dejan de hablar del panel unico global
        id = "abrir_cerrar_por_jugador", count = 1,
        find = [=[function BP.isOpen()
    local w = HydeCoUnderGround.__breathingPanel
    return w ~= nil and w:getIsVisible() == true
end

function BP.close()
    local w = HydeCoUnderGround.__breathingPanel
    if w then
        w:setVisible(false)
        w:removeFromUIManager()
    end
end]=],
        repl = [=[function BP.isOpen(lxPlayer)
    local w = LXHC.panelFor(lxPlayer)
    return w ~= nil and w:getIsVisible() == true
end

function BP.close(lxPlayer)
    local w = LXHC.panelFor(lxPlayer)
    if w then
        LXHC.releaseJoypad(w)
        w:setVisible(false)
        w:removeFromUIManager()
    end
end]=],
    },

    {  -- un panel por jugador, en SU mitad de pantalla y con su mando
        id = "panel_propio_en_su_mitad", count = 1,
        find = [=[function BP.open()
    if not getmetatable(PANEL) then return end
    local w = HydeCoUnderGround.__breathingPanel
    if not w then
        local sw, sh = 1280, 720
        pcall(function() sw = getCore():getScreenWidth(); sh = getCore():getScreenHeight() end)
        w = PANEL:new((sw - BP.W) / 2, sh / 2 - 120)
        if not w then return end
        w:initialise()
        w:addToUIManager()
        HydeCoUnderGround.__breathingPanel = w
    end]=],
        repl = [=[function BP.open(lxPlayer)
    if not getmetatable(PANEL) then return end
    local w = LXHC.panelFor(lxPlayer)
    if not w then
        local wx, wy = LXHC.centre(lxPlayer, BP.W, 240)
        w = PANEL:new(wx, wy)
        if not w then return end
        w:initialise()
        LXHC.hitNav(w, lxPlayer)
        w:addToUIManager()
        LXHC.setPanel(lxPlayer, w)
    end]=],
    },

    {  -- la tecla sigue abriendo el del jugador 1; el menu contextual que agrega
       -- este mod abre el de quien lo pidio
        id = "alternar_para_un_jugador", count = 1,
        find = [=[function BP.toggle()
    -- close() only hides, so an open check asks whether it is VISIBLE
    if BP.isOpen() then BP.close() else BP.open() end
end]=],
        repl = [=[function BP.toggle(lxPlayer)
    -- close() only hides, so an open check asks whether it is VISIBLE
    if BP.isOpen(lxPlayer) then BP.close(lxPlayer) else BP.open(lxPlayer) end
end]=],
    },

    {  -- la lista muestra lo que lleva puesto el dueño del panel, no el jugador 1
        id = "equipo_del_dueño_del_panel", count = 1,
        find = [=[function PANEL:refresh()
    local br = BR()
    local player = getSpecificPlayer and getSpecificPlayer(0) or nil]=],
        repl = [=[function PANEL:refresh()
    local br = BR()
    local player = LXHC.owner(self)]=],
    },

    {  -- y al apretar un boton se acciona el equipo del dueño del panel
        id = "accionar_el_equipo_del_dueño", count = 1,
        find = [=[        local br = BR()
        local player = getSpecificPlayer and getSpecificPlayer(0) or nil
        for _, row in ipairs(self.rows) do]=],
        repl = [=[        local br = BR()
        local player = LXHC.owner(self)
        for _, row in ipairs(self.rows) do]=],
    },

    {  -- el atajo del SCBA acepta de quien es; sin indicar nadie, el de siempre
        id = "scba_del_jugador_indicado", count = 1,
        find = [=[function BP.toggleScba()
    local br = BR()
    local player = getSpecificPlayer and getSpecificPlayer(0) or nil]=],
        repl = [=[function BP.toggleScba(lxPlayer)
    local br = BR()
    local player = LXHC.resolve(lxPlayer)]=],
    },
})
