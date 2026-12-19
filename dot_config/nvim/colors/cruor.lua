-- cruor — brutalist dystopia colorscheme
-- standalone: no plugin dependency. Loaded by `:colorscheme cruor` or LazyVim opts.
--
-- philosophy:
--   - bone newsprint fg on pure-ink bg, calm but never warm
--   - tiered red: oxblood (base) → rust-bleed (transitional) → warning red (spotlight)
--   - cool channel is steel-cyan only — surveillance-camera tint, never sky-blue
--   - greens/yellows desaturated to dead chrome / dim laboratory glass
--   - errors get warning red — brand discipline: the comic's KILLS red is the catastrophe
--
-- to revert: `:colorscheme tokyonight-night` (or whatever you had before)

if vim.g.colors_name then vim.cmd("hi clear") end
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.g.colors_name = "cruor"
vim.o.termguicolors = true
vim.o.background = "dark"

local p = {
  -- backgrounds
  bg            = "#0a0a0a", -- pure ink
  bg_float      = "#141414", -- popups, telescope, cmdline
  bg_dim        = "#121212", -- cursorline (very subtle)
  bg_panel      = "#181818", -- lualine, tabline, statusline
  bg_visual     = "#3a0e10", -- deep oxblood selection
  -- foregrounds
  fg            = "#d4ccc0", -- bone newsprint body
  fg_bright     = "#f0e8dc", -- headline bone
  fg_subtle     = "#a8a098", -- between fg and dim
  fg_dim        = "#6a6664", -- comments, hex small print
  fg_faint      = "#3a3838", -- separators, ignored
  -- accents (red tier)
  accent        = "#cc1f2a", -- spotlight warning red
  oxblood       = "#7a1820", -- base red — keywords, deletions
  rust          = "#a83820", -- rust-bleed — types, ambient emphasis
  -- cools (single channel — surveillance steel)
  steel         = "#5a7080", -- info, dim cool
  steel_bright  = "#7a90a0", -- functions, brighter cool
  ash_blue      = "#3a4a5a", -- vestigial
  -- desaturated near-neutrals
  green         = "#585c60", -- dead chrome (additions, ok)
  green_bright  = "#787c80",
  olive         = "#5a5640", -- dim warm-grey tan — modifications
  olive_bright  = "#7c7858", -- strings, aged paper / faded khaki
  -- bruise (the bruise of violence undertone)
  bruise        = "#6a3a4a",
  bruise_bright = "#8a4a5a", -- numbers, constants, special chars
  -- structure
  grey          = "#3a3838", -- ash structural
  grey_bright   = "#5a5854",
  sel           = "#3a0e10", -- = bg_visual
  none          = "NONE",
}

local hl = function(g, o) vim.api.nvim_set_hl(0, g, o) end

-- =============================================================================
-- core editor
-- =============================================================================
hl("Normal",          { fg = p.fg, bg = p.bg })
hl("NormalNC",        { fg = p.fg, bg = p.bg })
hl("NormalFloat",     { fg = p.fg, bg = p.bg_float })
hl("FloatBorder",     { fg = p.rust, bg = p.bg_float })
hl("FloatTitle",      { fg = p.rust, bg = p.bg_float, bold = true })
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
hl("Directory",       { fg = p.rust, bold = true })
hl("Title",           { fg = p.rust, bold = true })
hl("Question",        { fg = p.green_bright })
hl("MoreMsg",         { fg = p.green_bright })
hl("ModeMsg",         { fg = p.fg_bright, bold = true })
hl("WarningMsg",      { fg = p.rust })
hl("ErrorMsg",        { fg = p.accent })
hl("Error",           { fg = p.accent })
hl("Todo",            { fg = p.bg, bg = p.rust, bold = true })

-- selection / search
hl("Visual",          { bg = p.sel })
hl("VisualNOS",       { bg = p.sel })
hl("Search",          { fg = p.bg, bg = p.rust })
hl("IncSearch",       { fg = p.bg, bg = p.accent, bold = true })
hl("CurSearch",       { fg = p.bg, bg = p.accent, bold = true })
hl("Substitute",      { fg = p.bg, bg = p.accent })

