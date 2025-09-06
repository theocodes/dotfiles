return {
  "ibhagwan/fzf-lua",
  dependencies = { "echasnovski/mini.icons" },
  opts = {
    files = {
      hidden    = true,
      no_ignore = true,
      find_opts = [[-type f \! -path '*/.git/*' -path '*/.jj/*']],
      rg_opts   = [[--color=never --hidden --files -g "!.git" --files -g "!.jj" -g "!.zig-cache"]],
      fd_opts   = [[--color=never --hidden --type f --type l --exclude .git --exclude .jj --exclude .zig-cache]],
      dir_opts  = [[/s/b/a:-d]],
    },
    winopts = {
      fullscreen = false,
      border = "single",
      preview = {
        border = "single",
        layout = "vertical",
        vertical = "up:70%",
        winopts = {
          number         = true,
          relativenumber = false,
          cursorline     = true,
          cursorlineopt  = "both",
          cursorcolumn   = false,
          signcolumn     = "yes",
          list           = false,
          foldenable     = false,
          foldmethod     = "manual",
        },
      }
    },
  }
}
