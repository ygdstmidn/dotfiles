-- ヤンクでクリップボードにコピー
vim.opt.clipboard:append({
    "unnamed",
    "unnamedplus",
})
-- 行をまたいで移動
vim.opt.whichwrap = "b,s,<,>,[,]"
-- コマンドラインの履歴を10000件保存する
vim.opt.history = 10000
-- wildmenu tabで補完するとき，候補一覧が出る
vim.opt.wildmenu = true
-- vim の矩形選択で文字が無くても右へ進める
vim.opt.virtualedit = "block"
-- 外部でファイルが変更されたとき，読み込む
vim.opt.autoread = true
vim.api.nvim_create_autocmd({
    "FocusGained",
    "BufEnter",
    "CursorHold",
    "CursorHoldI",
}, {
    callback = function()
        vim.cmd("silent! checktime")
    end,
})
-- 新しい行で，自動でコメントにしない
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.cmd("silent! set formatoptions-=ro")
    end,
})

-- --------------------------------------
-- 検索
-- --------------------------------------
-- 検索するときに大文字小文字を区別しない
vim.opt.ignorecase = true
-- 大文字で検索すれば，大きさが考慮される(小文字で検索すると大文字と小文字を無視して検索)
vim.opt.smartcase = true
-- インクリメンタル検索 (検索ワードの最初の文字を入力した時点で検索が開始)
vim.opt.incsearch = true
-- 検索結果をハイライト表示
vim.opt.hlsearch = true
-- Escの2回押しでハイライト消去
vim.keymap.set("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>")

-- --------------------------------------
-- 表示設定
-- --------------------------------------
-- 長い行も省略されずに表示
vim.opt.display = "lastline"
-- 長い行を折り返さない
vim.opt.wrap = false
-- 不可視文字を表示
vim.opt.list = true
-- 行末のスペースを可視化
vim.opt.listchars = {
    tab = "^ ",
    trail = "~",
    nbsp = "␣",
}
-- 行番号の表示
vim.opt.number = true

-- --------------------------------------
-- インデント設定
-- --------------------------------------
-- 入力モードでTabキー押下時に半角スペースを挿入(4つ)
vim.opt.expandtab = true
vim.opt.softtabstop = 4
-- ファイル内にあるタブ文字の表示幅
vim.opt.tabstop = 4
-- インデント幅，自動いろいろ
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.smarttab = true

-- --------------------------------------
-- 折りたたみ
-- --------------------------------------
vim.opt.foldlevel = 99
vim.opt.foldcolumn = "1" -- 左端の折りたたみ欄の幅
vim.opt.fillchars = "fold: ,foldopen:,foldsep: ,foldinner: ,foldclose:"

-- リーダーキー
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- 使わないproviderを無効化
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0

-- utils
require("utils.switch_header_source")

-- kitty
vim.api.nvim_create_autocmd({ "VimEnter", "VimResume", "UIEnter" }, {
    group = vim.api.nvim_create_augroup("KittySetVarVimEnter", { clear = true }),
    callback = function()
        if vim.api.nvim_ui_send then
            vim.api.nvim_ui_send("\x1b]1337;SetUserVar=in_editor=MQ==\007")
        else
            io.stdout:write("\x1b]1337;SetUserVar=in_editor=MQ==\007")
        end
    end,
})

vim.api.nvim_create_autocmd({ "VimLeave", "VimSuspend" }, {
    group = vim.api.nvim_create_augroup("KittyUnsetVarVimLeave", { clear = true }),
    callback = function()
        if vim.api.nvim_ui_send then
            vim.api.nvim_ui_send("\x1b]1337;SetUserVar=in_editor\007")
        else
            io.stdout:write("\x1b]1337;SetUserVar=in_editor\007")
        end
    end,
})

-- lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        -- import plugins
        { import = "plugins" },
    },
    -- LuaRocksはいらない(使ってない(✅ OK no plugins require `luarocks`))
    rocks = {
        enabled = false,
    },
    -- automatically check for plugin updates
    checker = {
        enabled = false,
    },
})
