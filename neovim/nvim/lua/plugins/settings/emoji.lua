local M = {}

function M.setup()
    -- The built-in cmp integration calls `cmp.setup.buffer({ sources = { emoji } })`,
    -- which replaces every other source (lsp, luasnip, path...) in the buffer that
    -- triggers the plugin load. Register the source ourselves instead; it is
    -- already listed in the global `sources` in settings/cmp.lua.
    require("emoji").setup({
        enable_cmp_integration = false,
    })

    local ok, cmp = pcall(require, "cmp")
    if ok then
        cmp.register_source("emoji", require("cmp_emoji.init").new())
    end
end

return M
