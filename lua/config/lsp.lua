local lsp_list = { 'emmylua_ls', 'phpactor' }
local lsp = vim.lsp
local lsp_config = lsp.config
lsp_config['emmylua_ls'] = {
    cmd = { 'emmylua_ls' },
    filetypes = { 'lua' },
    root_markers = { { '.emmyrc.json', '.luarc.json' }, '.git' },
    settings = {
        runtime = {
            version = 'LuaJIT'
        },
        Lua = {

            diagnostics = {
                globals = { "vim" }
            }
        }
    }
}
vim.lsp.enable('emmylua_ls')
lsp_config['phpactor'] = {
    cmd = { 'phpactor', 'language-server' },
    filetypes = { 'php' },
    root_markers = { '.git', 'composer.json', '.phpactor.json', '.phpactor.yml' },
    workspace_required = true,
    init_options = {
        ["language_server_phpstan.enabled"] = false,
        ["language_server_psalm.enabled"] = false
    }
}
vim.lsp.enable('phpactor')

vim.lsp.config('clangd', {
    cmd = {
        -- Wariant A: clangd z ESP-IDF (zalecany)
        vim.fn.expand('~/.espressif/tools/esp-clangd/esp-21.1.3_20260408/esp-clangd/bin/clangd'),
        -- Wariant B: systemowy clangd, odkomentuj i zakomentuj powyższe
    -- 'clangd',
        '--background-index',
        '--query-driver=**/.espressif/tools/**/bin/*-gcc,**/.espressif/tools/**/bin/*-g++',
        '--compile-commands-dir=build.clang',
        '--clang-tidy=true',
        '--header-insertion=never'
    },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
    root_markers = { 'sdkconfig', 'CMakeLists.txt', 'compile_commands.json', '.git' }
})

vim.lsp.enable('clangd')
