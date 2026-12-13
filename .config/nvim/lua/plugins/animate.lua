-- Keep LazyVim's <leader>ua for Snacks animations.
return {
  "nvim-mini/mini.animate",
  event = "VeryLazy",
  cond = vim.g.neovide == nil,
  keys = {
    {
      "<leader>um",
      function()
        vim.g.minianimate_disable = not vim.g.minianimate_disable
      end,
      desc = "Toggle Mini Animate",
    },
  },
  opts = function()
    local animate = require("mini.animate")
    local mouse_scrolled = false
    for _, key in ipairs({ "<ScrollWheelUp>", "<ScrollWheelDown>" }) do
      vim.keymap.set({ "", "i" }, key, function()
        mouse_scrolled = true
        return key
      end, { expr = true })
    end
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "grug-far",
      callback = function()
        vim.b.minianimate_disable = true
      end,
    })
    return {
      resize = { timing = animate.gen_timing.linear({ duration = 50, unit = "total" }) },
      scroll = {
        timing = animate.gen_timing.linear({ duration = 150, unit = "total" }),
        subscroll = animate.gen_subscroll.equal({
          predicate = function(total_scroll)
            if mouse_scrolled then
              mouse_scrolled = false
              return false
            end
            return total_scroll > 1
          end,
        }),
      },
    }
  end,
}
