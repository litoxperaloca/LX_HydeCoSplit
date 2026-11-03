--[[
    LX_HydeCoSplit - nucleo.

    HydeCo Knox Underground esta MEJOR preparado para pantalla dividida que la
    mayoria: usa getPlayerNum en 23 lugares, su halo de esporas se ubica contra
    el viewport correctamente, y donde comparte una lectura entre jugadores lo
    dice en un comentario, como decision tomada. Casi nada de lo que parece un
    "jugador clavado" lo es: el tooltip sigue al MOUSE, y en pantalla dividida
    el mouse es del jugador 1; el medidor de profundidad y el modo mineria se
    cuelgan del reloj de vanilla, que es global; y la temperatura del mundo no
    puede tener dos valores. Nada de eso se toca.

    Lo que si queda roto son dos cosas, y la segunda importa de verdad:

      1. El aviso modal se centra contra la ventana ENTERA y se crea siempre
         como ISModalDialog del jugador 0. Con division vertical cae justo
         sobre la linea que parte la pantalla.
      2. El panel de respiracion se abre SOLO con una tecla (OnKeyPressed) y
         se maneja SOLO con mouse. En pantalla dividida el teclado y el mouse
         son del jugador 1, asi que el jugador 2 no tiene NINGUNA forma de
         abrirlo ni de usarlo - en un mod que trata del aire bajo tierra.

    Nada de HydeCo se distribuye ni se pisa: sus archivos se leen de tu copia
    instalada, se parchean en memoria y se ejecutan desde ahi. Si el mod se
    actualiza y un fragmento deja de coincidir, ese parche se omite, se avisa
    en console.txt y el archivo original sigue funcionando igual.
]]

LXHC = LXHC or {}
LXHC.TARGET_MOD = "HydeCoUnderGround"
LXHC.report = LXHC.report or {}

local function log(msg) print("[LX_HydeCoSplit] " .. tostring(msg)) end
LXHC.log = log

-- =====================================================================
-- Jugadores y mitad de pantalla
-- =====================================================================

