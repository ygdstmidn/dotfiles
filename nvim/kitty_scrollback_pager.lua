-- ヤンクでクリップボードにコピー
vim.opt.clipboard:append({
    "unnamed",
    "unnamedplus",
})
-- 行をまたいで移動
vim.opt.whichwrap = "b,s,<,>,[,]"
-- vim の矩形選択で文字が無くても右へ進める
vim.opt.virtualedit = "block"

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

-- 使わないproviderを無効化
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0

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

-- --------------------------------------
-- kittyのscrollback_pager用，固有設定
-- --------------------------------------
-- statuslineとruler非表示
vim.opt.laststatus = 0
vim.opt.ruler = false
-- tokyonight
vim.opt.runtimepath:append(vim.fn.stdpath("data") .. "/lazy/tokyonight.nvim")
vim.cmd("colorscheme tokyonight-night")

vim.cmd("set eventignore=FileType")

-- ターミナルの一番下にカーソルを移動
vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        vim.cmd("normal G")
    end,
})
-- モードを変えたら終了
vim.api.nvim_create_autocmd("ModeChanged", {
    pattern = "*:[it]",
    callback = function()
        vim.cmd("qa!")
    end,
})

-- <M-C-j>は無効(これがない場合，下移動に割り当てられる)
vim.keymap.set("n", "<M-C-j>", "<Nop>")
-- qで終了
vim.keymap.set("n", "q", "<Cmd>qa!<CR>")
