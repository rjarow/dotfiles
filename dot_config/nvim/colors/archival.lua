-- archival — earthy/desaturated amber CRT colorscheme
-- standalone: no plugin dependency. Loaded by `:colorscheme archival` or LazyVim opts.
--
-- philosophy:
--   - muted olive fg, dim by design — accents pop because the body is calm
--   - tiered accents: orange = single-element spotlight, brass = default, warm grey = structural
--   - one clean cool channel (cyan) for diff/symlink/info legibility
--   - phosphor afterglow: bright variants are warmer + lighter than darks
--
-- to revert: `:colorscheme tokyonight-night` (or whatever you had before)

if vim.g.colors_name then vim.cmd("hi clear") end
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.g.colors_name = "archival"
vim.o.termguicolors = true
vim.o.background = "dark"

local p = {
  -- backgrounds
  bg            = "#0e0f0a",
  bg_float      = "#13140d",
  bg_dim        = "#181a10",
  bg_panel      = "#1c1e12",
  bg_visual     = "#3a2e1c", -- = sel, sepia
  -- foregrounds
  fg            = "#b09767", -- muted olive body
  fg_bright     = "#ffe9b3", -- cream highlight
  fg_subtle     = "#998a5e", -- between fg and dim
  fg_dim        = "#6a5832", -- comments, inactive
  fg_faint      = "#4a3a1e", -- separators, ignored
  -- accents
  accent        = "#ffb347", -- spotlight orange
  brass         = "#b89460", -- default warm accent
  brass_dim     = "#8a7548", -- darker brass for muted contexts
  coral         = "#b25839", -- terra cotta (errors, deletions)
  rust          = "#cc6638", -- bright phosphor (peaks, warnings)
  -- cools
  teal          = "#5fa080",
  cyan          = "#7ec8b0",
  warm_teal     = "#7ba898",
  blue          = "#5f7d80",
  -- greens
  green         = "#8a9550",
  green_bright  = "#b8c060",
  -- pinks
  magenta       = "#a06880",
  pink          = "#cc8c9c",
  -- structure
  grey          = "#3a342a",
  grey_bright   = "#5a4a2a",
  sel           = "#3a2e1c",
  none          = "NONE",
}

local hl = function(g, o) vim.api.nvim_set_hl(0, g, o) end

-- =============================================================================
-- core editor
-- =============================================================================
hl("Normal",          { fg = p.fg, bg = p.bg })
hl("NormalNC",        { fg = p.fg, bg = p.bg })
hl("NormalFloat",     { fg = p.fg, bg = p.bg_float })
hl("FloatBorder",     { fg = p.brass, bg = p.bg_float })
hl("FloatTitle",      { fg = p.brass, bg = p.bg_float, bold = true })
hl("FloatFooter",     { fg = p.fg_dim, bg = p.bg_float })
hl("Cursor",          { fg = p.bg, bg = p.accent })
hl("lCursor",         { fg = p.bg, bg = p.accent })
hl("CursorIM",        { fg = p.bg, bg = p.accent })
hl("CursorLine",      { bg = p.bg_dim })
hl("CursorColumn",    { bg = p.bg_dim })
hl("CursorLineNr",    { fg = p.accent, bold = true })
hl("LineNr",          { fg = p.fg_faint })
hl("LineNrAbove",     { fg = p.fg_faint })
hl("LineNrBelow",     { fg = p.fg_faint })
hl("SignColumn",      { fg = p.fg, bg = p.bg })
hl("FoldColumn",      { fg = p.fg_dim, bg = p.bg })
hl("Folded",          { fg = p.fg_dim, bg = p.bg_dim, italic = true })
hl("VertSplit",       { fg = p.grey, bg = p.bg })
hl("WinSeparator",    { fg = p.grey, bg = p.bg })
hl("ColorColumn",     { bg = p.bg_dim })
hl("Conceal",         { fg = p.fg_dim })
hl("NonText",         { fg = p.grey_bright })
hl("EndOfBuffer",     { fg = p.bg })
hl("SpecialKey",      { fg = p.fg_dim })
hl("Whitespace",      { fg = p.grey })
hl("MatchParen",      { fg = p.accent, bold = true, underline = true })
hl("Directory",       { fg = p.brass, bold = true })
hl("Title",           { fg = p.brass, bold = true })
hl("Question",        { fg = p.green })
hl("MoreMsg",         { fg = p.green })
hl("ModeMsg",         { fg = p.fg_bright, bold = true })
hl("WarningMsg",      { fg = p.rust })
hl("ErrorMsg",        { fg = p.coral })
hl("Error",           { fg = p.coral })
hl("Todo",            { fg = p.bg, bg = p.brass, bold = true })

