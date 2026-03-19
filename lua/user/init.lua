-- ~/.config/nvim/lua/user/init.lua
return {
  ["<F8>"] = {
    function()
      vim.cmd("w") -- Save the file first
      -- Create a vertical split terminal and run the command
      vim.cmd("vsplit | terminal gcc % -o %< && ./%<")
    end,
    desc = "Compile and Run C file",
  },
}
