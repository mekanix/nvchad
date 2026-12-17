require "nvchad.autocmds"

local function resize_codecompanion_windows()
  for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
    for _, window in ipairs(vim.api.nvim_tabpage_list_wins(tabpage)) do
      local buffer = vim.api.nvim_win_get_buf(window)
      if vim.bo[buffer].filetype == "codecompanion" then
        vim.api.nvim_win_set_width(window, vim.g.codecompanion_full_width and vim.o.columns or 50)
      end
    end
  end
end

vim.api.nvim_create_autocmd("VimResized", {
  callback = resize_codecompanion_windows,
})

vim.api.nvim_create_autocmd("WinNew", {
  callback = function()
    vim.schedule(resize_codecompanion_windows)
  end,
})

vim.api.nvim_create_autocmd("User", {
  pattern = "CodeCompanionFileEdited",
  callback = function(args)
    if args.data and args.data.path then
      local path = vim.fn.fnamemodify(args.data.path, ":p")
      vim.schedule(function()
        for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
          for _, window in ipairs(vim.api.nvim_tabpage_list_wins(tabpage)) do
            local buffer = vim.api.nvim_win_get_buf(window)
            if vim.api.nvim_buf_get_name(buffer) == path then
              return
            end
          end
        end

        local target_window
        for _, window in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
          local buffer = vim.api.nvim_win_get_buf(window)
          if vim.bo[buffer].buftype == "" then
            target_window = window
            break
          end
        end

        if target_window then
          vim.api.nvim_set_current_win(target_window)
        else
          vim.cmd("new")
        end
        vim.cmd("edit " .. vim.fn.fnameescape(path))
      end)
    end
  end,
})
