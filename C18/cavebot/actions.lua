CaveBot.Actions = {}

-- busca leve: olha so os sqm da tela (no maximo 165), considera monstro como parede.
-- A findPath do cliente, quando o caminho esta tampado, varre 40 sqm em volta e travava o jogo por segundos.
local PASSOS = {{0,-1,0,1},{1,0,1,1},{0,1,2,1},{-1,0,3,1},{1,-1,4,3},{1,1,5,3},{-1,1,6,3},{-1,-1,7,3}}
CaveBot.verTela = function(eu, destino)
  local nos, filas, maior = {}, {[0] = {{0, 0}}}, 0
  nos["0,0"] = {custo = 0, n = 0}
  local custo = 0
  while custo <= maior do
    local fila = filas[custo]
    if fila then
      for i = 1, #fila do
        local x, y = fila[i][1], fila[i][2]
        local no = nos[x .. "," .. y]
        if no.custo == custo and not no.feito then
          no.feito = true
          for _, d in ipairs(PASSOS) do
            local nx, ny = x + d[1], y + d[2]
            if nx >= -7 and nx <= 7 and ny >= -5 and ny <= 5 then
              local k = nx .. "," .. ny
              local v, c = nos[k], custo + d[4]
              if v == nil then
                local q = {x = eu.x + nx, y = eu.y + ny, z = eu.z}
                local tile = g_map.getTile(q)
                local livre = tile and tile:isWalkable(false)
                if livre and not (destino and destino.x == q.x and destino.y == q.y) then
                  local cor = g_map.getMinimapColor(q)
                  if cor >= 210 and cor <= 213 then livre = false end
                end
                v = livre and {custo = 1e9} or false
                nos[k] = v
              end
              if v and c < v.custo then
                v.custo, v.dir, v.px, v.py, v.n = c, d[3], x, y, no.n + 1
                filas[c] = filas[c] or {}
                table.insert(filas[c], {nx, ny})
                if c > maior then maior = c end
              end
            end
          end
        end
      end
    end
    custo = custo + 1
  end
  return nos
end

-- direcoes ate o sqm (dx, dy) em relacao ao char; nil se nao chega
CaveBot.caminhoNaTela = function(nos, dx, dy)
  local no = nos[dx .. "," .. dy]
  if not no or no.custo >= 1e9 then return nil end
  local r = {}
  while no.dir do table.insert(r, 1, no.dir) no = nos[no.px .. "," .. no.py] end
  return r
end

local blockMonster = nil
local clearing = false

-- it adds an action widget to list
CaveBot.addAction = function(action, value, focus)
  action = action:lower()
  local raction = CaveBot.Actions[action]
  if not raction then
    return warn("Invalid cavebot action: " .. action)
  end
  if type(value) == 'number' then
    value = tostring(value)
  end
  local widget = UI.createWidget("CaveBotAction", CaveBot.actionList)
  widget:setText(action .. ":" .. value:split("\n")[1])
  widget.action = action
  widget.value = value
  if raction.color then
    widget:setColor(raction.color)
  end
  widget.onDoubleClick = function(cwidget) -- edit on double click
    if CaveBot.Editor then
      schedule(20, function() -- schedule to have correct focus
        CaveBot.Editor.edit(cwidget.action, cwidget.value, function(action, value)
          CaveBot.editAction(cwidget, action, value)
          CaveBot.save()
        end)
      end)
    end
  end
  if focus then
    widget:focus()
    CaveBot.actionList:ensureChildVisible(widget)
  end
  return widget
end

-- it updates existing widget, you should call CaveBot.save() later
CaveBot.editAction = function(widget, action, value)
  action = action:lower()
  local raction = CaveBot.Actions[action]
  if not raction then
    return warn("Invalid cavebot action: " .. action)
  end
  
  if not widget.action or not widget.value then
    return warn("Invalid cavebot action widget, has missing action or value")  
  end
  
  widget:setText(action .. ":" .. value:split("\n")[1])
  widget.action = action
  widget.value = value
  if raction.color then
    widget:setColor(raction.color)
  end
  return widget
end

--[[
registerAction:
action - string, color - string, callback = function(value, retries, prev)
value is a string value of action, retries is number which will grow by 1 if return is "retry"
prev is a true when previuos action was executed succesfully, false otherwise
it must return true if executed correctly, false otherwise
it can also return string "retry", then the function will be called again in 20 ms
]]--
CaveBot.registerAction = function(action, color, callback) 
  action = action:lower()
  if CaveBot.Actions[action] then
    return warn("Duplicated acction: " .. action)
  end
  CaveBot.Actions[action] = {
    color=color,
    callback=callback
  }