-- selection / search
hl("Visual",          { bg = p.sel })
hl("VisualNOS",       { bg = p.sel })
hl("Search",          { fg = p.bg, bg = p.brass })
hl("IncSearch",       { fg = p.bg, bg = p.accent, bold = true })
hl("CurSearch",       { fg = p.bg, bg = p.accent, bold = true })
hl("Substitute",      { fg = p.bg, bg = p.rust })

-- statusline / tabline
-- StatusLine is the calm fallback (lualine handles the mode pill via its own theme)
hl("StatusLine",      { fg = p.fg, bg = p.bg_panel })
hl("StatusLineNC",    { fg = p.fg_dim, bg = p.bg_panel })
hl("WinBar",          { fg = p.fg, bg = p.bg })
hl("WinBarNC",        { fg = p.fg_dim, bg = p.bg })
hl("TabLine",         { fg = p.fg_dim, bg = p.bg_panel })
hl("TabLineFill",     { bg = p.bg })
hl("TabLineSel",      { fg = p.bg, bg = p.accent, bold = true })

-- popup menu
hl("Pmenu",           { fg = p.fg, bg = p.bg_dim })
hl("PmenuSel",        { fg = p.bg, bg = p.accent, bold = true })
hl("PmenuSbar",       { bg = p.bg_panel })
hl("PmenuThumb",      { bg = p.accent })
hl("PmenuKind",       { fg = p.brass, bg = p.bg_dim })
hl("PmenuKindSel",    { fg = p.bg, bg = p.accent, bold = true })
hl("PmenuExtra",      { fg = p.fg_dim, bg = p.bg_dim })
hl("PmenuExtraSel",   { fg = p.bg, bg = p.accent, bold = true })

-- spell
hl("SpellBad",        { sp = p.coral, undercurl = true })
hl("SpellCap",        { sp = p.brass, undercurl = true })
hl("SpellLocal",      { sp = p.teal, undercurl = true })
hl("SpellRare",       { sp = p.magenta, undercurl = true })

-- diff
hl("DiffAdd",         { bg = "#1f2a18" })
hl("DiffChange",      { bg = "#2a2418" })
hl("DiffDelete",      { fg = p.coral, bg = "#2a1818" })
hl("DiffText",        { bg = p.sel, bold = true })

-- =============================================================================
-- legacy syntax groups (used by non-treesitter buffers)
-- =============================================================================
hl("Comment",         { fg = p.fg_dim, italic = true })
hl("Constant",        { fg = p.brass })
hl("String",          { fg = p.green })
hl("Character",       { fg = p.green })
hl("Number",          { fg = p.accent })
hl("Boolean",         { fg = p.accent })
hl("Float",           { fg = p.accent })
hl("Identifier",      { fg = p.fg })
hl("Function",        { fg = p.warm_teal })
hl("Statement",       { fg = p.coral })
hl("Conditional",     { fg = p.coral, italic = true })
hl("Repeat",          { fg = p.coral, italic = true })
hl("Label",           { fg = p.coral })
hl("Operator",        { fg = p.fg_subtle })
hl("Keyword",         { fg = p.coral, italic = true })
hl("Exception",       { fg = p.coral, italic = true })
hl("PreProc",         { fg = p.brass })
hl("Include",         { fg = p.coral, italic = true })
hl("Define",          { fg = p.coral, italic = true })
hl("Macro",           { fg = p.brass })
hl("PreCondit",       { fg = p.coral, italic = true })
hl("Type",            { fg = p.brass })
hl("StorageClass",    { fg = p.coral, italic = true })
hl("Structure",       { fg = p.brass })
hl("Typedef",         { fg = p.brass })
hl("Special",         { fg = p.rust })
hl("SpecialChar",     { fg = p.rust })
hl("Tag",             { fg = p.brass })
hl("Delimiter",       { fg = p.fg_subtle })
hl("SpecialComment",  { fg = p.brass, italic = true })
hl("Debug",           { fg = p.coral })
hl("Underlined",      { underline = true })
hl("Bold",            { bold = true })
hl("Italic",          { italic = true })

