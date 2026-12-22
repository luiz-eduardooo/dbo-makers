local dest
local maxDist
local params

TargetBot.walkTo = function(_dest, _maxDist, _params)
  dest = _dest
  maxDist = _maxDist
  params = _params
end

-- called every 100ms if targeting or looting is active
TargetBot.walk = function()
  if not dest then return end
  if player:isWalking() then return end
  local pos = player:getPosition()
  if pos.z ~= dest.z then return end
  local dist = math.max(math.abs(pos.x-dest.x), math.abs(pos.y-dest.y))
  if params.precision and params.precision >= dist then return end
  if params.marginMin and params.marginMax then
    if dist >= params.marginMin and dist <= params.marginMax then 
      return
    end
  end
  -- perseguir o alvo: varredura leve da tela ate um sqm do lado dele
  local path
  if params.precision == 1 and not params.marginMin then
    if dist > 8 then return end
    local nos, melhor = CaveBot.verTela(pos), nil
    for ax = -1, 1 do
      for ay = -1, 1 do
        local dx, dy = dest.x + ax - pos.x, dest.y + ay - pos.y
        local no = nos[dx .. "," .. dy]
        if no and no.custo < 1e9 and (not melhor or no.custo < melhor.custo) then melhor = {custo = no.custo, x = dx, y = dy} end
      end
    end
    if melhor then path = CaveBot.caminhoNaTela(nos, melhor.x, melhor.y) end
    if not path or not path[1] then return end
  else
    path = getPath(pos, dest, maxDist, params)
  end
  if path then
    walk(path[1])
  end
end
