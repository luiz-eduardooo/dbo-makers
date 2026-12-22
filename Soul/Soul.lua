-- Soul: fica na sala de treino juntando soul e troca 125 por Stamina Potion (guarda, nao usa).
-- Liga o botao "Soul AFK". Se sair da sala (reinicio, queda, morte), volta sozinho e paga outro ticket.
setDefaultTab("Main")
Soul = {}

local TRADER = {x = 519, y = 238, z = 7}
local CHEGADA = {x = 524, y = 240, z = 7}
local PRECO = 125
-- piso de treino do lado do Purching Bag (504,236, mostrado pelo usuario); se estiver ocupado, os de volta
local PISO = {x = 504, y = 236, z = 7}
local CANDIDATOS = {PISO}
for r = 1, 2 do
  for dx = -r, r do
    for dy = -r, r do
      if math.max(math.abs(dx), math.abs(dy)) == r then table.insert(CANDIDATOS, {x = PISO.x + dx, y = PISO.y + dy, z = 7}) end
    end
  end
end
-- caminho dentro da sala, como o usuario andou
local CAMINHO = {{x = 517, y = 237, z = 7}, {x = 511, y = 236, z = 7}, {x = 504, y = 236, z = 7}}
-- de onde fala com o Trader sem sair da area (sair gasta o ticket)
local BALCAO = {x = 517, y = 240, z = 7}

local nome = g_game.getCharacterName()
if type(storage.soul) ~= "table" then storage.soul = {} end
if type(storage.soul[nome]) ~= "table" then storage.soul[nome] = {} end
local S = storage.soul[nome]
S.potions = S.potions or 0

-- registro --------------------------------------------------------------------
local ARQ = configDir .. "/soul_log_" .. nome:gsub("[^%w]", "_") .. ".txt"
local registro = {}
pcall(function() for l in g_resources.readFileContents(ARQ):gmatch("[^\n]+") do table.insert(registro, l) end end)
local function anotar(t)
  table.insert(registro, os.date("%d/%m %H:%M:%S") .. " " .. nome .. " " .. t)
  while #registro > 300 do table.remove(registro, 1) end
  pcall(function() g_resources.writeFileContents(ARQ, table.concat(registro, "\n")) end)
end
local botao
local texto
local function mostrar(t)
  if t ~= texto then texto = t if botao then botao:setText(t) end end
end

-- o que o Trader responde
local fala = nil
onTalk(function(quem, level, mode, text)
  if type(quem) ~= "string" or quem:lower() ~= "soul trader" or type(text) ~= "string" then return end
  fala = (fala and fala .. " | " or "") .. text
  anotar("[Soul Trader] " .. text)
end)
local function limpo(t) return (t or ""):lower():gsub("[\128-\255]+", "") end

local function soul() return player:getSoul() or 0 end
local function naSala()
  local p = pos()
  return p.z == 7 and p.x >= 498 and p.x <= 533 and math.abs(p.y - TRADER.y) <= 12
end
local function noTemplo()
  local p = pos()
  return p.z == 7 and p.x >= 635 and p.x <= 680 and p.y >= 365 and p.y <= 400
end
local function igual(a, b) return a.x == b.x and a.y == b.y and a.z == b.z end
local function livre(p)
  local t = g_map.getTile(p)
  if not t or not t:isWalkable() then return false end
  for _, c in ipairs(t:getCreatures() or {}) do
    if not c:isLocalPlayer() then return false end
  end
  return true
end

-- comeco: de onde estiver, vai pro caminho certo -------------------------------
Soul.inicio = function()
  if naSala() then CaveBot.gotoLabel("Sala") return true end
  if noTemplo() then
    mostrar("Soul: saindo do templo")
    if getDistanceBetween(pos(), {x = 656, y = 382, z = 7}) > 1 then
      autoWalk({x = 656, y = 382, z = 7}, 40, {ignoreNonPathable = true, precision = 0})
    else
      NPC.say("hi")
    end
    CaveBot.delay(2000)
    return "retry"
  end
  -- ponto do caminho mais perto no mesmo andar
  local lista, eu, melhor, dist = CaveBot.actionList, pos(), nil, 40
  local secao = ""
  for i, c in ipairs(lista:getChildren()) do
    if c.action == "label" then secao = c.value
    elseif c.action == "goto" and secao == "Ida" then
      local x, y, z = c.value:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
      x, y, z = tonumber(x), tonumber(y), tonumber(z)
      local d = math.abs(x - eu.x) + math.abs(y - eu.y)
      if z == eu.z and d < dist then melhor, dist = i, d end
    end
  end
  if melhor then
    mostrar("Soul: indo pra sala")
    lista:focusChild(lista:getChildByIndex(melhor - 1))
    return true
  end
  mostrar("Soul: longe do caminho, leve o char ate Earth")
  CaveBot.delay(5000)
  return "retry"