-- =============================================================================
-- treesitter
-- =============================================================================
hl("@variable",                      { fg = p.fg })
hl("@variable.builtin",              { fg = p.coral, italic = true })
hl("@variable.parameter",            { fg = p.fg_bright })
hl("@variable.member",               { fg = p.fg })
hl("@constant",                      { fg = p.accent })
hl("@constant.builtin",              { fg = p.accent, italic = true })
hl("@constant.macro",                { fg = p.brass })
hl("@module",                        { fg = p.brass })
hl("@module.builtin",                { fg = p.brass, italic = true })
hl("@label",                         { fg = p.coral })

hl("@string",                        { fg = p.green })
hl("@string.documentation",          { fg = p.brass, italic = true })
hl("@string.regexp",                 { fg = p.rust })
hl("@string.escape",                 { fg = p.rust })
hl("@string.special",                { fg = p.rust })
hl("@string.special.symbol",         { fg = p.brass })
hl("@string.special.path",           { fg = p.teal, underline = true })
hl("@string.special.url",            { fg = p.teal, underline = true })

hl("@character",                     { fg = p.green })
hl("@character.special",             { fg = p.rust })

hl("@boolean",                       { fg = p.accent })
hl("@number",                        { fg = p.accent })
hl("@number.float",                  { fg = p.accent })

hl("@type",                          { fg = p.brass })
hl("@type.builtin",                  { fg = p.brass, italic = true })
hl("@type.definition",               { fg = p.brass })
hl("@type.qualifier",                { fg = p.coral, italic = true })

hl("@attribute",                     { fg = p.brass })
hl("@property",                      { fg = p.fg })
hl("@field",                         { fg = p.fg })

hl("@function",                      { fg = p.warm_teal })
hl("@function.builtin",              { fg = p.warm_teal, italic = true })
hl("@function.call",                 { fg = p.warm_teal })
hl("@function.macro",                { fg = p.warm_teal })
hl("@function.method",               { fg = p.warm_teal })
hl("@function.method.call",          { fg = p.warm_teal })
hl("@constructor",                   { fg = p.brass, bold = true })
hl("@operator",                      { fg = p.fg_subtle })

hl("@keyword",                       { fg = p.coral, italic = true })
hl("@keyword.coroutine",             { fg = p.coral, italic = true })
hl("@keyword.function",              { fg = p.coral, italic = true })
hl("@keyword.operator",              { fg = p.coral, italic = true })
hl("@keyword.import",                { fg = p.coral, italic = true })
hl("@keyword.type",                  { fg = p.coral, italic = true })
hl("@keyword.modifier",              { fg = p.coral, italic = true })
hl("@keyword.repeat",                { fg = p.coral, italic = true })
hl("@keyword.return",                { fg = p.coral, italic = true })
hl("@keyword.debug",                 { fg = p.coral, italic = true })
hl("@keyword.exception",             { fg = p.coral, italic = true })
hl("@keyword.conditional",           { fg = p.coral, italic = true })
hl("@keyword.conditional.ternary",   { fg = p.coral })
hl("@keyword.directive",             { fg = p.brass })
hl("@keyword.directive.define",      { fg = p.brass })

hl("@punctuation.delimiter",         { fg = p.fg_subtle })
hl("@punctuation.bracket",           { fg = p.fg_subtle })
hl("@punctuation.special",           { fg = p.rust })

