local ELECTRIC_TILE_NAME = "piezoelectric-floor"
local GENERATOR_ENTITY_NAME = "piezoelectric-generator"
local GENERATOR_LIFETIME_TICKS = 45

local function get_tile_key(position)
  return math.floor(position.x), math.floor(position.y)
end

local function trigger_footstep(surface, force, position)
  local generator = surface.create_entity({
    name = GENERATOR_ENTITY_NAME,
    force = force,
    position = position
  })

  if generator then
    table.insert(storage.active_generators, {
      entity = generator,
      expire_tick = game.tick + GENERATOR_LIFETIME_TICKS
    })
  end
end

local function ensure_storage()
  storage.player_last_tile = storage.player_last_tile or {}
  storage.active_generators = storage.active_generators or {}
end

script.on_init(function()
  ensure_storage()
end)

script.on_configuration_changed(function()
  ensure_storage()
end)

script.on_event(defines.events.on_player_changed_position, function(event)
  local player = game.get_player(event.player_index)
  if not player or not player.valid or not player.character then
    return
  end

  local x, y = get_tile_key(player.position)
  local last = storage.player_last_tile[event.player_index]
  if last and last.x == x and last.y == y then
    return
  end

  storage.player_last_tile[event.player_index] = {x = x, y = y}

  local tile = player.surface.get_tile(x, y)
  if tile and tile.valid and tile.name == ELECTRIC_TILE_NAME then
    trigger_footstep(player.surface, player.force, player.position)
  end
end)

script.on_nth_tick(10, function()
  for i = #storage.active_generators, 1, -1 do
    local entry = storage.active_generators[i]
    if not entry.entity.valid or game.tick >= entry.expire_tick then
      if entry.entity.valid then
        entry.entity.destroy()
      end
      table.remove(storage.active_generators, i)
    end
  end
end)
