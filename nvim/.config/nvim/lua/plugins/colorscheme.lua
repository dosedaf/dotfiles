return {
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    -- priority = 1000,

    opts = {
      theme = "dragon",

      background = {
        dark = "dragon",
      },
    },

  },

  -- Cendre
  {
    "Aejkatappaja/cendre",
    lazy = true,
  },

  -- Flume
  {
    "mitander/flume.nvim",
    lazy = true,

    opts = {
      style = "mira",
    },
  },

  -- Cole
  {
    "thekylehuang/cole.nvim",
    lazy = true,
  },

  -- Carvion
  {
    "zitrocode/carvion.nvim",
    lazy = true,
  },

  {
    "harshrajsachan/omni.nvim",
    lazy = false,
    priority = 1000,

    config = function ()
      -- local omnitheme = require("omnitheme")
      vim.cmd("colorscheme blackout")
      vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-Cursor,r-cr:hor20,o:hor50"
    end
  },
  -- LazyVim
  -- {
  --   "LazyVim/LazyVim",
  --   opts = {
  --     colorscheme = "omni blackout",
  --   },
  -- },
}