hl("@comment",                       { fg = p.fg_dim, italic = true })
hl("@comment.documentation",         { fg = p.brass, italic = true })
hl("@comment.error",                 { fg = p.bg, bg = p.coral, bold = true })
hl("@comment.warning",               { fg = p.bg, bg = p.rust, bold = true })
hl("@comment.todo",                  { fg = p.bg, bg = p.brass, bold = true })
hl("@comment.note",                  { fg = p.bg, bg = p.teal, bold = true })

-- markup (markdown / docs)
hl("@markup",                        { fg = p.fg })
hl("@markup.strong",                 { fg = p.fg_bright, bold = true })
hl("@markup.italic",                 { fg = p.fg, italic = true })
hl("@markup.strikethrough",          { fg = p.fg_dim, strikethrough = true })
hl("@markup.underline",              { underline = true })
hl("@markup.heading",                { fg = p.brass, bold = true })
hl("@markup.heading.1",              { fg = p.accent, bold = true })
hl("@markup.heading.2",              { fg = p.brass, bold = true })
hl("@markup.heading.3",              { fg = p.green, bold = true })
hl("@markup.heading.4",              { fg = p.teal, bold = true })
hl("@markup.heading.5",              { fg = p.warm_teal, bold = true })
hl("@markup.heading.6",              { fg = p.fg_subtle, bold = true })
hl("@markup.quote",                  { fg = p.fg_dim, italic = true })
hl("@markup.math",                   { fg = p.brass })
hl("@markup.environment",            { fg = p.coral })
hl("@markup.link",                   { fg = p.teal, underline = true })
hl("@markup.link.label",             { fg = p.brass })
hl("@markup.link.url",               { fg = p.teal, underline = true })
hl("@markup.raw",                    { fg = p.green })
hl("@markup.raw.block",              { fg = p.green, bg = p.bg_dim })
hl("@markup.list",                   { fg = p.coral })
hl("@markup.list.checked",           { fg = p.green })
hl("@markup.list.unchecked",         { fg = p.fg_dim })

-- diff in treesitter (gitcommit, diff filetype)
hl("@diff.plus",                     { fg = p.green })
hl("@diff.minus",                    { fg = p.coral })
hl("@diff.delta",                    { fg = p.brass })

-- tags (HTML/JSX/XML)
hl("@tag",                           { fg = p.coral })
hl("@tag.attribute",                 { fg = p.brass })
hl("@tag.delimiter",                 { fg = p.fg_subtle })
hl("@tag.builtin",                   { fg = p.coral, italic = true })

-- =============================================================================
-- LSP semantic tokens
-- =============================================================================
hl("@lsp.type.class",                { fg = p.brass })
hl("@lsp.type.decorator",            { fg = p.rust })
hl("@lsp.type.enum",                 { fg = p.brass })
hl("@lsp.type.enumMember",           { fg = p.accent })
hl("@lsp.type.function",             { fg = p.warm_teal })
hl("@lsp.type.interface",            { fg = p.brass })
hl("@lsp.type.macro",                { fg = p.warm_teal })
hl("@lsp.type.method",               { fg = p.warm_teal })
hl("@lsp.type.namespace",            { fg = p.brass })
hl("@lsp.type.parameter",            { fg = p.fg_bright })
hl("@lsp.type.property",             { fg = p.fg })
hl("@lsp.type.struct",               { fg = p.brass })
hl("@lsp.type.type",                 { fg = p.brass })
hl("@lsp.type.typeParameter",        { fg = p.brass, italic = true })
hl("@lsp.type.variable",             { fg = p.fg })
hl("@lsp.type.string",               { fg = p.green })
hl("@lsp.type.number",               { fg = p.accent })
hl("@lsp.type.boolean",              { fg = p.accent })
hl("@lsp.type.keyword",              { fg = p.coral, italic = true })
hl("@lsp.type.comment",              { fg = p.fg_dim, italic = true })
hl("@lsp.type.operator",             { fg = p.fg_subtle })
hl("@lsp.type.modifier",             { fg = p.coral, italic = true })
hl("@lsp.mod.deprecated",            { strikethrough = true })
hl("@lsp.mod.readonly",              { italic = true })
hl("@lsp.typemod.variable.readonly", { fg = p.accent })

