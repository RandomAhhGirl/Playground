require("githead"):setup({
  order = {
    "__spacer__",
    "stashes",
    "__spacer__",
    "state",
    "__spacer__",
    "staged",
    "__spacer__",
    "unstaged",
    "__spacer__",
    "untracked",
    "__spacer__",
    "branch",
    "remote_branch",
    "__spacer__",
    "tag",
    "__spacer__",
    "commit",
    "__spacer__",
    "behind_ahead_remote",
    "__spacer__",
  },

  branch_borders = "{}",
  branch_prefix = "|",
  branch_color = "#7aa2f7",
  remote_branch_color = "#9ece6a",
  always_show_remote_branch = true,
  always_show_remote_repo = true,

  tag_symbol = "󰓼",
  always_show_tag = true,
  tag_color = "#bb9af7",

  commit_symbol = "",
  always_show_commit = true,
  commit_color = "#e0af68",

  staged_color = "#73daca",
  staged_symbol = "●",

  unstaged_color = "#e0af68",
  unstaged_symbol = "✗",

  untracked_color = "#f7768e",
  untracked_symbol = "?",

  state_color = "#f5c359",
  state_symbol = "󱐋",

  stashes_color = "#565f89",
  stashes_symbol = "⚑",
})

require("git"):setup {
  -- Order of status signs showing in the linemode
  order = 1500,
}

require("full-border"):setup {
  -- Available values: "plain", "rounded"
  set = "rounded",
}

require("age-badge"):setup {
  position = "left", -- "left" (default) or "right"
  pad      = false,  -- add a blank cell on the outer side
  compact  = true,   -- true (default) = 3 cells, false = roomier 5 cells
}

require("repo-status"):setup {
  -- Order of the summary in the linemode (git.yazi uses 1500)
  order = 1400,
  -- Style of the summary
  style = ui.Style():fg("yellow"),
  -- Text shown before the branch name
  icon = "󰊢 ",
  -- Give every sign its own column, see "Alignment"
  align = true,
  -- The changed files in the preview, see "Changes in the preview"
  preview = {
    -- Largest part of the preview the changes may take, 0 to hide them
    height = 0.5,
    -- "short" like `git status --short`, "long" grouped like `git status`
    format = "short",
    -- Show the lines added and removed per file
    stat = false,
  },
  -- Sign per status; set one to "" to hide that status
  signs = {
    conflicted = "=",
    untracked = "?",
    stashed = "$",
    modified = "!",
    staged = "+",
    renamed = "»",
    deleted = "✘",
    ahead = "⇡",
    behind = "⇣",
    diverged = "⇕",
  },
}

-- ~/.config/yazi/init.lua
require("linemode-plus"):setup {
  -- Date formatting mode
  -- Available options:
  --   "default" - Yazi's native format with conditional year display:
  --               • For current year:     "MM/DD HH:mm"
  --               • For other years:      "MM/DD  YYYY"
  --
  --   "custom"  - smart user-defined format with today detection:
  --               • For today's files:     "HH:mm" (time only)
  --               • For older files:       Custom date format from 'custom' table
  --                 (configurable order, separator and year digits)
  date_mode = "custom",

  -- Custom format settings (only used when mode = "custom")
  custom = {
    -- Date components order
    -- MUST contain all three components: "year", "month", "day"
    -- Each component must appear exactly once (no duplicates)
    --
    -- All valid examples:
    --   { "year", "month", "day" }     -- year → month → day
    --   { "year", "day", "month" }     -- year → day → month
    --   { "month", "year", "day" }     -- month → year → day
    --   { "month", "day", "year" }     -- month → day → year
    --   { "day", "year", "month" }     -- day → year → month
    --   { "day", "month", "year" }     -- day → month → year
    order = { "year", "month", "day" },

    -- Separator between date components
    -- Allowed separators: "-", "/", "."  (only these characters are supported)
    --
    -- Examples:
    --   "-" -> 2026-02-20
    --   "/" -> 2026/02/20
    --   "." -> 2026.02.20
    separator = "-",

    -- Number of digits for the year:
    --   4 -> 2026 (full year)
    --   2 -> 26   (short year)
    year_digits = 4,
  }
}
