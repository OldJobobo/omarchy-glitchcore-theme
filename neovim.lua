-- Local Omarchy theme. Git installs use the native Aether palette template.
return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#141013",
        dark_bg = "#0e0b0e",
        darker_bg = "#090709",
        lighter_bg = "#1f1920",
        fg = "#ece6ee",
        dark_fg = "#bcb1c4",
        light_fg = "#f6f2f8",
        bright_fg = "#ffffff",
        muted = "#8b7d94",
        red = "#ff607e",
        yellow = "#d4f350",
        orange = "#e6a45c",
        green = "#6ce0a8",
        cyan = "#45e0ee",
        blue = "#7ea6f2",
        magenta = "#a991ff",
        brown = "#b07d78",
        bright_red = "#ff94aa",
        bright_yellow = "#e8ff8a",
        bright_green = "#92f0c2",
        bright_cyan = "#8df3fa",
        bright_blue = "#a2c2ff",
        bright_magenta = "#c5b5ff",
        accent = "#a991ff",
        cursor = "#ffffff",
        foreground = "#ece6ee",
        background = "#141013",
        selection = "#403057",
        selection_foreground = "#ffffff",
        selection_background = "#403057",
      },
      on_highlights = function(h, c)
        -- Keep Treesitter and LSP tokens on the same hierarchy.
        local function set(groups, attrs)
          for _, name in ipairs(groups) do
            h[name] = attrs
          end
        end
        set({ "Comment", "@comment", "@lsp.type.comment" }, { fg = c.muted, italic = true })
        h["@comment.documentation"] = { fg = c.dark_fg, italic = true }
        set({ "Keyword", "StorageClass", "@keyword", "@lsp.type.keyword" }, { fg = c.magenta })
        set({ "Conditional", "Repeat", "@keyword.return", "@keyword.conditional", "@keyword.repeat" },
          { fg = c.bright_magenta, bold = true })
        set({ "Function", "@function.call", "@function.method.call", "@lsp.type.function", "@lsp.type.method" },
          { fg = c.cyan })
        set({ "@function", "@function.method", "@lsp.typemod.function.declaration",
          "@lsp.typemod.method.declaration", "@lsp.typemod.function.definition", "@lsp.typemod.method.definition" },
          { fg = c.bright_cyan, bold = true })
        set({ "Type", "@type", "@type.builtin", "@lsp.type.class", "@lsp.type.struct", "@lsp.type.type" },
          { fg = c.yellow })
        set({ "Number", "Float", "Boolean", "Constant", "@constant", "@lsp.type.enumMember",
          "@lsp.mod.readonly" }, { fg = c.orange })
        set({ "Macro", "@function.macro", "@attribute", "@lsp.type.macro", "@lsp.type.decorator" },
          { fg = c.bright_red })
        set({ "String", "@string", "@lsp.type.string" }, { fg = c.green })
        set({ "Operator", "Delimiter", "@punctuation", "@operator", "@lsp.type.operator" }, { fg = c.dark_fg })
        set({ "@variable.parameter", "@lsp.type.parameter" }, { fg = c.bright_blue })
        set({ "@property", "@variable.member", "@lsp.type.property" }, { fg = c.light_fg })
        set({ "Visual", "PmenuSel", "WildMenu" }, { fg = c.bright_fg, bg = c.selection })
        h.CursorLine = { bg = c.lighter_bg }
        h.CursorLineNr = { fg = c.cyan, bg = c.lighter_bg, bold = true }
        h.LineNr = { fg = c.muted }
        h.FloatBorder = { fg = c.magenta, bg = c.dark_bg }
        h.WinSeparator = { fg = c.selection }
        h.MatchParen = { fg = c.bright_cyan, bg = c.selection, bold = true }
        h.Search = { fg = c.bg, bg = c.yellow }
        h.IncSearch = { fg = c.bg, bg = c.cyan }
        h.DiagnosticError = { fg = c.red }
        h.DiagnosticWarn = { fg = c.yellow }
      end,
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "aether" } },
}