end

CaveBot.registerAction("label", "yellow", function(value, retries, prev)
  return true
end)

CaveBot.registerAction("gotolabel", "#FFFF55", function(value, retries, prev)
  return CaveBot.gotoLabel(value) 
end)

CaveBot.registerAction("delay", "#AAAAAA", function(value, retries, prev)
  if retries == 0 then
    CaveBot.delay(tonumber(value)) 
    return "retry"
  end
  return true
end)

CaveBot.registerAction("follow", "#FF8400", function(value, retries, prev)
  local c = getCreatureByName(value)
  if not c then
    print("CaveBot[follow]: can't find creature to follow")
    return false
  end
  local cpos = c:getPosition()
  local pos = pos()
  if getDistanceBetween(cpos, pos) < 2 then
    g_game.cancelFollow()
    return true
  else
    follow(c)
    delay(200)
    return "retry"
  end
end)

CaveBot.registerAction("function", "red", function(value, retries, prev)
  local prefix = "local retries = " .. retries .. "\nlocal prev = " .. tostring(prev) .. "\nlocal delay = CaveBot.delay\nlocal gotoLabel = CaveBot.gotoLabel\n"
  prefix = prefix .. "local macro = function() warn('Macros inside cavebot functions are not allowed') end\n"
  for extension, callbacks in pairs(CaveBot.Extensions) do
    prefix = prefix .. "local " .. extension .. " = CaveBot.Extensions." .. extension .. "\n"
  end
  local status, result = pcall(function() 
    return assert(load(prefix .. value, "cavebot_function"))()
  end)
  if not status then
    warn("warn in cavebot function:\n" .. result)
    return false
  end  
  return result
end)

local guiaChave, guiaPath
CaveBot.registerAction("goto", "green", function(value, retries, prev)
  local pos = regexMatch(value, "\\s*([0-9]+)\\s*,\\s*([0-9]+)\\s*,\\s*([0-9]+),?\\s*([0-9]?)")
  if not pos[1] then
    warn("Invalid cavebot goto action value. It should be position (x,y,z), is: " .. value)
    return false
  end
  
  if CaveBot.Config.get("mapClick") then
    if retries >= 5 then
      return false -- tried 5 times, can't get there
    end
  else
    if retries >= 100 then
      return false -- tried 100 times, can't get there
    end  
  end

  local precision = tonumber(pos[1][5])
  pos = {x=tonumber(pos[1][2]), y=tonumber(pos[1][3]), z=tonumber(pos[1][4])}  
  local playerPos = player:getPosition()
  if pos.z ~= playerPos.z then 
    return false -- different floor
  end
  
  if math.abs(pos.x-playerPos.x) + math.abs(pos.y-playerPos.y) > 40 then
    return false -- too far way
  end

  local minimapColor = g_map.getMinimapColor(pos)
  local stairs = (minimapColor >= 210 and minimapColor <= 213)
  
  if stairs then
    if math.abs(pos.x-playerPos.x) == 0 and math.abs(pos.y-playerPos.y) <= 0 then
      return true -- already at position
    end
  elseif math.abs(pos.x-playerPos.x) == 0 and math.abs(pos.y-playerPos.y) <= (precision or 1) then
      return true -- already at position
  end
  -- ponto na tela e alcancavel: vai direto, sem a busca do cliente
  local nos = CaveBot.verTela(playerPos, pos)
  local direto = CaveBot.caminhoNaTela(nos, pos.x - playerPos.x, pos.y - playerPos.y)
  if direto and #direto > 0 and CaveBot.seguir(direto) then
    return "retry"
  end

  -- monstro colado, o mais perto do ponto
  local bloqueio, perto
  for _, spec in ipairs(getSpectators()) do
    if spec:isMonster() and spec:getType() ~= 3 and getDistanceBetween(playerPos, spec:getPosition()) <= 1 then
      local dist = getDistanceBetween(pos, spec:getPosition())
      if not perto or dist < perto then bloqueio, perto = spec, dist end
    end
  end
  -- ponto na tela, sem passagem e com monstro colado: esta tampado, mata em vez de procurar caminho
  if bloqueio and math.abs(pos.x-playerPos.x) <= 7 and math.abs(pos.y-playerPos.y) <= 5 and retries < 40 then
    if not g_game.getAttackingCreature() then g_game.attack(bloqueio) end
    CaveBot.delay(500)
    return "retry"
  end

  -- caminho guia, sem contar monstros: quando existe, a busca para assim que chega no ponto
  local longe = math.max(math.abs(pos.x-playerPos.x), math.abs(pos.y-playerPos.y))
  local chave = playerPos.x .. "," .. playerPos.y .. "," .. playerPos.z .. ">" .. value
  if guiaChave ~= chave then
    guiaChave = chave
    guiaPath = findPath(playerPos, pos, math.min(40, longe + 12), { ignoreNonPathable = true, precision = 1, ignoreCreatures = true })
  end
  local guia = guiaPath
  if not guia then
    CaveBot.delay(200)
    return false -- there's no way
  end

  -- dentro da tela: vai ate o ponto mais adiantado do guia que da pra alcancar desviando dos monstros
  local x, y, melhor = 0, 0, nil
  for i = 1, #guia do
    local d = PASSOS[guia[i] + 1]
    x, y = x + d[1], y + d[2]
    if math.abs(x) > 7 or math.abs(y) > 5 then break end
    local c = CaveBot.caminhoNaTela(nos, x, y)
    if c and #c > 0 then melhor = c end
  end
  if melhor and CaveBot.seguir(melhor) then
    return "retry"
  end

  -- tampado: mata o monstro e espera, sem procurar caminho de novo
  if bloqueio and not g_game.getAttackingCreature() then g_game.attack(bloqueio) end
  CaveBot.delay(500)
  if retries >= 40 then return false end
  return "retry"
end)

