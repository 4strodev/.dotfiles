local M = {}

function M.setup()
    require "colorizer".setup {
        filetypes = {
            'css',
            html = {
                mode = 'foreground'
            },
        },
    }
end

return M