-- statusline / tabline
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
hl("PmenuKind",       { fg = p.rust, bg = p.bg_dim })
hl("PmenuKindSel",    { fg = p.bg, bg = p.accent, bold = true })
hl("PmenuExtra",      { fg = p.fg_dim, bg = p.bg_dim })
hl("PmenuExtraSel",   { fg = p.bg, bg = p.accent, bold = true })

-- spell
hl("SpellBad",        { sp = p.accent, undercurl = true })
hl("SpellCap",        { sp = p.rust, undercurl = true })
hl("SpellLocal",      { sp = p.steel_bright, undercurl = true })
hl("SpellRare",       { sp = p.bruise_bright, undercurl = true })

-- diff
hl("DiffAdd",         { bg = "#0c140e" })
hl("DiffChange",      { bg = "#10100a" })
hl("DiffDelete",      { fg = p.accent, bg = "#1a0a0c" })
hl("DiffText",        { bg = p.sel, bold = true })

-- =============================================================================
-- legacy syntax groups (used by non-treesitter buffers)
-- =============================================================================
hl("Comment",         { fg = p.fg_dim, italic = true })
hl("Constant",        { fg = p.bruise_bright })
hl("String",          { fg = p.olive_bright })
hl("Character",       { fg = p.olive_bright })
hl("Number",          { fg = p.bruise_bright })
hl("Boolean",         { fg = p.bruise_bright })
hl("Float",           { fg = p.bruise_bright })
hl("Identifier",      { fg = p.fg })
hl("Function",        { fg = p.steel_bright })
hl("Statement",       { fg = p.oxblood })
hl("Conditional",     { fg = p.oxblood, italic = true })
hl("Repeat",          { fg = p.oxblood, italic = true })
hl("Label",           { fg = p.oxblood })
hl("Operator",        { fg = p.fg_subtle })
hl("Keyword",         { fg = p.oxblood, italic = true })
hl("Exception",       { fg = p.oxblood, italic = true })
hl("PreProc",         { fg = p.rust })
hl("Include",         { fg = p.oxblood, italic = true })
hl("Define",          { fg = p.oxblood, italic = true })
hl("Macro",           { fg = p.rust })
hl("PreCondit",       { fg = p.oxblood, italic = true })
hl("Type",            { fg = p.rust })
hl("StorageClass",    { fg = p.oxblood, italic = true })
hl("Structure",       { fg = p.rust })
hl("Typedef",         { fg = p.rust })
hl("Special",         { fg = p.rust })
hl("SpecialChar",     { fg = p.rust })
hl("Tag",             { fg = p.rust })
hl("Delimiter",       { fg = p.fg_subtle })
hl("SpecialComment",  { fg = p.rust, italic = true })
hl("Debug",           { fg = p.oxblood })
hl("Underlined",      { underline = true })
hl("Bold",            { bold = true })
hl("Italic",          { italic = true })

-- =============================================================================
-- treesitter
-- =============================================================================
hl("@variable",                      { fg = p.fg })
hl("@variable.builtin",              { fg = p.oxblood, italic = true })
hl("@variable.parameter",            { fg = p.fg_bright })
hl("@variable.member",               { fg = p.fg })
hl("@constant",                      { fg = p.bruise_bright })
hl("@constant.builtin",              { fg = p.bruise_bright, italic = true })
hl("@constant.macro",                { fg = p.rust })
hl("@module",                        { fg = p.rust })
hl("@module.builtin",                { fg = p.rust, italic = true })
hl("@label",                         { fg = p.oxblood })

hl("@string",                        { fg = p.olive_bright })
hl("@string.documentation",          { fg = p.fg_subtle, italic = true })
hl("@string.regexp",                 { fg = p.rust })
hl("@string.escape",                 { fg = p.rust })
hl("@string.special",                { fg = p.rust })
hl("@string.special.symbol",         { fg = p.rust })
hl("@string.special.path",           { fg = p.steel_bright, underline = true })
hl("@string.special.url",            { fg = p.steel_bright, underline = true })

hl("@character",                     { fg = p.olive_bright })
hl("@character.special",             { fg = p.rust })

hl("@boolean",                       { fg = p.bruise_bright })
hl("@number",                        { fg = p.bruise_bright })
hl("@number.float",                  { fg = p.bruise_bright })

hl("@type",                          { fg = p.rust })
hl("@type.builtin",                  { fg = p.rust, italic = true })
hl("@type.definition",               { fg = p.rust })
hl("@type.qualifier",                { fg = p.oxblood, italic = true })

