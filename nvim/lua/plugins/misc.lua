return {
    {
        'nvim-lualine/lualine.nvim',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            {
                'folke/noice.nvim',
                dependencies = { 'MunifTanjim/nui.nvim' },
                opts = {},
            },
        },
        opts = function()
            local noice = require 'noice'
            return {
                options = {
                    theme = 'auto',
                    component_separators = '│',
                    section_separators = '',
                },
                sections = {
                    lualine_b = { 'branch', 'diff', 'diagnostics' },
                    lualine_x = {
                        {
                            noice.api.status.mode.get,
                            cond = noice.api.status.mode.has,
                            color = { fg = '#ff9e64' },
                        },
                    },
                    lualine_z = {
                        function() return ' ' .. os.date '%H:%M' end,
                    },
                },
            }
        end,
    },

    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        config = true,
        opts = {
            fast_wrap = {},
        },
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },

    {
        'rcarriga/nvim-notify',
        config = function()
            vim.notify = require 'notify'

            require('notify').setup {
                timeout = 3000,
                stages = 'fade',
                render = 'compact',
                top_down = true,
            }
        end,
    },

    -- Discord lmfao
    {
        'vyfor/cord.nvim',
        opts = {
            display = {
                theme = 'minecraft',
                flavor = 'accent',
            },
        },
    },
}
