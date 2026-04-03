vim.o.background = 'dark'

vim.cmd('hi clear')
if vim.fn.exists('syntax_on') then
  vim.cmd('syntax reset')
end

vim.g.colors_name = 'mote'

local colors = {
  -- Core Syntax Colors
  foreground = '#e0e2eb',
  green      = '#88ad84',
  gray       = '#9c9ea5',
  cyan       = '#8aadba',
  yellow     = '#dac688',

  -- UI Colors
  black      = '#323437',
  dark_bg    = '#2b2d30',
  visual_bg  = '#3c4045',
  status_bg  = '#3c4045',

  red        = '#c07a72',

  none       = 'NONE',
}

local function s_h(group, style)
  vim.api.nvim_set_hl(0, group, style)
end

-- UI
s_h('Normal', { fg = colors.foreground, bg = colors.none })
s_h('NormalFloat', { fg = colors.foreground, bg = colors.none })
s_h('Cursor', { reverse = true })
s_h('CursorLine', { bg = colors.dark_bg })
s_h('CursorLineNr', { fg = colors.yellow, bg = colors.dark_bg })
s_h('ColorColumn', { bg = colors.dark_bg })
s_h('LineNr', { fg = colors.gray })
s_h('EndOfBuffer', { fg = colors.gray })
s_h('VertSplit', { fg = colors.visual_bg })
s_h('Folded', { fg = colors.gray, bg = colors.dark_bg })
s_h('FoldColumn', { fg = colors.gray })
s_h('PMenu', { bg = colors.dark_bg })
s_h('PMenuSel', { bg = colors.visual_bg })
s_h('TabLine', { bg = colors.dark_bg })
s_h('TabLineFill', { bg = colors.dark_bg })
s_h('TabLineSel', { fg = colors.foreground, bg = colors.visual_bg })
s_h('StatusLine', { fg = colors.foreground, bg = colors.status_bg })
s_h('StatusLineNC', { fg = colors.gray, bg = colors.dark_bg })
s_h('WildMenu', { fg = colors.black, bg = colors.yellow })
s_h('MatchParen', { bg = colors.visual_bg, bold = true })
s_h('Visual', { bg = colors.visual_bg })
s_h('Search', { fg = colors.black, bg = colors.yellow })
s_h('IncSearch', { fg = colors.black, bg = colors.yellow })

-- Base Syntax
s_h('Comment', { fg = colors.gray, italic = true })
s_h('String', { fg = colors.green })
s_h('Function', { fg = colors.foreground })
s_h('Type', { fg = colors.cyan })
s_h('Keyword', { fg = colors.yellow, bold = true })
s_h('Statement', { link = 'Keyword' })
s_h('Conditional', { link = 'Keyword' })
s_h('Repeat', { link = 'Keyword' })
s_h('Operator', { fg = colors.foreground })

s_h('Identifier', { fg = colors.foreground })
s_h('Number', { fg = colors.foreground })
s_h('Boolean', { fg = colors.foreground })
s_h('Float', { fg = colors.foreground })
s_h('Character', { fg = colors.foreground })
s_h('Constant', { fg = colors.foreground })
s_h('Special', { fg = colors.foreground })
s_h('Delimiter', { fg = colors.foreground })
s_h('PreProc', { fg = colors.foreground })

-- Messages
s_h('Title', { fg = colors.yellow, bold = true })
s_h('Directory', { fg = colors.cyan })
s_h('ErrorMsg', { fg = colors.red, bold = true })
s_h('WarningMsg', { fg = colors.yellow })
s_h('Question', { fg = colors.green })
s_h('MoreMsg', { fg = colors.green })
s_h('NonText', { fg = colors.gray })
s_h('ModeMsg', { fg = colors.green, bold = true })

-- Diff
s_h('DiffAdd', { bg = '#2d3830' })
s_h('DiffChange', { bg = '#2d3038' })
s_h('DiffDelete', { fg = colors.red, bg = '#3a2d2d' })
s_h('DiffText', { bg = '#3a3830' })