-- =============================================================================
-- diagnostics
-- =============================================================================
hl("DiagnosticError",                { fg = p.coral })
hl("DiagnosticWarn",                 { fg = p.rust })
hl("DiagnosticInfo",                 { fg = p.teal })
hl("DiagnosticHint",                 { fg = p.green })
hl("DiagnosticOk",                   { fg = p.green })

hl("DiagnosticVirtualTextError",     { fg = p.coral, bg = "#2a1818" })
hl("DiagnosticVirtualTextWarn",      { fg = p.rust, bg = "#2a2418" })
hl("DiagnosticVirtualTextInfo",      { fg = p.teal, bg = "#182520" })
hl("DiagnosticVirtualTextHint",      { fg = p.green, bg = "#1f2a18" })

hl("DiagnosticUnderlineError",       { sp = p.coral, undercurl = true })
hl("DiagnosticUnderlineWarn",        { sp = p.rust, undercurl = true })
hl("DiagnosticUnderlineInfo",        { sp = p.teal, undercurl = true })
hl("DiagnosticUnderlineHint",        { sp = p.green, undercurl = true })

hl("DiagnosticSignError",            { fg = p.coral })
hl("DiagnosticSignWarn",             { fg = p.rust })
hl("DiagnosticSignInfo",             { fg = p.teal })
hl("DiagnosticSignHint",             { fg = p.green })

hl("DiagnosticDeprecated",           { fg = p.fg_dim, strikethrough = true, sp = p.fg_dim })
hl("DiagnosticUnnecessary",          { fg = p.fg_dim })

-- LSP references
hl("LspReferenceText",               { bg = p.bg_dim })
hl("LspReferenceRead",               { bg = p.bg_dim })
hl("LspReferenceWrite",              { bg = p.bg_dim, underline = true })
hl("LspSignatureActiveParameter",    { fg = p.accent, bold = true })
hl("LspInlayHint",                   { fg = p.fg_faint, bg = p.bg_dim, italic = true })
hl("LspCodeLens",                    { fg = p.fg_dim, italic = true })

-- =============================================================================
-- gitsigns
-- =============================================================================
hl("GitSignsAdd",                    { fg = p.green })
hl("GitSignsChange",                 { fg = p.brass })
hl("GitSignsDelete",                 { fg = p.coral })
hl("GitSignsAddNr",                  { fg = p.green })
hl("GitSignsChangeNr",               { fg = p.brass })
hl("GitSignsDeleteNr",               { fg = p.coral })
hl("GitSignsAddLn",                  { bg = "#1f2a18" })
hl("GitSignsChangeLn",               { bg = "#2a2418" })
hl("GitSignsDeleteLn",               { bg = "#2a1818" })
hl("GitSignsCurrentLineBlame",       { fg = p.fg_faint, italic = true })

-- =============================================================================
-- telescope
-- =============================================================================
hl("TelescopeNormal",                { fg = p.fg, bg = p.bg_float })
hl("TelescopeBorder",                { fg = p.brass, bg = p.bg_float })
hl("TelescopePromptBorder",          { fg = p.brass, bg = p.bg_float })
hl("TelescopeResultsBorder",         { fg = p.brass, bg = p.bg_float })
hl("TelescopePreviewBorder",         { fg = p.brass, bg = p.bg_float })
hl("TelescopePromptNormal",          { fg = p.fg, bg = p.bg_float })
hl("TelescopePromptTitle",           { fg = p.bg, bg = p.accent, bold = true })
hl("TelescopeResultsTitle",          { fg = p.brass, bg = p.bg_float, bold = true })
hl("TelescopePreviewTitle",          { fg = p.brass, bg = p.bg_float, bold = true })
hl("TelescopePromptCounter",         { fg = p.fg_dim })
hl("TelescopePromptPrefix",          { fg = p.accent })
hl("TelescopeSelection",             { bg = p.sel, fg = p.fg_bright })
hl("TelescopeSelectionCaret",        { fg = p.accent, bg = p.sel })
hl("TelescopeMultiSelection",        { fg = p.coral })
hl("TelescopeMatching",              { fg = p.accent, bold = true })