hl("@attribute",                     { fg = p.rust })
hl("@property",                      { fg = p.fg })
hl("@field",                         { fg = p.fg })

hl("@function",                      { fg = p.steel_bright })
hl("@function.builtin",              { fg = p.steel_bright, italic = true })
hl("@function.call",                 { fg = p.steel_bright })
hl("@function.macro",                { fg = p.steel_bright })
hl("@function.method",               { fg = p.steel_bright })
hl("@function.method.call",          { fg = p.steel_bright })
hl("@constructor",                   { fg = p.rust, bold = true })
hl("@operator",                      { fg = p.fg_subtle })

hl("@keyword",                       { fg = p.oxblood, italic = true })
hl("@keyword.coroutine",             { fg = p.oxblood, italic = true })
hl("@keyword.function",              { fg = p.oxblood, italic = true })
hl("@keyword.operator",              { fg = p.oxblood, italic = true })
hl("@keyword.import",                { fg = p.oxblood, italic = true })
hl("@keyword.type",                  { fg = p.oxblood, italic = true })
hl("@keyword.modifier",              { fg = p.oxblood, italic = true })
hl("@keyword.repeat",                { fg = p.oxblood, italic = true })
hl("@keyword.return",                { fg = p.oxblood, italic = true })
hl("@keyword.debug",                 { fg = p.oxblood, italic = true })
hl("@keyword.exception",             { fg = p.oxblood, italic = true })
hl("@keyword.conditional",           { fg = p.oxblood, italic = true })
hl("@keyword.conditional.ternary",   { fg = p.oxblood })
hl("@keyword.directive",             { fg = p.rust })
hl("@keyword.directive.define",      { fg = p.rust })

hl("@punctuation.delimiter",         { fg = p.fg_subtle })
hl("@punctuation.bracket",           { fg = p.fg_subtle })
hl("@punctuation.special",           { fg = p.rust })

hl("@comment",                       { fg = p.fg_dim, italic = true })
hl("@comment.documentation",         { fg = p.fg_subtle, italic = true })
hl("@comment.error",                 { fg = p.bg, bg = p.accent, bold = true })
hl("@comment.warning",               { fg = p.bg, bg = p.rust, bold = true })
hl("@comment.todo",                  { fg = p.bg, bg = p.rust, bold = true })
hl("@comment.note",                  { fg = p.bg, bg = p.steel_bright, bold = true })

-- markup (markdown / docs)
hl("@markup",                        { fg = p.fg })
hl("@markup.strong",                 { fg = p.fg_bright, bold = true })
hl("@markup.italic",                 { fg = p.fg, italic = true })
hl("@markup.strikethrough",          { fg = p.fg_dim, strikethrough = true })
hl("@markup.underline",              { underline = true })
hl("@markup.heading",                { fg = p.rust, bold = true })
hl("@markup.heading.1",              { fg = p.accent, bold = true })
hl("@markup.heading.2",              { fg = p.rust, bold = true })
hl("@markup.heading.3",              { fg = p.oxblood, bold = true })
hl("@markup.heading.4",              { fg = p.olive_bright, bold = true })
hl("@markup.heading.5",              { fg = p.steel_bright, bold = true })
hl("@markup.heading.6",              { fg = p.fg_subtle, bold = true })
hl("@markup.quote",                  { fg = p.fg_dim, italic = true })
hl("@markup.math",                   { fg = p.rust })
hl("@markup.environment",            { fg = p.oxblood })
hl("@markup.link",                   { fg = p.steel_bright, underline = true })
hl("@markup.link.label",             { fg = p.rust })
hl("@markup.link.url",               { fg = p.steel_bright, underline = true })
hl("@markup.raw",                    { fg = p.olive_bright })
hl("@markup.raw.block",              { fg = p.olive_bright, bg = p.bg_dim })
hl("@markup.list",                   { fg = p.oxblood })
hl("@markup.list.checked",           { fg = p.green_bright })
hl("@markup.list.unchecked",         { fg = p.fg_dim })

-- diff in treesitter (gitcommit, diff filetype)
hl("@diff.plus",                     { fg = p.green_bright })
hl("@diff.minus",                    { fg = p.accent })
hl("@diff.delta",                    { fg = p.rust })

