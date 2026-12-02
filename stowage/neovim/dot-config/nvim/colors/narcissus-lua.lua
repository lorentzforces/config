local util = require('stupid-namespace.utils')

util.g_vars.colors_name = "narcissus-lua"

local TEST_MAGENTA = "#ff00ff"

local middle_grey = "#888888"
local slate_grey = "#303030"
local dull_black = "#606060"
local bright_black = "#010101" -- hacky workaround for #000000 not working in some guis
local dull_red = "#700000"
local bright_red = "#c2000f"
local dull_green = "#164f27"
local bright_green = "#62ffc3"
local dull_yellow = "#5b5500"
local bright_yellow = "#f4e41f"
local dull_blue = "#43698d"
local bright_blue = "#60c0ff"
local dull_orange = "#a05614"
local bright_orange = "#fe9131"
local dull_purple = "#6a2071"
local bright_purple = "#b000f7"
local dull_white = "#bbbbbb"
local bright_white = "#eeeeee"

local hl_config = {
	-- editor interface colors
	["Normal"] = { fg = slate_grey, bg = middle_grey },
	["Cursor"] = { fg = middle_grey, bg = slate_grey },
	["Visual"] = { fg = dull_white, bg = dull_black },
	["VisualNOS"] = { link = "Visual" },
	["WildMenu"] = { fg = dull_orange, bg = dull_black },
	["NonText"] = { fg = dull_white, italic = true },
	["ErrorMsg"] = { fg = dull_white, bg = dull_yellow },
	["LineNr"] = { fg = dull_white },
	["CursorLineNr"] = { fg = dull_red },
	["WarningMsg"] = { fg = dull_yellow, italic = true },
	["ModeMsg"] = { fg = bright_white, bg = dull_red },
	["MoreMsg"] = { fg = bright_black },
	["VertSplit"] = { fg = middle_grey },
	["WinSeparator"] = { fg = "bg" },
	["Directory"] = { fg = dull_red, bold = true },
	["SpecialKey"] = { fg = bright_black, italic = true} ,
	["TabLine"] = { fg = bright_white, bg = dull_black },
	["TabLineSel"] = { fg = dull_red, bg = "bg" },
	["TabLineFill"] = { bg = dull_black },
	["StatusLine"] = { fg = dull_white, bg = dull_red },
	["StatusLineNC"] = { fg = dull_white, bg = dull_black },
	["StatusLineFlag"] = { fg = dull_white, bg = dull_red },
	["StatusLineModified"] = { fg = dull_white, bg = dull_red, bold = true },
	["PMenu"] = { fg = "fg", bg = dull_white },
	["PmenuSel"] = { fg = dull_red, bg = dull_white },
	["PmenuSbar"] = { bg = dull_white },
	["PmenuThumb"] = { bg = dull_black },
	["SignColumn"] = { fg = "fg" },
	["FoldColumn"] = { fg = "fg" },
	["netrwDir"] = { fg = dull_orange },
	["ColorColumn"] = { bg = dull_white },
	["QuickFixLine"] = { fg = dull_purple, bg = dull_white },
	["qfLineNr"] = { fg = dull_green },
	["Question"] = { fg = dull_red, bold = true },
	["NormalFloat"] = { bg = dull_white },

	-- editor contextual colors
	["CursorLine"] = { bg = dull_white },
	["Search"] =  { fg = bright_white, bg = dull_purple },
	["IncSearch"] = { fg = bright_white, bg = bright_purple },
	["CurSearch"] = { fg = bright_white, bg = bright_purple, bold = true },
	["LspSignatureActiveParameter"] = { fg = bright_white, bg = dull_purple },
	["MatchParen"] = { fg = bright_white, bg = bright_purple, bold = true },

	-- diagnostic colors
	["DiagnosticError"] = { fg = dull_yellow, bold = true, italic = true, underline = true },
	["DiagnosticUnderlineError"] = { link = "DiagnosticError" },
	["DiagnosticWarn"] = { fg = dull_yellow, italic = true },
	["DiagnosticInfo"] = { fg = dull_white, italic = true },
	["DiagnosticHint"] = { fg = dull_white, italic = true },
	["DiagnosticOk"] = { fg = dull_white, italic = true },
	-- dull white is the same color as the floating window, so set text to be a contrasting color
	["DiagnosticFloatingInfo"] = { fg = "fg", italic = true },
	["DiagnosticFloatingHint"] = { fg = "fg", italic = true },

	-- diff colors
	["DiffChange"] = { fg = bright_white, bg = dull_blue },
	["DiffText"] = { fg = bright_white, bg = bright_blue },
	["DiffDelete"] = { fg = bright_white, bg = dull_red },
	["diffRemoved"] = { link = "DiffDelete" },
	["DiffAdd"] = { fg = bright_white, bg = dull_green },
	["diffAdded"] = { link = "DiffAdd" },
	["diffFile"] = { fg = dull_orange },
	["diffLine"] = { fg = bright_black },
	["diffIndexLine"] = { fg = bright_black },

	-- some additional custom base groups to link to
	["Canary"] = { fg = TEST_MAGENTA, bg = TEST_MAGENTA },
	["Italic"] = { italic = true },
	["CommentUrl"] = { underline = true },
	["Builtin"] = { fg = dull_red },

	-- base syntax colors
	["Underlined"] = { fg = "fg", underline = true },
	["Title"] = { fg = bright_black, underline = true, bold = true },
	["Comment"] = { fg = bright_white, italic = true },
	["Todo"] = { link = "Comment" },
	["Typedef"] = { link = "Builtin" },
	["Debug"] = { fg = bright_yellow },
	["Conditional"] = { link = "Builtin" },
	["Special"] = { fg = bright_black },
	["SpecialChar"] = { fg = bright_white },
	["Delimiter"] = { fg = "fg" },
	["StorageClass"] = { link = "Builtin" },
	["Exception"] = { link = "Builtin" },
	["Function"] = { fg = "fg" },
	["Label"] = { fg = dull_green },
	["Keyword"] = { fg = dull_red, bold = true },
	["Constant"] = { fg = "fg" },
	["Repeat"] = { link = "Builtin" },
	["Type"] = { fg = "fg" },
	["Identifier"] = { fg = "fg" },
	["Statement"] = { link = "Builtin" },
	["Operator"] = { link = "Keyword" },
	["String"] = { fg = dull_orange },
	["PreProc"] = { fg = dull_purple },
	["Character"] = { link = "PreProc" },
	["Float"] = { link = "PreProc" },
	["Number"] = { link = "PreProc" },
	["Boolean"] = { link = "PreProc" },
	["Macro"] = { link = "PreProc" },
	["PreCondit"] = { link = "PreProc" },
	["Define"] = { link = "PreProc" },
	["Include"] = { link = "PreProc" },
	["Tag"] = { link = "Builtin" },
	["Error"] = { fg = dull_white, bg = dull_yellow },
	["Whitespace"] = { fg = dull_white, italic = true },
	["helpHeader"] = { link = "Builtin" },

	["@attribute"] = { link = "PreProc" },
	["@test.reference"] = { underline = true },
	["@constructor"] = { link = "Function" },
	["@type.qualifier"] = { link = "StorageClass" },
	["@variable"] = { link = "Identifier" },
	["@variable.builtin"] = { link = "Builtin" },
	["@function.builtin"] = { link = "Builtin" },
	["@punctuation.delimiter.comment"] = { link = "SpecialChar" },
	["@comment.note.comment"] = { link = "Comment" },
	["@string.special.url.comment"] = { fg = dull_white, underline = true },

	-- syntax asciidoc
	["asciidocListBullet"] = { link = "Keyword" },
	["asciidocAttributeList"] = { link = "NonText" },
	["asciidocHLabel"] = { link = "String" },
	["asciidocQuotedEmphasizedItalic"] = { link = "Italic" },

	-- treesitter bash
	["@keyword.directive.bash"] = { link = "PreProc" },
	["@variable.parameter.bash"] = { link = "Identifier" },

	-- syntax dockerfile
	["dockerfileFrom"] = { link = "PreProc" },

	-- syntax git
	["gitcommitSummary"] = { link = "Builtin" },
	["gitcommitOverflow"] = { link = "Error" },
	["gitcommitBlank"] = { fg = slate_grey, bg = bright_yellow },
	["gitcommitBranch"] = { fg = bright_white, bg = dull_red },
	["gitcommitHeader"] = { fg = bright_white },
	["gitrebaseCommit"] = { fg = dull_blue },
	["gitrebaseHash"] = { fg = dull_blue },
	["gitrebaseSummary"] = { link = "Normal" },
	["gitrebasePick"] = { link = "Builtin" },

	-- treesitter golang
	["@type.builtin.go"] = { link = "Builtin" },
	["@type.definition.go"] = { link = "Identifier" },
	["@constant.builtin.go"] = { link = "Builtin" },

	-- treesitter helm
	["@punctuation.bracket.helm"] = { link = "PreProc" },

	-- treesitter html
	["@tag.attribute"] = { link = "Identifier" },

	-- treesitter java
	["@constant.builtin.java"] = { link = "Builtin" },
	["@variable.builtin.java"] = { link = "Builtin" },
	-- e.g. 'var'
	["@type.builtin.java"] = { link = "Keyword" },
	["@keyword.import.java"] = { link = "PreProc" },

	-- treesitter javascript
	["@constant.builtin.javascript"] = { link = "Builtin" },

	-- treesitter json
	["@label.json"] = { link = "Identifier" },

	-- treesitter lua
	["@constant.builtin.lua"] = { link = "Builtin" },
	["@lsp.typemod.function.defaultLibrary.lua"] = { link = "Builtin" },

	-- syntax makefile
	["makeCommands"] = { link = "Normal" },

	-- syntax markdown (may not be necessary any more
	["markdownCode"] = { fg = TEST_MAGENTA },
	["markdownCodeDelimiter"] = { fg = TEST_MAGENTA },

	-- treesitter markdown
	["@markup.link.url.markdown_inline"] = { link = "PreProc" },
	["@markup.list.markdown"] = { link = "Builtin" },
	["@punctuation.special.markdown"] = { fg = bright_black, bold = true },
	["@markup.quote.markdown"] = { fg = bright_white },


	-- treesitter rust
	["@constant.builtin.rust"] = { link = "Builtin" },
	["@type.builtin.rust"] = { link = "Builtin" },
	["@lsp.type.selfTypeKeyword.rust"] = { link = "Builtin" },
	["@function.macro.rust"] = { link = "Macro" },
	["@lsp.type.macro.rust"] = { link = "Macro" },
	["@lsp.type.formatspecifier.rust"] = { link = "Special" },
	["@lsp.typemod.decorator.attribute.rust"] = { link = "PreProc" },
	["@lsp.typemod.decorator.attributeBracket.attribute.rust"] = { link = "PreProc" },

	-- syntax shell
	["shQuote"] = { link = "String" },

	-- treesitter sql
	["@type.builtin.sql"] = { link = "Builtin" },

	-- syntax ssh
	["sshConfigMatch"] = { link = "Builtin" },

	-- syntax toml
	["tomlTable"] = { link = "Builtin" },

	-- treesitter typescript
	-- TODO: there is still no way to highlight annotations/decorators in typescript
	["@variable.builtin.typescript"] = { link = "Builtin" },

	-- syntax xml
	["xmlTagName"] = { link = "Builtin" },
	["xmlProcessingDelim"] = { link = "PreProc" },

	-- syntax zig
	["zigVarDecl"] = { link = "Keyword" },
	["zigRepeat"] = { link = "Repeat" },

	-- plugin vim-gitgutter
	["GitGutterAdd"] = { fg = dull_green, bold = true },
	["GitGutterChange"] = { fg = dull_blue, bold = true },
	["GitGutterChangeDelete"] = { fg = dull_purple, bold = true },
	["GitGutterDelete"] = { fg = dull_red, bold = true },

	-- these are currently unknown in their usage
	["SpellCap"] = { link = "Canary" },
	["SpellLocal"] = { link = "Canary" },
	["SpellBad"] = { link = "Canary" },
	["Ignore"] = { link = "Canary" },
	["EnumerationName"] = { link = "Canary" },
	["EnumerationValue"] = { link = "Canary" },
	["Union"] = { link = "Canary" },
	["DefinedName"] = { link = "Canary" },
	["LocalVariable"] = { link = "Canary" },
	["CTagsImport"] = { link = "Canary" },
	["CTagsGlobalVariable"] = { link = "Canary" },
	["CTagsMember"] = { link = "Canary" },
	["CTagsGlobalConstant"] = { link = "Canary" },
	["CTagsClass"] = { link = "Canary" },
}

for group, setting in pairs(hl_config) do
	-- vim.api.nvim_echo({ {'setting: ' .. group} }, true, {})
	vim.api.nvim_set_hl(0, group, setting)
end
