require("yatline"):setup({
  section_separator = { open = "", close = "" },
  part_separator = { open = "", close = "" },
  inverse_separator = { open = "", close = "" },

  padding = { inner = 1, outer = 1 },

  style_a = {
    bg = "blue",
    fg = "brightblue",
    bg_mode = {
      normal = "brightwhite",
      select = "brightyellow",
      un_set = "brightred",
    },
  },
  style_b = { bg = "blue", fg = "brightblue" },
  style_c = { bg = "blue", fg = "white" },

  permissions_t_fg = "green",
  permissions_r_fg = "yellow",
  permissions_w_fg = "red",
  permissions_x_fg = "cyan",
  permissions_s_fg = "white",

  tab_width = 20,

  selected = { icon = "󰻭", fg = "yellow" },
  copied = { icon = "", fg = "green" },
  cut = { icon = "", fg = "red" },

  files = { icon = "", fg = "blue" },
  filtereds = { icon = "", fg = "magenta" },

  total = { icon = "󰮍", fg = "yellow" },
  success = { icon = "", fg = "green" },
  failed = { icon = "", fg = "red" },

  show_background = true,

  display_header_line = true,
  display_status_line = true,

  component_positions = { "header", "tab", "status" },

  header_line = {
    left = {
      section_a = {
        { type = "line", name = "tabs" },
      },
      section_b = {},
      section_c = {},
    },
    right = {
      section_a = {
        { type = "string", name = "date", params = { "%A, %d %B %Y" } },
      },
      section_b = {
        { type = "string", name = "date", params = { "%X" } },
      },
      section_c = {
        { type = "coloreds", custom = false, name = "symlink" }
      },
    },
  },

  status_line = {
    left = {
      section_a = {
        { type = "string", name = "tab_mode" },
      },
      section_b = {
        { type = "string", name = "hovered_size" },
      },
      section_c = {
        { type = "string",   name = "hovered_path" },
        -- ===

        { type = "coloreds", custom = false,       name = "githead" },

        { type = "coloreds", name = "count" },
      },
    },
    right = {
      section_a = {
        { type = "string", name = "cursor_position" },
      },
      section_b = {
        { type = "string", name = "cursor_percentage" },
      },
      section_c = {
        { type = "string",   name = "hovered_file_extension", params = { true } },
        { type = "coloreds", custom = false,                  name = "githead" },
        { type = "coloreds", custom = false,                  name = "hostname_username" },
        { type = "coloreds", name = "permissions" },
        { type = "coloreds", custom = false,                  name = "disk-usage" },
        { type = "coloreds", custom = false,                  name = "tab_path" },
      },
    },
  },
})

require("yatline-disk-usage"):setup()

require("yatline-githead"):setup({
  order = {
    "branch",
    "remote",
    "tag",
    "commit",
    "behind_ahead_remote",
    "stashes",
    "state",
    "staged",
    "unstaged",
    "untracked",
  },

  show_numbers = true, -- shows staged, unstaged, untracked, stashes count

  show_branch = true,
  branch_prefix = "",
  branch_color = "blue",
  branch_symbol = "",
  branch_borders = "",

  show_remote_branch = true,         -- only shown if different from local branch
  always_show_remote_branch = false, -- always show remote branch even if it the same as local branch
  always_show_remote_repo = false,   -- Adds `origin/` if `always_show_remote_branch` is enabled
  remote_branch_prefix = ":",
  remote_branch_color = "bright magenta",

  show_tag = true, -- only shown if branch is not available
  always_show_tag = false,
  tag_color = "magenta",
  tag_symbol = "#",

  show_commit = true, -- only shown if branch AND tag are not available
  always_show_commit = false,
  commit_color = "bright magenta",
  commit_symbol = "@",

  show_behind_ahead_remote = true,
  behind_remote_color = "bright magenta",
  behind_remote_symbol = "⇣",
  ahead_remote_color = "bright magenta",
  ahead_remote_symbol = "⇡",

  show_stashes = true,
  stashes_color = "bright magenta",
  stashes_symbol = "$",

  show_state = true,
  show_state_prefix = true,
  state_color = "red",
  state_symbol = "~",

  show_staged = true,
  staged_color = "bright yellow",
  staged_symbol = "+",

  show_unstaged = true,
  unstaged_color = "bright yellow",
  unstaged_symbol = "!",

  show_untracked = true,
  untracked_color = "blue",
  untracked_symbol = "?",
})

require("yatline-hostname-username"):setup({
  color = "silver",
  mode = "both" -- "host", "user", "both"
})

require("yatline-symlink"):setup({
    symlink_color = "white"
  },

  require("git"):setup {
    -- Order of status signs showing in the linemode
    order = 1500,
  },

  require("yatline-tab-path"):setup({
    path_fg = "cyan",
    filter_fg = "brightyellow",
    search_label = " search",
    filter_label = " filter",
    no_filter_label = "",
    flatten_label = " flatten",
    separator = "  ",
  }),

  require("vscode-git-colors"):setup {
    modified = "#e2c08d",
    added = "#81b88b",
    untracked = "#73c991",
    deleted = "#c74e39",
    updated = "#e4676b", -- conflict color
    ignored = "#8c8c8c",
    modified_sign = "M",
    added_sign = "A",
    untracked_sign = "U",
    deleted_sign = "D",
    updated_sign = "M",
    ignored_sign = "",
    dir_sign = "●",
    order = 1500, -- linemode child order of the badge column
  },

  require("full-border"):setup {
    -- Available values: "plain", "rounded"
    set = "rounded",
  },

  require("age-badge"):setup {
    position = "left", -- "left" (default) or "right"
    pad      = false,  -- add a blank cell on the outer side
    compact  = true,   -- true (default) = 3 cells, false = roomier 5 cells
  },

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
  })