-- tags (HTML/JSX/XML)
hl("@tag",                           { fg = p.oxblood })
hl("@tag.attribute",                 { fg = p.rust })
hl("@tag.delimiter",                 { fg = p.fg_subtle })
hl("@tag.builtin",                   { fg = p.oxblood, italic = true })

-- =============================================================================
-- LSP semantic tokens
-- =============================================================================
hl("@lsp.type.class",                { fg = p.rust })
hl("@lsp.type.decorator",            { fg = p.rust })
hl("@lsp.type.enum",                 { fg = p.rust })
hl("@lsp.type.enumMember",           { fg = p.bruise_bright })
hl("@lsp.type.function",             { fg = p.steel_bright })
hl("@lsp.type.interface",            { fg = p.rust })
hl("@lsp.type.macro",                { fg = p.steel_bright })
hl("@lsp.type.method",               { fg = p.steel_bright })
hl("@lsp.type.namespace",            { fg = p.rust })
hl("@lsp.type.parameter",            { fg = p.fg_bright })
hl("@lsp.type.property",             { fg = p.fg })
hl("@lsp.type.struct",               { fg = p.rust })
hl("@lsp.type.type",                 { fg = p.rust })
hl("@lsp.type.typeParameter",        { fg = p.rust, italic = true })
hl("@lsp.type.variable",             { fg = p.fg })
hl("@lsp.type.string",               { fg = p.olive_bright })
hl("@lsp.type.number",               { fg = p.bruise_bright })
hl("@lsp.type.boolean",              { fg = p.bruise_bright })
hl("@lsp.type.keyword",              { fg = p.oxblood, italic = true })
hl("@lsp.type.comment",              { fg = p.fg_dim, italic = true })
hl("@lsp.type.operator",             { fg = p.fg_subtle })
hl("@lsp.type.modifier",             { fg = p.oxblood, italic = true })
hl("@lsp.mod.deprecated",            { strikethrough = true })
hl("@lsp.mod.readonly",              { italic = true })
hl("@lsp.typemod.variable.readonly", { fg = p.bruise_bright })

-- =============================================================================
-- diagnostics
-- =============================================================================
hl("DiagnosticError",                { fg = p.accent })
hl("DiagnosticWarn",                 { fg = p.rust })
hl("DiagnosticInfo",                 { fg = p.steel })
hl("DiagnosticHint",                 { fg = p.green_bright })
hl("DiagnosticOk",                   { fg = p.green_bright })

hl("DiagnosticVirtualTextError",     { fg = p.accent, bg = "#1a0a0a" })
hl("DiagnosticVirtualTextWarn",      { fg = p.rust, bg = "#180c0a" })
hl("DiagnosticVirtualTextInfo",      { fg = p.steel, bg = "#0a1014" })
hl("DiagnosticVirtualTextHint",      { fg = p.green_bright, bg = "#0e1010" })

hl("DiagnosticUnderlineError",       { sp = p.accent, undercurl = true })
hl("DiagnosticUnderlineWarn",        { sp = p.rust, undercurl = true })
hl("DiagnosticUnderlineInfo",        { sp = p.steel, undercurl = true })
hl("DiagnosticUnderlineHint",        { sp = p.green_bright, undercurl = true })

hl("DiagnosticSignError",            { fg = p.accent })
hl("DiagnosticSignWarn",             { fg = p.rust })
hl("DiagnosticSignInfo",             { fg = p.steel })
hl("DiagnosticSignHint",             { fg = p.green_bright })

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
hl("GitSignsAdd",                    { fg = p.green_bright })
hl("GitSignsChange",                 { fg = p.rust })
hl("GitSignsDelete",                 { fg = p.accent })
hl("GitSignsAddNr",                  { fg = p.green_bright })
hl("GitSignsChangeNr",               { fg = p.rust })
hl("GitSignsDeleteNr",               { fg = p.accent })
hl("GitSignsAddLn",                  { bg = "#0c140e" })
hl("GitSignsChangeLn",               { bg = "#10100a" })
hl("GitSignsDeleteLn",               { bg = "#1a0a0c" })
hl("GitSignsCurrentLineBlame",       { fg = p.fg_faint, italic = true })

