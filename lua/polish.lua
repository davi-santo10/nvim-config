-- [[ C Language Specific Commands and Keymaps ]]
-- Create an autocommand group to ensure our commands are organized.
local c_compiler_group = vim.api.nvim_create_augroup('CCompiler', { clear = true })

-- Create an autocommand that triggers whenever a file with the filetype "c" is opened.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'c',
  group = c_compiler_group,
  callback = function()
    -- Function to save and compile the current file silently.
    local function save_and_compile()
      vim.cmd('write')
      local current_file = vim.fn.expand('%')
      local output = vim.fn.system('~/.local/bin/compile_c.sh ' .. current_file)

      if vim.v.shell_error ~= 0 then
        vim.notify('❌ Compilation failed:\n' .. output, vim.log.levels.ERROR)
      else
        vim.notify('✅ Compilation successful!', vim.log.levels.INFO)
      end
    end

    -- Function to run the compiled executable in a horizontal terminal.
    local function run_compiled_file()
      local executable = vim.fn.expand('%:p:r')

      if vim.fn.filereadable(executable) == 1 and vim.fn.executable(executable) == 1 then
        -- Step 1: Create the terminal window and run the program.
        vim.cmd('split | resize 10 | term ' .. executable)

        -- Step 2: Tell Neovim to enter insert mode in the new terminal window.
        vim.cmd('startinsert')
      else
        vim.notify('❌ Executable not found!\nCompile the file first with <leader>w.', vim.log.levels.ERROR)
      end
    end

    -- Create the keymaps ONLY for the current buffer (the C file).
    vim.keymap.set('n', '<leader>w', save_and_compile, {
      buffer = true,
      noremap = true,
      silent = true,
      desc = 'Save and compile C file',
    })

    vim.keymap.set('n', '<leader>r', run_compiled_file, {
      buffer = true,
      noremap = true,
      silent = true,
      desc = 'Run compiled C file',
    })
  end,
})

-- [[ C++ Language Specific Commands and Keymaps ]]
-- Create an autocommand group to ensure our commands are organized.
local cpp_compiler_group = vim.api.nvim_create_augroup('CppCompiler', { clear = true })

-- Create an autocommand that triggers whenever a file with the filetype "cpp" is opened.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'cpp',
  group = cpp_compiler_group,
  callback = function()
    -- Function to save and compile the current C++ file.
    local function save_and_compile_cpp()
      vim.cmd('write') -- Save the file first
      local current_file = vim.fn.shellescape(vim.fn.expand('%'))
      local executable_name = vim.fn.shellescape(vim.fn.expand('%:r'))
      
      -- The compile command for C++
      local compile_command = 'g++ ' .. current_file .. ' -std=c++17 -Wall -o ' .. executable_name .. ' -I.'
      
      -- Execute the command and capture output
      local output = vim.fn.system(compile_command)

      -- Check for compilation errors and show a notification
      if vim.v.shell_error ~= 0 then
        vim.notify('❌ C++ Compilation failed:\n' .. output, vim.log.levels.ERROR)
      else
        vim.notify('✅ C++ Compilation successful!', vim.log.levels.INFO)
      end
    end

    -- Function to run the compiled C++ executable in a horizontal terminal.
    local function run_compiled_cpp_file()
      local executable = vim.fn.expand('%:p:r') -- Gets the full path to the executable

      -- Check if the executable file exists and is actually executable
      if vim.fn.filereadable(executable) == 1 and vim.fn.executable(executable) == 1 then
        -- Open a split, resize it, and run the program in a terminal
        vim.cmd('split | resize 10 | term ' .. executable)

        -- Automatically enter insert mode to interact with the program
        vim.cmd('startinsert')
      else
        vim.notify('❌ C++ Executable not found!\nCompile first with <leader>w.', vim.log.levels.ERROR)
      end
    end

    -- Create the keymaps ONLY for the current buffer (the C++ file).
    vim.keymap.set('n', '<leader>w', save_and_compile_cpp, {
      buffer = true,
      noremap = true,
      silent = true,
      desc = 'Save and compile C++ file',
    })

    vim.keymap.set('n', '<leader>r', run_compiled_cpp_file, {
      buffer = true,
      noremap = true,
      silent = true,
      desc = 'Run compiled C++ file',
    })
  end,
})