end

-- dentro da sala ----------------------------------------------------------------
local conversa = {}
local piso, pisoDesde, soulAntes, ultimaSubida = nil, 0, nil, 0
local testados = 0
local esperaAte = 0

local function irPara(p, prec)
  -- longe: vai pelos pontos do caminho da sala
  if getDistanceBetween(pos(), p) > 7 then
    local eu, prox = pos(), nil
    for _, c in ipairs(CAMINHO) do
      if math.abs(c.x - p.x) < math.abs(eu.x - p.x) then prox = c break end
    end
    if prox and getDistanceBetween(eu, prox) > 0 then p, prec = prox, 0 end
  end
  autoWalk(p, 30, {ignoreNonPathable = true, precision = prec or 0})
end

-- uma conversa por vez: hi, depois as falas da lista, com 1,5s entre elas
local function conversar(falas, fim)
  if not conversa.falas then conversa = {falas = falas, i = 0, fim = fim} fala = nil end
  local eu = pos()
  if not igual(eu, BALCAO) then irPara(BALCAO, 0) CaveBot.delay(800) return end
  conversa.i = conversa.i + 1
  local f = conversa.falas[conversa.i]
  if f then
    if f == "?" then
      -- "Quantos stamina potion voce quer comprar?": responde quantas a soul paga
      local t = limpo(fala)
      if t:find("quantos") or t:find("quantas") then
        NPC.say(tostring(math.max(1, math.floor(soul() / PRECO))))
      elseif fala and fala:find("%?") then
        NPC.say(t:find("{yes}") and "yes" or "sim")
      end
    else
      NPC.say(f)
    end
    CaveBot.delay(1600)
    return
  end
  local resposta, cb = fala, conversa.fim
  conversa = {}
  cb(resposta)
end

local function comprarTicket()
  mostrar("Soul: comprando ticket")
  conversar({"hi", "ticket"}, function(r)
    local t = limpo(r)
    if t:find("parab") or t:find("adquiriu") or t:find("ja tem") or t:find("j tem") or t:find("possui o ticket") then
      S.ticket = true
      anotar("ticket comprado")
      testados = 0
      piso = nil
    elseif t:find("money") or t:find("dinheiro") or t:find("gold") then
      anotar("SEM GOLD pro ticket (500k), parado")
      mostrar("Soul: SEM GOLD pro ticket")
      esperaAte = now + 300000
    else
      esperaAte = now + 20000
    end
  end)
end

local tentativasCompra = 0
local function comprarPotion()
  mostrar("Soul: trocando por stamina potion")
  local antes = soul()
  conversar({"hi", "stamina potion", "?"}, function(r)
    esperaAte = now + 3000
    schedule(1500, function()
      if soul() <= antes - PRECO + 5 then
        local n = math.max(1, math.floor((antes - soul() + 5) / PRECO))
        S.potions = S.potions + n
        tentativasCompra = 0
        anotar("comprou " .. n .. " stamina potion (" .. S.potions .. " no total), soul " .. soul())
      else
        tentativasCompra = tentativasCompra + 1
        anotar("troca nao saiu (" .. tentativasCompra .. "), resposta: " .. tostring(r))
        if tentativasCompra >= 3 then
          tentativasCompra = 0
          anotar("3 trocas sem sair: espero 10 min (veja as falas no registro)")
          esperaAte = now + 600000
        end
      end
    end)
  end)
end

