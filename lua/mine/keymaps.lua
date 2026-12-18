-- [[ Personal keymaps ]]

-- Workspace: new tab with 2 terminals (git + app)
vim.keymap.set("n", "<leader>w1", function()
    vim.cmd("tabnew")

    vim.cmd("term")
    local bufnr = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_set_name(bufnr, "bash_git")

    vim.cmd("term")
    bufnr = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_set_name(bufnr, "bash_app")

    vim.api.nvim_command("startinsert")
end, { desc = "[W]orkspace: new tab with 2 terms" })

-- Buffers: wipe all listed non-terminal buffers
vim.keymap.set("n", "<leader>mq", function()
    local current_buf = vim.api.nvim_get_current_buf()

    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_valid(bufnr) and bufnr ~= current_buf and vim.bo[bufnr].buflisted then
            if vim.bo[bufnr].buftype ~= "terminal" then
                vim.cmd("bwipeout! " .. bufnr)
            end
        end
    end
    vim.notify("Cleared inactive buffers", vim.log.levels.INFO)
end, { desc = "[m] Clear buffer list [q]" })

-- Clipboard: copy visual selection to system clipboard
vim.keymap.set("v", "Y", function()
    local start_pos = vim.fn.getpos("v")
    local end_pos = vim.fn.getpos(".")

    local lines = vim.fn.getregion(start_pos, end_pos)
    local str = table.concat(lines, "\n")

    vim.fn.setreg("+", str)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-c>", true, false, true), "n", true)
end, { desc = "[Y] Copy selection to clipboard" })

-- Clipboard: copy file path (relative / absolute)
vim.keymap.set("n", "<leader>mp", function()
    vim.fn.setreg("+", vim.fn.expand("%"))
end, { desc = "[m] Copy [p]ath (relative)" })
vim.keymap.set("n", "<leader>mP", function()
    vim.fn.setreg("+", vim.fn.expand("%:p"))
end, { desc = "[m] Copy [P]ath (full)" })

-- Formatting: run project-local prettier via npx (no global prettier installed;
-- when there is one, move this to conform.nvim's formatters_by_ft instead)
vim.keymap.set("n", "<leader>mf", function()
    local file_path = vim.fn.expand("%")
    vim.fn.system("npx prettier --write " .. vim.fn.shellescape(file_path))
    vim.cmd("e")
end, { desc = "[m] [f]ormat via npx prettier" })

-- Git: copy current branch name to clipboard
vim.keymap.set("n", "<leader>mb", function()
    local branch_name = vim.fn.system("git branch --show-current")
    vim.fn.setreg("+", branch_name:gsub("[\r\n]", ""))
end, { desc = "[m] Copy git [b]ranch name" })

-- Files: create the directory of the current (new) file
vim.keymap.set("n", "<leader>md", function()
    local file_dir = vim.fn.expand("%:h")
    vim.fn.system("mkdir -p " .. vim.fn.shellescape(file_dir))
end, { desc = "[m] Create parent [d]irectory" })