-- Diagnostics
s_h('DiagnosticError', { fg = colors.red })
s_h('DiagnosticWarn', { fg = colors.yellow })
s_h('DiagnosticInfo', { fg = colors.cyan })
s_h('DiagnosticHint', { fg = colors.gray })

-- Float / borders
s_h('FloatBorder', { fg = colors.gray })
s_h('FloatTitle', { fg = colors.yellow, bold = true })
s_h('WinSeparator', { fg = colors.visual_bg })

-- Git signs
s_h('GitSignsAdd', { fg = colors.green })
s_h('GitSignsChange', { fg = colors.cyan })
s_h('GitSignsDelete', { fg = colors.red })

-- Specific overrides
s_h('Todo', { fg = colors.black, bg = colors.yellow, bold = true })
s_h('Error', { fg = colors.red, bold = true })

-- Treesitter
s_h('@comment', { link = 'Comment' })
s_h('@string', { link = 'String' })
s_h('@function', { link = 'Function' })
s_h('@function.call', { link = 'Function' })
s_h('@function.method', { link = 'Function' })
s_h('@function.method.call', { link = 'Function' })
s_h('@constructor', { link = 'Function' })
s_h('@type', { link = 'Type' })
s_h('@type.builtin', { link = 'Type' })
s_h('@keyword', { link = 'Keyword' })
s_h('@keyword.function', { link = 'Keyword' })
s_h('@keyword.operator', { link = 'Keyword' })
s_h('@keyword.conditional', { link = 'Keyword' })
s_h('@keyword.repeat', { link = 'Keyword' })
s_h('@keyword.import', { link = 'Keyword' })
s_h('@keyword.exception', { link = 'Keyword' })
s_h('@operator', { link = 'Operator' })
s_h('@label', { link = 'Keyword' })

s_h('@variable', { fg = colors.foreground })
s_h('@variable.builtin', { fg = colors.foreground })
s_h('@variable.parameter', { fg = colors.foreground })
s_h('@constant', { fg = colors.foreground })
s_h('@constant.builtin', { fg = colors.foreground })
s_h('@number', { fg = colors.foreground })
s_h('@number.float', { fg = colors.foreground })
s_h('@boolean', { fg = colors.foreground })
s_h('@character', { fg = colors.foreground })
s_h('@property', { fg = colors.foreground })
s_h('@module', { fg = colors.foreground })
s_h('@punctuation.bracket', { fg = colors.foreground })
s_h('@punctuation.delimiter', { fg = colors.foreground })
s_h('@tag', { fg = colors.foreground })
s_h('@tag.attribute', { fg = colors.foreground })
s_h('@tag.delimiter', { fg = colors.gray })

s_h('@markup.heading', { fg = colors.yellow, bold = true })
s_h('@markup.link', { fg = colors.cyan })
s_h('@markup.link.label', { fg = colors.cyan })
s_h('@markup.link.url', { fg = colors.green, underline = true })
s_h('@markup.raw', { fg = colors.green })
s_h('@markup.list', { fg = colors.gray })
s_h('@diff.plus', { link = 'DiffAdd' })
s_h('@diff.minus', { link = 'DiffDelete' })
s_h('@diff.delta', { link = 'DiffChange' })

-- Terminal Colors
vim.g.terminal_color_0  = '#323437'
vim.g.terminal_color_1  = '#c07a72'
vim.g.terminal_color_2  = '#88ad84'
vim.g.terminal_color_3  = '#dac688'
vim.g.terminal_color_4  = '#8192c0'
vim.g.terminal_color_5  = '#ab8dba'
vim.g.terminal_color_6  = '#8aadba'
vim.g.terminal_color_7  = '#e0e2eb'
vim.g.terminal_color_8  = '#9c9ea5'
vim.g.terminal_color_9  = '#d08e86'
vim.g.terminal_color_10 = '#9bbe98'
vim.g.terminal_color_11 = '#e3d49c'
vim.g.terminal_color_12 = '#96a6d0'
vim.g.terminal_color_13 = '#bda0ca'
vim.g.terminal_color_14 = '#9ec0cc'
vim.g.terminal_color_15 = '#f0f2f8'
