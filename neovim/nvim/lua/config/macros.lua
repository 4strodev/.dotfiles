-- escape file
vim.fn.setreg("e",
    ":enew\npggdd:silent! %s/\\\\/\\\\\\\\/g\n:silent! %s/\\\"/\\\\\"/g\n:silent! %s/\\n/\\\\n/g\n:silent! %s/\\t/\\\\t/g\ngg0y$:bdel! | bp\n:noh\n")

-- copy cursor location
-- Global command example
vim.api.nvim_create_user_command("CpLctn", function()
    local line, col = unpack(vim.api.nvim_win_get_cursor(0))
    local path = vim.fn.expand("%")
    local pointer = string.format("%s:%d:%d", path, line, col)
    vim.fn.setreg("+", pointer)
end, {
    desc = "Copy cursor location (filepath:line:column)"
})

-- Force jdtls to rerun the Gradle sync of the current buffer's project.
-- jdtls only resyncs when the hash of a build file changes, so a saved classpath can go stale
-- (for example after adding a dependency while it was not watching). This skips that check.
vim.api.nvim_create_user_command("JdtlsSync", function()
    local bufnr = vim.api.nvim_get_current_buf()
    local client = vim.lsp.get_clients({ bufnr = bufnr, name = "jdtls" })[1]
    if not client then
        vim.notify("jdtls is not attached to this buffer", vim.log.levels.WARN)
        return
    end

    -- This is a notification in the jdtls protocol (no reply), so there is nothing to wait
    -- for: jdtls syncs in the background and its diagnostics refresh when it finishes.
    -- The singular java/projectConfigurationUpdate is deprecated in favor of this one.
    client:notify("java/projectConfigurationsUpdate", {
        identifiers = { vim.lsp.util.make_text_document_params(bufnr) },
    })
    vim.notify("jdtls: Gradle sync requested, it runs in the background")
end, {
    desc = "Force jdtls to resync the Gradle project (refresh its classpath)"
})
