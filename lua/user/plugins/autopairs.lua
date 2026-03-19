-- ~/.config/nvim/lua/user/plugins/autopairs.lua

return {
  "windwp/nvim-autopairs",
  -- This function runs after the plugin is loaded
  config = function(_, opts)
    -- Run the default setup function first
    require("nvim-autopairs").setup(opts)

    -- Import the treesitter conditions module, which helps make the rule "smart"
    local ts_conds = require("nvim-autopairs.ts-conds")

    -- Get the main autopairs module to add the new rule
    local npairs = require("nvim-autopairs")

    -- Add a new rule for '<' and '>'
    npairs.add_rules({
      npairs.Rule("<", ">")
        -- This rule will only activate when the code context is a C++ template
        :with_pair(ts_conds.is_ts_node({ "template_argument_list" })),
    })
  end,
}