Soul.sala = function()
  if not naSala() then CaveBot.gotoLabel("Inicio") return true end
  if conversa.falas then
    if conversa.fim == nil then conversa = {} end
    conversar(conversa.falas, conversa.fim)
    return "retry"
  end
  if now < esperaAte then CaveBot.delay(math.min(5000, esperaAte - now)) return "retry" end

  local s = soul()
  if s >= PRECO then comprarPotion() return "retry" end
  if not S.ticket then comprarTicket() return "retry" end

  -- escolhe o piso: o que ja deu soul antes, senao vai testando a coluna
  if not piso then
    if S.piso and livre(S.piso) then piso = S.piso
    else
      -- proximo da coluna que ainda nao foi testado; ocupado conta como testado nesta rodada
      while testados < #CANDIDATOS and not piso do
        testados = testados + 1
        local c = CANDIDATOS[testados]
        if livre(c) or igual(c, pos()) then piso = c end
      end
    end
    pisoDesde, soulAntes, ultimaSubida = now, s, now
    if not piso then
      -- testou a coluna toda sem soul: o ticket deve ter acabado
      testados = 0
      S.ticket = false
      anotar("nenhum piso deu soul: comprando ticket de novo")
      return "retry"
    end
  end
  if not igual(pos(), piso) then
    mostrar("Soul: indo pro piso")
    if now - pisoDesde > 30000 then piso = nil return "retry" end
    irPara(piso, 0)
    CaveBot.delay(800)
    return "retry"
  end

  -- trocou: a soul caiu, recomeca a conta do piso
  if s < soulAntes then soulAntes, ultimaSubida = s, now end
  if s > soulAntes then
    soulAntes, ultimaSubida = s, now
    if not S.piso or not igual(S.piso, piso) then S.piso = {x = piso.x, y = piso.y, z = piso.z} anotar("piso que da soul: " .. piso.x .. "," .. piso.y) end
  end
  mostrar("Soul " .. s .. "/" .. PRECO .. " | potions " .. S.potions)
  -- 2,5 min sem subir: esse piso nao da, ou o ticket acabou
  if now - ultimaSubida > 150000 then
    if S.piso and igual(S.piso, piso) then
      anotar("o piso parou de dar soul: comprando ticket de novo")
      S.ticket = false
      S.piso = nil
    end
    piso = nil
  end
  CaveBot.delay(2000)
  return "retry"
end

-- vigia: religa a cavebot, saiu da sala = perdeu o ticket ----------------------
local estavaNaSala = naSala()
local parado, ultima = now, ""
local liga = macro(1000, "Soul AFK", function()
  if TargetBot and TargetBot.isOn() then TargetBot.setOff() end
  if CaveBot.isOff() then CaveBot.setOn() end
  local agora = naSala()
  if estavaNaSala and not agora then
    S.ticket = false
    piso = nil
    anotar("saiu da sala: o ticket acabou")
  end
  estavaNaSala = agora
  local p = pos()
  local aqui = p.x .. "," .. p.y .. "," .. p.z
  if aqui ~= ultima or agora then ultima, parado = aqui, now
  elseif now - parado > 90000 then
    parado = now
    anotar("travado em " .. aqui .. ", recomecando")
    CaveBot.gotoLabel("Inicio")
  end
end)

-- treino: no piso, bate no punching bag do lado (so nele)
local function saco()
  for _, c in ipairs(getSpectators()) do
    local n = c:getName():lower()
    if not c:isPlayer() and (n:find("punching") or n:find("purching") or n:find(" bag")) and getDistanceBetween(pos(), c:getPosition()) <= 5 then return c end
  end
end
macro(1000, "Treino", function()
  if not naSala() or conversa.falas then return end
  local alvo = g_game.getAttackingCreature()
  local b = saco()
  if b and alvo ~= b then g_game.attack(b) end
end)

botao = UI.Button("Soul", function() anotar("potions juntadas: " .. S.potions) end)
mostrar("Soul: potions " .. S.potions)

-- modo leve: FPS 10 (volta ao desligar)
local leveAntes
macro(5000, "Modo leve", function()
  if leveAntes then return end
  leveAntes = 57
  pcall(function() leveAntes = modules.client_options.getOption("backgroundFrameRate") or 57 end)
  if leveAntes <= 10 then leveAntes = 57 end
  pcall(function() modules.client_options.setOption("backgroundFrameRate", 10) end)
  pcall(function() g_app.setMaxFps(10) end)
end)
macro(5000, function()
  if leveAntes and storage._macros["Modo leve"] == false then
    pcall(function() modules.client_options.setOption("backgroundFrameRate", leveAntes) end)
    pcall(function() g_app.setMaxFps(leveAntes) end)
    leveAntes = nil
  end
end)
for _, m in ipairs({"Soul AFK", "Modo leve", "Treino"}) do
  if storage._macros[m] == nil then storage._macros[m] = true end
end