-- =============================================================================
-- snacks (LazyVim default picker / dashboard / explorer)
-- =============================================================================
hl("SnacksPicker",                   { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerBorder",             { fg = p.brass, bg = p.bg_float })
hl("SnacksPickerTitle",              { fg = p.bg, bg = p.accent, bold = true })
hl("SnacksPickerInput",              { fg = p.fg_bright, bg = p.bg_float })
hl("SnacksPickerInputBorder",        { fg = p.brass, bg = p.bg_float })
hl("SnacksPickerList",               { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerListBorder",         { fg = p.brass, bg = p.bg_float })
hl("SnacksPickerPreview",            { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerPreviewBorder",      { fg = p.brass, bg = p.bg_float })
hl("SnacksPickerSelected",           { bg = p.sel, fg = p.fg_bright })
hl("SnacksPickerMatch",              { fg = p.accent, bold = true })
hl("SnacksPickerCursor",             { fg = p.accent, bold = true })
hl("SnacksDashboardHeader",          { fg = p.brass })
hl("SnacksDashboardFooter",          { fg = p.fg_dim, italic = true })
hl("SnacksDashboardSpecial",         { fg = p.accent })
hl("SnacksDashboardKey",             { fg = p.coral })
hl("SnacksDashboardDesc",            { fg = p.fg })
hl("SnacksDashboardIcon",            { fg = p.brass })
hl("SnacksNotifierInfo",             { fg = p.teal })
hl("SnacksNotifierWarn",             { fg = p.rust })
hl("SnacksNotifierError",            { fg = p.coral })
hl("SnacksNotifierDebug",            { fg = p.fg_dim })
hl("SnacksNotifierTrace",            { fg = p.fg_dim })
hl("SnacksNotifierIconInfo",         { fg = p.teal })
hl("SnacksNotifierIconWarn",         { fg = p.rust })
hl("SnacksNotifierIconError",        { fg = p.coral })
hl("SnacksNotifierBorderInfo",       { fg = p.teal })
hl("SnacksNotifierBorderWarn",       { fg = p.rust })
hl("SnacksNotifierBorderError",      { fg = p.coral })
hl("SnacksIndent",                   { fg = p.grey })
hl("SnacksIndentScope",              { fg = p.brass_dim })

-- =============================================================================
-- which-key
-- =============================================================================
hl("WhichKey",                       { fg = p.brass })
hl("WhichKeyGroup",                  { fg = p.brass })
hl("WhichKeyDesc",                   { fg = p.fg })
hl("WhichKeySeparator",              { fg = p.fg_dim })
hl("WhichKeyFloat",                  { bg = p.bg_float })
hl("WhichKeyBorder",                 { fg = p.brass, bg = p.bg_float })
hl("WhichKeyValue",                  { fg = p.fg_subtle })
hl("WhichKeyTitle",                  { fg = p.bg, bg = p.accent, bold = true })

-- =============================================================================
-- noice
-- =============================================================================
hl("NoiceCmdline",                   { fg = p.fg, bg = p.bg_float })
hl("NoiceCmdlineIcon",               { fg = p.accent })
hl("NoiceCmdlineIconCmdline",        { fg = p.accent })
hl("NoiceCmdlineIconSearch",         { fg = p.brass })
hl("NoiceCmdlinePopup",              { fg = p.fg, bg = p.bg_float })
hl("NoiceCmdlinePopupBorder",        { fg = p.brass })
hl("NoiceCmdlinePopupBorderCmdline", { fg = p.accent })
hl("NoiceCmdlinePopupBorderSearch",  { fg = p.brass })
hl("NoiceCmdlinePopupTitle",         { fg = p.brass, bold = true })
hl("NoiceCmdlinePrompt",             { fg = p.fg_subtle })
hl("NoiceCompletionItemKindDefault", { fg = p.brass })
hl("NoiceConfirm",                   { fg = p.fg, bg = p.bg_float })
hl("NoiceConfirmBorder",             { fg = p.brass })
hl("NoiceFormatProgressDone",        { fg = p.bg, bg = p.green })
hl("NoiceFormatProgressTodo",        { fg = p.fg_dim, bg = p.bg_dim })
hl("NoiceLspProgressClient",         { fg = p.brass })
hl("NoiceLspProgressTitle",          { fg = p.fg })
hl("NoiceLspProgressSpinner",        { fg = p.accent })
hl("NoiceMini",                      { fg = p.fg, bg = p.bg_dim })
hl("NoicePopup",                     { fg = p.fg, bg = p.bg_float })
hl("NoicePopupBorder",               { fg = p.brass })
hl("NoiceVirtualText",               { fg = p.fg_dim, italic = true })

-- =============================================================================
-- notify
-- =============================================================================
hl("NotifyINFOBorder",               { fg = p.teal })
hl("NotifyWARNBorder",               { fg = p.rust })
hl("NotifyERRORBorder",              { fg = p.coral })
hl("NotifyDEBUGBorder",              { fg = p.fg_dim })
hl("NotifyTRACEBorder",              { fg = p.fg_dim })
hl("NotifyINFOIcon",                 { fg = p.teal })
hl("NotifyWARNIcon",                 { fg = p.rust })
hl("NotifyERRORIcon",                { fg = p.coral })
hl("NotifyDEBUGIcon",                { fg = p.fg_dim })
hl("NotifyTRACEIcon",                { fg = p.fg_dim })
hl("NotifyINFOTitle",                { fg = p.teal, bold = true })
hl("NotifyWARNTitle",                { fg = p.rust, bold = true })
hl("NotifyERRORTitle",               { fg = p.coral, bold = true })
hl("NotifyDEBUGTitle",               { fg = p.fg_dim, bold = true })
hl("NotifyTRACETitle",               { fg = p.fg_dim, bold = true })
hl("NotifyINFOBody",                 { fg = p.fg })
hl("NotifyWARNBody",                 { fg = p.fg })
hl("NotifyERRORBody",                { fg = p.fg })
hl("NotifyDEBUGBody",                { fg = p.fg })
hl("NotifyTRACEBody",                { fg = p.fg })

-- =============================================================================
-- neo-tree
-- =============================================================================
hl("NeoTreeNormal",                  { fg = p.fg, bg = p.bg })
hl("NeoTreeNormalNC",                { fg = p.fg, bg = p.bg })
hl("NeoTreeFloatBorder",             { fg = p.brass, bg = p.bg_float })
hl("NeoTreeFloatTitle",              { fg = p.brass, bg = p.bg_float, bold = true })
hl("NeoTreeRootName",                { fg = p.accent, bold = true })
hl("NeoTreeDirectoryName",           { fg = p.fg })
hl("NeoTreeDirectoryIcon",           { fg = p.brass })
hl("NeoTreeFileName",                { fg = p.fg })
hl("NeoTreeFileIcon",                { fg = p.brass })
hl("NeoTreeIndentMarker",            { fg = p.grey })
hl("NeoTreeExpander",                { fg = p.fg_dim })
hl("NeoTreeGitModified",             { fg = p.brass })
hl("NeoTreeGitAdded",                { fg = p.green })
hl("NeoTreeGitDeleted",              { fg = p.coral })
hl("NeoTreeGitRenamed",              { fg = p.brass })
hl("NeoTreeGitConflict",             { fg = p.coral })
hl("NeoTreeGitIgnored",              { fg = p.fg_faint })
hl("NeoTreeGitUntracked",            { fg = p.fg_dim, italic = true })
hl("NeoTreeGitStaged",               { fg = p.green })
hl("NeoTreeFileNameOpened",          { fg = p.accent })
hl("NeoTreeDimText",                 { fg = p.fg_dim })

-- =============================================================================
-- blink.cmp (LazyVim default completion)
-- =============================================================================
hl("BlinkCmpMenu",                   { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpMenuBorder",             { fg = p.brass, bg = p.bg_float })
hl("BlinkCmpMenuSelection",          { fg = p.bg, bg = p.accent, bold = true })
hl("BlinkCmpDoc",                    { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpDocBorder",              { fg = p.brass, bg = p.bg_float })
hl("BlinkCmpSignatureHelp",          { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpSignatureHelpBorder",    { fg = p.brass, bg = p.bg_float })
hl("BlinkCmpSignatureHelpActiveParameter", { fg = p.accent, bold = true })
hl("BlinkCmpLabel",                  { fg = p.fg })
hl("BlinkCmpLabelMatch",             { fg = p.accent, bold = true })
hl("BlinkCmpLabelDeprecated",        { fg = p.fg_dim, strikethrough = true })
hl("BlinkCmpLabelDescription",       { fg = p.fg_subtle })
hl("BlinkCmpLabelDetail",            { fg = p.fg_dim })
hl("BlinkCmpKind",                   { fg = p.brass })
hl("BlinkCmpKindClass",              { fg = p.brass })
hl("BlinkCmpKindFunction",           { fg = p.brass })
hl("BlinkCmpKindMethod",             { fg = p.brass })
hl("BlinkCmpKindKeyword",            { fg = p.coral })
hl("BlinkCmpKindSnippet",            { fg = p.green })
hl("BlinkCmpKindVariable",           { fg = p.fg })
hl("BlinkCmpKindText",               { fg = p.fg_subtle })
hl("BlinkCmpSource",                 { fg = p.fg_dim })

-- =============================================================================
-- mini.indentscope / indent-blankline
-- =============================================================================
hl("MiniIndentscopeSymbol",          { fg = p.brass_dim })
hl("MiniIndentscopePrefix",          { nocombine = true })
hl("IblIndent",                      { fg = p.grey, nocombine = true })
hl("IblWhitespace",                  { fg = p.grey, nocombine = true })
hl("IblScope",                       { fg = p.brass_dim, nocombine = true })

-- =============================================================================
-- markdown / render-markdown / treesitter-context
-- =============================================================================
hl("@markup.heading.1.markdown",     { fg = p.accent, bold = true })
hl("@markup.heading.2.markdown",     { fg = p.brass, bold = true })
hl("@markup.heading.3.markdown",     { fg = p.green, bold = true })
hl("@markup.heading.4.markdown",     { fg = p.teal, bold = true })
hl("@markup.heading.5.markdown",     { fg = p.warm_teal, bold = true })
hl("@markup.heading.6.markdown",     { fg = p.fg_subtle, bold = true })
hl("RenderMarkdownH1Bg",             { bg = "#2a1f10" })
hl("RenderMarkdownH2Bg",             { bg = "#252010" })
hl("RenderMarkdownH3Bg",             { bg = "#1f2210" })
hl("RenderMarkdownH4Bg",             { bg = "#15201f" })
hl("RenderMarkdownH5Bg",             { bg = "#15201f" })
hl("RenderMarkdownH6Bg",             { bg = "#1a1a16" })
hl("RenderMarkdownCode",             { bg = p.bg_dim })
hl("TreesitterContext",              { bg = p.bg_dim })
hl("TreesitterContextLineNumber",    { fg = p.fg_dim, bg = p.bg_dim })

-- =============================================================================
-- terminal ANSI (16-color) — match ghostty palette
-- =============================================================================
vim.g.terminal_color_0  = "#0e0f0a"
vim.g.terminal_color_1  = "#b25839"
vim.g.terminal_color_2  = "#8a9550"
vim.g.terminal_color_3  = "#b89460"
vim.g.terminal_color_4  = "#5f7d80"
vim.g.terminal_color_5  = "#a06880"
vim.g.terminal_color_6  = "#5fa080"
vim.g.terminal_color_7  = "#b09767"
vim.g.terminal_color_8  = "#3a342a"
vim.g.terminal_color_9  = "#cc6638"
vim.g.terminal_color_10 = "#b8c060"
vim.g.terminal_color_11 = "#c89860"
vim.g.terminal_color_12 = "#7ba898"
vim.g.terminal_color_13 = "#cc8c9c"
vim.g.terminal_color_14 = "#7ec8b0"
vim.g.terminal_color_15 = "#ffe9b3"