-- =============================================================================
-- telescope
-- =============================================================================
hl("TelescopeNormal",                { fg = p.fg, bg = p.bg_float })
hl("TelescopeBorder",                { fg = p.rust, bg = p.bg_float })
hl("TelescopePromptBorder",          { fg = p.rust, bg = p.bg_float })
hl("TelescopeResultsBorder",         { fg = p.rust, bg = p.bg_float })
hl("TelescopePreviewBorder",         { fg = p.rust, bg = p.bg_float })
hl("TelescopePromptNormal",          { fg = p.fg, bg = p.bg_float })
hl("TelescopePromptTitle",           { fg = p.bg, bg = p.accent, bold = true })
hl("TelescopeResultsTitle",          { fg = p.rust, bg = p.bg_float, bold = true })
hl("TelescopePreviewTitle",          { fg = p.rust, bg = p.bg_float, bold = true })
hl("TelescopePromptCounter",         { fg = p.fg_dim })
hl("TelescopePromptPrefix",          { fg = p.accent })
hl("TelescopeSelection",             { bg = p.sel, fg = p.fg_bright })
hl("TelescopeSelectionCaret",        { fg = p.accent, bg = p.sel })
hl("TelescopeMultiSelection",        { fg = p.oxblood })
hl("TelescopeMatching",              { fg = p.accent, bold = true })

