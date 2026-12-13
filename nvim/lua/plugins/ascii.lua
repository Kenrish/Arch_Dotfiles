return {
    {
        'goolord/alpha-nvim',
        event = 'VimEnter',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'nvim-lua/plenary.nvim',
            { 'MaximilianLloyd/ascii.nvim', dependencies = { 'MunifTanjim/nui.nvim' } },
        },
        config = function()
            local alpha = require 'alpha'
            local dashboard = require 'alpha.themes.dashboard'
            local ascii = require 'ascii'

            vim.api.nvim_set_hl(0, 'DashHeader', { fg = '#5f87ff', bold = true })
            vim.api.nvim_set_hl(0, 'DashKey', { fg = '#ff3ec8', bold = true })
            vim.api.nvim_set_hl(0, 'DashDim', { fg = '#6c7086' })

            -- header: pad lines to equal width so centering doesn't skew the art
            local art = ascii.art.text.neovim.sharp
            local width = 0
            for _, l in ipairs(art) do
                width = math.max(width, vim.fn.strdisplaywidth(l))
            end

            local header = { type = 'group', val = {}, opts = { position = 'center' } }
            for _, l in ipairs(art) do
                local pad = width - vim.fn.strdisplaywidth(l)
                table.insert(header.val, {
                    type = 'text',
                    val = l .. string.rep(' ', pad),
                    opts = { hl = 'DashHeader', position = 'center' },
                })
            end

            local footer = {
                type = 'text',
                val = '',
                opts = { hl = 'DashDim', position = 'center' },
            }

            dashboard.config.layout = {
                { type = 'padding', val = 4 },
                header,
                { type = 'padding', val = 3 },
                buttons,
                { type = 'padding', val = 2 },
                footer,
            }

            alpha.setup(dashboard.config)

            vim.api.nvim_create_autocmd('User', {
                pattern = 'LazyVimStarted',
                callback = function()
                    local stats = require('lazy').stats()
                    local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
                    footer.val = string.format('%d/%d plugins loaded in %sms', stats.loaded, stats.count, ms)
                    pcall(vim.cmd.AlphaRedraw)
                end,
            })
        end,
    },
}