onCreatureDisappear(function(creature)
  if creature ~= blockMonster then return end
  if clearing then
    CaveBot.setOn()
    blockMonster = nil
    clearing = false
  end
end)

onCreaturePositionChange(function(creature, newPos, oldPos)
  if creature ~= blockMonster and creature ~= player then return end
  if clearing then
    if creature == blockMonster and not findPath(player:getPosition(), newPos, 20, {ignoreNonPathable = true, precision = 1}) then
      CaveBot.setOn()
      blockMonster = nil
      clearing = false
    end
    if creature == player then
      if oldPos.z ~= newPos.z then
        CaveBot.setOn()
        blockMonster = nil
        clearing = false
      end
    end
  end
end)

CaveBot.registerAction("use", "#FFB272", function(value, retries, prev)
  local pos = regexMatch(value, "\\s*([0-9]+)\\s*,\\s*([0-9]+)\\s*,\\s*([0-9]+)")
  if not pos[1] then
    local itemid = tonumber(value)
    if not itemid then
      warn("Invalid cavebot use action value. It should be (x,y,z) or item id, is: " .. value)
      return false
    end
    use(itemid)
    return true
  end

  pos = {x=tonumber(pos[1][2]), y=tonumber(pos[1][3]), z=tonumber(pos[1][4])}  
  local playerPos = player:getPosition()
  if pos.z ~= playerPos.z then 
    return false -- different floor
  end

  if math.max(math.abs(pos.x-playerPos.x), math.abs(pos.y-playerPos.y)) > 7 then
    return false -- too far way
  end

  local tile = g_map.getTile(pos)
  if not tile then
    return false
  end

  local topThing = tile:getTopUseThing()
  if not topThing then
    return false
  end

  use(topThing)
  CaveBot.delay(CaveBot.Config.get("useDelay") + CaveBot.Config.get("ping"))
  return true
end)

CaveBot.registerAction("usewith", "#EEB292", function(value, retries, prev)
  local pos = regexMatch(value, "\\s*([0-9]+)\\s*,\\s*([0-9]+)\\s*,\\s*([0-9]+)\\s*,\\s*([0-9]+)")
  if not pos[1] then
    if not itemid then
      warn("Invalid cavebot usewith action value. It should be (itemid,x,y,z) or item id, is: " .. value)
      return false
    end
    use(itemid)
    return true
  end

  local itemid = tonumber(pos[1][2])
  pos = {x=tonumber(pos[1][3]), y=tonumber(pos[1][4]), z=tonumber(pos[1][5])}  
  local playerPos = player:getPosition()
  if pos.z ~= playerPos.z then 
    return false -- different floor
  end

  if math.max(math.abs(pos.x-playerPos.x), math.abs(pos.y-playerPos.y)) > 7 then
    return false -- too far way
  end

  local tile = g_map.getTile(pos)
  if not tile then
    return false
  end

  local topThing = tile:getTopUseThing()
  if not topThing then
    return false
  end

  usewith(itemid, topThing)
  CaveBot.delay(CaveBot.Config.get("useDelay") + CaveBot.Config.get("ping"))
  return true
end)

CaveBot.registerAction("say", "#FF55FF", function(value, retries, prev)
  say(value)
  return true
end)
CaveBot.registerAction("npcsay", "#FF55FF", function(value, retries, prev)
  NPC.say(value)
  return true
end)
