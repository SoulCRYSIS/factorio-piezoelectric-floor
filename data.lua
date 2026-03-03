local piezoelectric_tile = table.deepcopy(data.raw.tile["refined-concrete"])
piezoelectric_tile.name = "piezoelectric-floor"
piezoelectric_tile.minable = { mining_time = 0.1, result = "piezoelectric-floor" }

local piezoelectric_icon = {
  {
    icon = "__base__/graphics/icons/refined-concrete.png",
    icon_size = 64,
  },
  {
    icon = "__piezoelectric-floor__/graphics/electric-icon.png",
    icon_size = 64,
    draw_background = true,
  }
}

data:extend({
  piezoelectric_tile,
  {
    type = "item",
    name = "piezoelectric-floor",
    icons = piezoelectric_icon,
    subgroup = "terrain",
    order = "b[concrete]-c[refined]-p",
    stack_size = 100,
    place_as_tile = {
      result = "piezoelectric-floor",
      condition_size = 4,
      condition = {
        layers = {
          water_tile = true
        }
      }
    }
  },
  {
    type = "recipe",
    name = "piezoelectric-floor",
    enabled = false,
    energy_required = 0.5,
    ingredients = {
      { type = "item", name = "refined-concrete",   amount = 1 },
      { type = "item", name = "electronic-circuit", amount = 1 }
    },
    results = {
      { type = "item", name = "piezoelectric-floor", amount = 1 }
    }
  },
  {
    type = "technology",
    name = "piezoelectric-floor",
    icon = "__piezoelectric-floor__/graphics/technology-icon.png",
    icon_size = 256,
    prerequisites = { "concrete", "electric-energy-distribution-2" },
    unit = {
      count = 200,
      ingredients = {
        { "automation-science-pack", 1 },
        { "logistic-science-pack",   1 },
        { "chemical-science-pack",   1 }
      },
      time = 30
    },
    effects = {
      {
        type = "unlock-recipe",
        recipe = "piezoelectric-floor"
      }
    },
    order = "c-a"
  },
  {
    type = "electric-energy-interface",
    name = "piezoelectric-generator",
    icons = piezoelectric_icon,
    flags = {
      "placeable-off-grid",
      "not-on-map",
      "not-blueprintable",
      "not-deconstructable",
      "not-flammable",
      "hide-alt-info"
    },
    selectable_in_game = false,
    collision_box = { { 0, 0 }, { 0, 0 } },
    selection_box = { { 0, 0 }, { 0, 0 } },
    collision_mask = { layers = {} },
    energy_source = {
      type = "electric",
      buffer_capacity = "50kJ",
      usage_priority = "primary-output",
      input_flow_limit = "0kW",
      output_flow_limit = "49kW"
    },
    energy_production = "50kW",
    energy_usage = "0kW",
    picture = {
      filename = "__core__/graphics/empty.png",
      width = 1,
      height = 1
    },
    created_smoke = {
      type = "create-trivial-smoke",
      smoke_name = "piezoelectric-sparkle",
      starting_frame_deviation = 12,
      offset_deviation = { { -0.1, -0.1 }, { 0.1, 0.1 } },
      speed_multiplier_deviation = 0.2
    }
  },
  {
    type = "trivial-smoke",
    name = "piezoelectric-sparkle",
    flags = { "not-on-map" },
    order = "s",
    duration = 45,
    cyclic = true,
    movement_slow_down_factor = 0,
    show_when_smoke_off = true,
    render_layer = "above-tiles",
    fade_away_duration = 15,
    fade_in_duration = 15,
    affected_by_wind = false,
    animation = {
      filename = "__piezoelectric-floor__/graphics/effect.png",
      priority = "extra-high",
      width = 40,
      height = 40,
      frame_count = 12,
      line_length = 6,
      animation_speed = 1,
      shift = { 0, 0 },
      scale = 1,
      usage = "explosion",
      draw_as_glow = true,
    }
  }
})