function LXHC.localPlayers()
    local list = {}
    if type(getSpecificPlayer) ~= "function" then return list end
    for i = 0, 3 do
        local ok, p = pcall(getSpecificPlayer, i)
        if ok and p ~= nil then list[#list + 1] = p end
    end
    return list
end

-- Indice 0..3 de un jugador. nil si no se puede determinar.
function LXHC.numOf(player)
    if player == nil then return nil end
    local ok, n = pcall(function() return player:getPlayerNum() end)
    if ok and type(n) == "number" and n >= 0 and n <= 3 then return n end
    return nil
end

-- El jugador que corresponde cuando no nos pasaron ninguno: el primero local vivo.
function LXHC.anyLocal()
    for _, p in ipairs(LXHC.localPlayers()) do
        local ok, dead = pcall(function() return p:isDead() end)
        if ok and dead ~= true then return p end
    end
    local ok, p = pcall(getSpecificPlayer, 0)
    return ok and p or nil
end

--[[
    Mitad de pantalla de un jugador: left, top, width, height.

    Fuera de pantalla dividida el viewport ES la ventana entera, asi que todo lo
    que use esto se comporta exactamente como el original para quien juega solo.
]]
function LXHC.viewport(player)
    local core = getCore()
    local sw, sh = core:getScreenWidth(), core:getScreenHeight()
    if type(getPlayerScreenWidth) ~= "function" then return 0, 0, sw, sh end

    local n = LXHC.numOf(player) or LXHC.numOf(LXHC.anyLocal()) or 0
    local okW, w = pcall(getPlayerScreenWidth, n)
    local okH, h = pcall(getPlayerScreenHeight, n)
    local okL, l = pcall(getPlayerScreenLeft, n)
    local okT, t = pcall(getPlayerScreenTop, n)
    if not (okW and okH and okL and okT) then return 0, 0, sw, sh end
    if type(w) ~= "number" or type(h) ~= "number" or w <= 0 or h <= 0 then
        return 0, 0, sw, sh
    end
    return l or 0, t or 0, w, h
end

local function clamp(v, lo, hi)
    if hi < lo then return lo end
    if v < lo then return lo end
    if v > hi then return hi end
    return v
end

-- Centra una ventana de w x h dentro de la mitad del jugador. Devuelve x, y.
function LXHC.centre(player, w, h)
    local l, t, vw, vh = LXHC.viewport(player)
    local x = l + (vw - (tonumber(w) or 0)) / 2
    local y = t + (vh - (tonumber(h) or 0)) / 2
    return math.floor(clamp(x, l, l + vw - (tonumber(w) or 0))),
           math.floor(clamp(y, t, t + vh - (tonumber(h) or 0)))
end

-- =====================================================================
-- Ventanas con mando
-- =====================================================================
-- Las ventanas de HydeCo Knox Underground son ISCollapsableWindow llenas de botones y listas.
-- Con mando no se puede entrar. Aca se les agrega, en caliente, navegacion por
-- joypad: cruceta recorre, A activa, B cierra.
--
-- Solo se toma el foco si ESE jugador tiene un mando asignado. Si juega con
-- teclado y mouse, la ventana queda exactamente como estaba.

local function focusables(win)
    local list = {}
    local ok, kids = pcall(function() return win:getChildren() end)
    if not ok or type(kids) ~= "table" then return list end
    for _, c in pairs(kids) do
        if type(c) == "table" and type(c.getY) == "function"
                and (type(c.onclick) == "function" or type(c.onMouseDown) == "function") then
            local on = true
            if c.enable ~= nil then on = (c.enable == true) end
            if on then list[#list + 1] = c end
        end
    end
    table.sort(list, function(a, b)
        local ay, by = a:getY(), b:getY()
        if ay == by then return a:getX() < b:getX() end
        return ay < by
    end)
    return list
end

local function highlight(list, i)
    for k, c in ipairs(list) do
        pcall(function()
            if k == i then c:setBorderRGBA(1.0, 0.82, 0.25, 1.0)
            else c:setBorderRGBA(0.4, 0.4, 0.4, 0.5) end
        end)
    end
end

function LXHC.releaseJoypad(win)
    pcall(function()
        if win and win.lxhcJoypad ~= nil and type(setJoypadFocus) == "function" then
            setJoypadFocus(win.lxhcJoypad, nil)
        end
    end)
    if win then win.lxhcJoypad = nil end
end

function LXHC.makeJoypadReady(win, player)
    if win == nil or win.lxhcJoypadReady then return end
    win.lxhcJoypadReady = true

    local n = LXHC.numOf(player) or LXHC.numOf(LXHC.anyLocal())
    if n == nil or type(getJoypadData) ~= "function" then return end
    local okJ, jd = pcall(getJoypadData, n)
    if not okJ or jd == nil then return end  -- ese jugador no usa mando

    win.playerNum = win.playerNum or n
    win.lxhcJoypad = n
    win.lxhcIndex = 1

    function win:onJoypadDown(button, joypadData)
        local ok, err = pcall(function()
            if Joypad == nil then return end
            local list = focusables(self)
            if button == Joypad.BButton then
                LXHC.releaseJoypad(self)
                pcall(function() self:close() end)
                return
            end
            if #list == 0 then return end
            local i = clamp(self.lxhcIndex or 1, 1, #list)
            if button == Joypad.DPadUp then
                self.lxhcIndex = i > 1 and i - 1 or #list
                highlight(list, self.lxhcIndex)
            elseif button == Joypad.DPadDown then
                self.lxhcIndex = i < #list and i + 1 or 1
                highlight(list, self.lxhcIndex)
            elseif button == Joypad.AButton then
                local c = list[i]
                if c and type(c.onclick) == "function" then
                    pcall(function() c.onclick(c.target, c) end)
                end
            end
        end)
        -- ante cualquier problema soltamos el mando: una ventana que se lo queda
        -- deja al jugador sin poder moverse, que es peor que no tener navegacion
        if not ok then
            log("ventana con mando: " .. tostring(err))
            LXHC.releaseJoypad(self)
        end
    end

    pcall(function() highlight(focusables(win), 1) end)
    pcall(function()
        if type(setJoypadFocus) == "function" then setJoypadFocus(n, win) end
    end)
end

-- =====================================================================
-- Un panel por jugador
-- =====================================================================

-- El jugador dueño de un panel (el que lo abrio). Sin dueño, el primero local.
function LXHC.owner(panel)
    if type(panel) == "table" and panel.lxNum ~= nil then
        local ok, p = pcall(getSpecificPlayer, panel.lxNum)
        if ok and p ~= nil then return p end
    end
    return LXHC.anyLocal()
end

-- Acepta un jugador, un numero de jugador, o nada.
function LXHC.resolve(p)
    if type(p) == "number" then
        local ok, obj = pcall(getSpecificPlayer, p)
        if ok and obj ~= nil then return obj end
        return nil
    end
    if p ~= nil then return p end
    return LXHC.anyLocal()
end

-- Registro de paneles: uno por jugador, en vez del unico global del original.
-- Se mantiene ademas __breathingPanel apuntando al ultimo abierto, por si algo
-- mas de HydeCo lo lee.
function LXHC.panelFor(player)
    local reg = HydeCoUnderGround and HydeCoUnderGround.__lxPanels
    if type(reg) ~= "table" then return nil end
    return reg[LXHC.numOf(player) or LXHC.numOf(LXHC.anyLocal()) or 0]
end

function LXHC.setPanel(player, panel)
    if HydeCoUnderGround == nil then return end
    HydeCoUnderGround.__lxPanels = HydeCoUnderGround.__lxPanels or {}
    HydeCoUnderGround.__lxPanels[LXHC.numOf(player) or LXHC.numOf(LXHC.anyLocal()) or 0] = panel
    HydeCoUnderGround.__breathingPanel = panel
end

-- =====================================================================
-- Mando sobre botones DIBUJADOS A MANO
-- =====================================================================
--[[
    El panel de respiracion no esta hecho de ISButton: dibuja rectangulos y
    los prueba contra el mouse. Pero su render() rellena panel.hits con un
    { x, y, w, h, id } por cada boton HABILITADO, en orden, y onMouseDown no
    hace mas que buscar ahi y llamar a act(id).

    Asi que no hace falta tocar su dibujo: alcanza con recorrer esa misma
    lista. El resaltado se pinta DESPUES del render original, que es quien
    acaba de rellenarla, y A llama al mismo act() que llamaria el mouse.
]]

function LXHC.hitNav(panel, player)
    if panel == nil or panel.lxNavReady then return end
    panel.lxNavReady = true
    local n = LXHC.numOf(player) or LXHC.numOf(LXHC.anyLocal()) or 0
    panel.lxNum = n
    panel.lxIndex = 1

    local origRender = panel.render
    panel.render = function(self)
        if origRender then origRender(self) end
        pcall(function()
            if self.lxhcJoypad == nil then return end   -- sin mando no se resalta
            local hits = self.hits
            if type(hits) ~= "table" or #hits == 0 then return end
            local i = tonumber(self.lxIndex) or 1
            if i < 1 then i = 1 elseif i > #hits then i = #hits end
            self.lxIndex = i
            local h = hits[i]
            if h then
                self:drawRectBorder(h.x - 2, h.y - 2, h.w + 4, h.h + 4, 1.0, 1.0, 0.82, 0.25)
            end
        end)
    end

    function panel:onJoypadDown(button, joypadData)
        local ok, err = pcall(function()
            if Joypad == nil then return end
            if button == Joypad.BButton then
                LXHC.releaseJoypad(self)
                pcall(function() self:close() end)
                return
            end
            local hits = self.hits
            if type(hits) ~= "table" or #hits == 0 then return end
            local i = tonumber(self.lxIndex) or 1
            if i < 1 then i = 1 elseif i > #hits then i = #hits end
            if button == Joypad.DPadUp then
                self.lxIndex = (i > 1) and (i - 1) or #hits
            elseif button == Joypad.DPadDown then
                self.lxIndex = (i < #hits) and (i + 1) or 1
            elseif button == Joypad.AButton then
                local h = hits[i]
                if h and h.id and type(self.act) == "function" then self:act(h.id) end
            end
        end)
        -- ante cualquier problema se suelta el mando: un panel que se lo queda
        -- deja al jugador sin poder moverse, que es peor que no tener navegacion
        if not ok then
            log("navegacion con mando: " .. tostring(err))
            LXHC.releaseJoypad(self)
        end
    end

    if type(getJoypadData) ~= "function" then return end
    local okJ, jd = pcall(getJoypadData, n)
    if not okJ or jd == nil then return end   -- ese jugador juega con teclado
    panel.playerNum = panel.playerNum or n
    panel.lxhcJoypad = n
    pcall(function()
        if type(setJoypadFocus) == "function" then setJoypadFocus(n, panel) end
    end)
end

-- =====================================================================
-- Cargador de parches de texto
-- =====================================================================

local function readModFile(modId, rel)
    local ok, reader = pcall(getModFileReader, modId, rel, false)
    if not ok or not reader then return nil end
    local lines = {}
    local line = reader:readLine()
    while line ~= nil do
        lines[#lines + 1] = line
        line = reader:readLine()
    end
    reader:close()
    return table.concat(lines, "\n") .. "\n"
end

local function escapePattern(s)
    return (string.gsub(s, "[%^%$%(%)%%%.%[%]%*%+%-%?]", function(c) return "%" .. c end))
end

local function plainReplace(src, find, repl)
    local pat = escapePattern(find)
    local parts, pos, count = {}, 1, 0
    while true do
        local s, e = string.find(src, pat, pos)
        if not s then break end
        parts[#parts + 1] = string.sub(src, pos, s - 1)
        parts[#parts + 1] = repl
        pos = e + 1
        count = count + 1
    end
    parts[#parts + 1] = string.sub(src, pos)
    return table.concat(parts), count
end

local function countOccurrences(src, find)
    local _, n = plainReplace(src, find, "")
    return n
end

LXHC._plainReplace = plainReplace -- expuesto para las pruebas

-- patches: lista de { id=, find=, repl=, count= }  (count = exacto, o "*" para todas)
function LXHC.LoadPatched(rel, patches)
    local src = readModFile(LXHC.TARGET_MOD, rel)
    if not src then
        log("ERROR: no pude leer " .. rel .. " de " .. LXHC.TARGET_MOD ..
            ". HydeCo Knox Underground activo? (archivo NO cargado)")
        return false
    end

    local applied, skipped, total = {}, {}, 0
    local patched = src
    for _, p in ipairs(patches) do
        local n = countOccurrences(patched, p.find)
        local ok
        if p.count == "*" then ok = n > 0 else ok = (n == (p.count or 1)) end
        if ok then
            patched = plainReplace(patched, p.find, p.repl)
            applied[#applied + 1] = p.id
            total = total + n
        elseif p.count == "*" and n == 0 then
            applied[#applied + 1] = p.id .. "(0)"
        else
            skipped[#skipped + 1] = p.id .. " (encontrado " .. n .. ", esperado " .. tostring(p.count) .. ")"
        end
    end

    local chunk, err = loadstring(patched, "@HydeCoUnderGround/" .. rel)
    if not chunk then
        log("ERROR compilando " .. rel .. " parcheado: " .. tostring(err) ..
            " -> uso el ORIGINAL sin parches")
        chunk, err = loadstring(src, "@HydeCoUnderGround/" .. rel)
        applied, total = {}, 0
        if not chunk then
            log("ERROR compilando original " .. rel .. ": " .. tostring(err))
            return false
        end
    end

    LXHC.report[rel] = { applied = applied, skipped = skipped, changes = total }
    if #skipped > 0 then
        log(rel .. ": " .. total .. " cambios, OMITIDOS: " .. table.concat(skipped, "; "))
    end

    if LXHC.DRY_RUN then return true end
    chunk()
    return true
end

if Events ~= nil and Events.OnGameStart ~= nil then
    Events.OnGameStart.Add(function()
        local files, changes, bad = 0, 0, 0
        for _, r in pairs(LXHC.report or {}) do
            files = files + 1
            changes = changes + (r.changes or 0)
            bad = bad + #r.skipped
        end
        log("pantalla dividida: " .. changes .. " cambios en " .. files .. " archivos" ..
            (bad > 0 and (", " .. bad .. " parches omitidos") or ""))
    end)
end
