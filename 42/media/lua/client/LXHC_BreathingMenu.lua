--[[
    LX_HydeCoSplit - cada jugador abre SU panel de respiracion.

    El panel original se abre unicamente con una tecla (Events.OnKeyPressed).
    En pantalla dividida el teclado es del jugador 1, asi que el jugador 2 no
    tenia forma de abrirlo: ni la tecla, ni el mouse, ni el mando. En un mod
    que trata del aire bajo tierra, eso es quedarse sin el tablero.

    El menu contextual del mundo si pertenece a cada jugador: llega con su
    playerNum, y con mando se abre con el boton de contexto de ESE jugador y
    toma el foco de SU mando. Por eso la entrada va aca y no en otro lado.

    Esto AGREGA una entrada; no pisa ni reemplaza nada de HydeCo. La tecla
    sigue funcionando igual para quien juega con teclado.
]]

require "LXHC_Core"

local function panelModule()
    local HU = rawget(_G, "HydeCoUnderGround")
    if type(HU) ~= "table" then return nil end
    local BP = HU.BreathingPanel
    if type(BP) ~= "table" or type(BP.toggle) ~= "function" then return nil end
    return BP
end

-- El mod ya trae su propio traductor con texto por defecto; si no esta, se usa
-- el texto en ingles tal cual, que es lo que hace HydeCo en todos sus menus.
local function T(key, fallback)
    local HU = rawget(_G, "HydeCoUnderGround")
    if type(HU) == "table" and type(HU.T) == "function" then
        local ok, s = pcall(HU.T, key, fallback)
        if ok and type(s) == "string" and s ~= "" then return s end
    end
    if type(getText) == "function" then
        local ok, s = pcall(getText, key)
        if ok and type(s) == "string" and s ~= "" and s ~= key then return s end
    end
    return fallback
end

-- Solo tiene sentido ofrecerlo a quien lleva algo en la cara o en la espalda:
-- es la misma pregunta que responde el panel.
local function hasGear(player)
    local HU = rawget(_G, "HydeCoUnderGround")
    local BR = type(HU) == "table" and HU.Breathing or nil
    if type(BR) ~= "table" or type(BR.worn) ~= "function" then
        return true   -- sin poder preguntar, se ofrece igual
    end
    local ok, rows = pcall(BR.worn, player)
    return ok and type(rows) == "table" and #rows > 0
end

local function onFill(playerNum, context, _objects, test)
    if test then return end
    local BP = panelModule()
    if BP == nil or context == nil then return end

    local num = tonumber(playerNum) or 0
    local ok, player = pcall(getSpecificPlayer, num)
    if not ok or player == nil then return end
    local dead = false
    pcall(function() dead = player:isDead() end)
    if dead then return end
    if not hasGear(player) then return end

    context:addOption(
        T("UI_LXHC_breathing", "Breathing gear"),
        player,
        function(p) pcall(BP.toggle, p) end)
end

if Events ~= nil and Events.OnFillWorldObjectContextMenu ~= nil then
    Events.OnFillWorldObjectContextMenu.Add(onFill)
end