-- =============================================================================
-- snacks (LazyVim default picker / dashboard / explorer)
-- =============================================================================
hl("SnacksPicker",                   { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerBorder",             { fg = p.rust, bg = p.bg_float })
hl("SnacksPickerTitle",              { fg = p.bg, bg = p.accent, bold = true })
hl("SnacksPickerInput",              { fg = p.fg_bright, bg = p.bg_float })
hl("SnacksPickerInputBorder",        { fg = p.rust, bg = p.bg_float })
hl("SnacksPickerList",               { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerListBorder",         { fg = p.rust, bg = p.bg_float })
hl("SnacksPickerPreview",            { fg = p.fg, bg = p.bg_float })
hl("SnacksPickerPreviewBorder",      { fg = p.rust, bg = p.bg_float })
hl("SnacksPickerSelected",           { bg = p.sel, fg = p.fg_bright })
hl("SnacksPickerMatch",              { fg = p.accent, bold = true })
hl("SnacksPickerCursor",             { fg = p.accent, bold = true })
hl("SnacksDashboardHeader",          { fg = p.rust })
hl("SnacksDashboardFooter",          { fg = p.fg_dim, italic = true })
hl("SnacksDashboardSpecial",         { fg = p.accent })
hl("SnacksDashboardKey",             { fg = p.oxblood })
hl("SnacksDashboardDesc",            { fg = p.fg })
hl("SnacksDashboardIcon",            { fg = p.rust })
hl("SnacksNotifierInfo",             { fg = p.steel })
hl("SnacksNotifierWarn",             { fg = p.rust })
hl("SnacksNotifierError",            { fg = p.accent })
hl("SnacksNotifierDebug",            { fg = p.fg_dim })
hl("SnacksNotifierTrace",            { fg = p.fg_dim })
hl("SnacksNotifierIconInfo",         { fg = p.steel })
hl("SnacksNotifierIconWarn",         { fg = p.rust })
hl("SnacksNotifierIconError",        { fg = p.accent })
hl("SnacksNotifierBorderInfo",       { fg = p.steel })
hl("SnacksNotifierBorderWarn",       { fg = p.rust })
hl("SnacksNotifierBorderError",      { fg = p.accent })
hl("SnacksIndent",                   { fg = p.grey })
hl("SnacksIndentScope",              { fg = p.oxblood })

-- =============================================================================
-- which-key
-- =============================================================================
hl("WhichKey",                       { fg = p.rust })
hl("WhichKeyGroup",                  { fg = p.rust })
hl("WhichKeyDesc",                   { fg = p.fg })
hl("WhichKeySeparator",              { fg = p.fg_dim })
hl("WhichKeyFloat",                  { bg = p.bg_float })
hl("WhichKeyBorder",                 { fg = p.rust, bg = p.bg_float })
hl("WhichKeyValue",                  { fg = p.fg_subtle })
hl("WhichKeyTitle",                  { fg = p.bg, bg = p.accent, bold = true })

-- =============================================================================
-- noice
-- =============================================================================
hl("NoiceCmdline",                   { fg = p.fg, bg = p.bg_float })
hl("NoiceCmdlineIcon",               { fg = p.accent })
hl("NoiceCmdlineIconCmdline",        { fg = p.accent })
hl("NoiceCmdlineIconSearch",         { fg = p.rust })
hl("NoiceCmdlinePopup",              { fg = p.fg, bg = p.bg_float })
hl("NoiceCmdlinePopupBorder",        { fg = p.rust })
hl("NoiceCmdlinePopupBorderCmdline", { fg = p.accent })
hl("NoiceCmdlinePopupBorderSearch",  { fg = p.rust })
hl("NoiceCmdlinePopupTitle",         { fg = p.rust, bold = true })
hl("NoiceCmdlinePrompt",             { fg = p.fg_subtle })
hl("NoiceCompletionItemKindDefault", { fg = p.rust })
hl("NoiceConfirm",                   { fg = p.fg, bg = p.bg_float })
hl("NoiceConfirmBorder",             { fg = p.rust })
hl("NoiceFormatProgressDone",        { fg = p.bg, bg = p.green_bright })
hl("NoiceFormatProgressTodo",        { fg = p.fg_dim, bg = p.bg_dim })
hl("NoiceLspProgressClient",         { fg = p.rust })
hl("NoiceLspProgressTitle",          { fg = p.fg })
hl("NoiceLspProgressSpinner",        { fg = p.accent })
hl("NoiceMini",                      { fg = p.fg, bg = p.bg_dim })
hl("NoicePopup",                     { fg = p.fg, bg = p.bg_float })
hl("NoicePopupBorder",               { fg = p.rust })
hl("NoiceVirtualText",               { fg = p.fg_dim, italic = true })

-- =============================================================================
-- notify
-- =============================================================================
hl("NotifyINFOBorder",               { fg = p.steel })
hl("NotifyWARNBorder",               { fg = p.rust })
hl("NotifyERRORBorder",              { fg = p.accent })
hl("NotifyDEBUGBorder",              { fg = p.fg_dim })
hl("NotifyTRACEBorder",              { fg = p.fg_dim })
hl("NotifyINFOIcon",                 { fg = p.steel })
hl("NotifyWARNIcon",                 { fg = p.rust })
hl("NotifyERRORIcon",                { fg = p.accent })
hl("NotifyDEBUGIcon",                { fg = p.fg_dim })
hl("NotifyTRACEIcon",                { fg = p.fg_dim })
hl("NotifyINFOTitle",                { fg = p.steel, bold = true })
hl("NotifyWARNTitle",                { fg = p.rust, bold = true })
hl("NotifyERRORTitle",               { fg = p.accent, bold = true })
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
hl("NeoTreeFloatBorder",             { fg = p.rust, bg = p.bg_float })
hl("NeoTreeFloatTitle",              { fg = p.rust, bg = p.bg_float, bold = true })
hl("NeoTreeRootName",                { fg = p.accent, bold = true })
hl("NeoTreeDirectoryName",           { fg = p.fg })
hl("NeoTreeDirectoryIcon",           { fg = p.rust })
hl("NeoTreeFileName",                { fg = p.fg })
hl("NeoTreeFileIcon",                { fg = p.rust })
hl("NeoTreeIndentMarker",            { fg = p.grey })
hl("NeoTreeExpander",                { fg = p.fg_dim })
hl("NeoTreeGitModified",             { fg = p.rust })
hl("NeoTreeGitAdded",                { fg = p.green_bright })
hl("NeoTreeGitDeleted",              { fg = p.accent })
hl("NeoTreeGitRenamed",              { fg = p.rust })
hl("NeoTreeGitConflict",             { fg = p.accent })
hl("NeoTreeGitIgnored",              { fg = p.fg_faint })
hl("NeoTreeGitUntracked",            { fg = p.fg_dim, italic = true })
hl("NeoTreeGitStaged",               { fg = p.green_bright })
hl("NeoTreeFileNameOpened",          { fg = p.accent })
hl("NeoTreeDimText",                 { fg = p.fg_dim })

-- =============================================================================
-- blink.cmp (LazyVim default completion)
-- =============================================================================
hl("BlinkCmpMenu",                   { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpMenuBorder",             { fg = p.rust, bg = p.bg_float })
hl("BlinkCmpMenuSelection",          { fg = p.bg, bg = p.accent, bold = true })
hl("BlinkCmpDoc",                    { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpDocBorder",              { fg = p.rust, bg = p.bg_float })
hl("BlinkCmpSignatureHelp",          { fg = p.fg, bg = p.bg_float })
hl("BlinkCmpSignatureHelpBorder",    { fg = p.rust, bg = p.bg_float })
hl("BlinkCmpSignatureHelpActiveParameter", { fg = p.accent, bold = true })
hl("BlinkCmpLabel",                  { fg = p.fg })
hl("BlinkCmpLabelMatch",             { fg = p.accent, bold = true })
hl("BlinkCmpLabelDeprecated",        { fg = p.fg_dim, strikethrough = true })
hl("BlinkCmpLabelDescription",       { fg = p.fg_subtle })
hl("BlinkCmpLabelDetail",            { fg = p.fg_dim })
hl("BlinkCmpKind",                   { fg = p.rust })
hl("BlinkCmpKindClass",              { fg = p.rust })
hl("BlinkCmpKindFunction",           { fg = p.steel_bright })
hl("BlinkCmpKindMethod",             { fg = p.steel_bright })
hl("BlinkCmpKindKeyword",            { fg = p.oxblood })
hl("BlinkCmpKindSnippet",            { fg = p.olive_bright })
hl("BlinkCmpKindVariable",           { fg = p.fg })
hl("BlinkCmpKindText",               { fg = p.fg_subtle })
hl("BlinkCmpSource",                 { fg = p.fg_dim })

-- =============================================================================
-- mini.indentscope / indent-blankline
-- =============================================================================
hl("MiniIndentscopeSymbol",          { fg = p.oxblood })
hl("MiniIndentscopePrefix",          { nocombine = true })
hl("IblIndent",                      { fg = p.grey, nocombine = true })
hl("IblWhitespace",                  { fg = p.grey, nocombine = true })
hl("IblScope",                       { fg = p.oxblood, nocombine = true })

-- =============================================================================
-- markdown / render-markdown / treesitter-context
-- =============================================================================
hl("@markup.heading.1.markdown",     { fg = p.accent, bold = true })
hl("@markup.heading.2.markdown",     { fg = p.rust, bold = true })
hl("@markup.heading.3.markdown",     { fg = p.oxblood, bold = true })
hl("@markup.heading.4.markdown",     { fg = p.olive_bright, bold = true })
hl("@markup.heading.5.markdown",     { fg = p.steel_bright, bold = true })
hl("@markup.heading.6.markdown",     { fg = p.fg_subtle, bold = true })
hl("RenderMarkdownH1Bg",             { bg = "#1a0a0c" })
hl("RenderMarkdownH2Bg",             { bg = "#160c0c" })
hl("RenderMarkdownH3Bg",             { bg = "#100c0c" })
hl("RenderMarkdownH4Bg",             { bg = "#0e1008" })
hl("RenderMarkdownH5Bg",             { bg = "#0a1014" })
hl("RenderMarkdownH6Bg",             { bg = "#0e0e0c" })
hl("RenderMarkdownCode",             { bg = p.bg_dim })
hl("TreesitterContext",              { bg = p.bg_dim })
hl("TreesitterContextLineNumber",    { fg = p.fg_dim, bg = p.bg_dim })

-- =============================================================================
-- terminal ANSI (16-color) — match ghostty palette
-- =============================================================================
vim.g.terminal_color_0  = "#0a0a0a"
vim.g.terminal_color_1  = "#7a1820"
vim.g.terminal_color_2  = "#585c60"
vim.g.terminal_color_3  = "#5a5640"
vim.g.terminal_color_4  = "#3a4a5a"
vim.g.terminal_color_5  = "#6a3a4a"
vim.g.terminal_color_6  = "#5a7080"
vim.g.terminal_color_7  = "#d4ccc0"
vim.g.terminal_color_8  = "#3a3838"
vim.g.terminal_color_9  = "#cc1f2a"
vim.g.terminal_color_10 = "#787c80"
vim.g.terminal_color_11 = "#7c7858"
vim.g.terminal_color_12 = "#5a6a7a"
vim.g.terminal_color_13 = "#8a4a5a"
vim.g.terminal_color_14 = "#7a90a0"
vim.g.terminal_color_15 = "#f0e8dc"
