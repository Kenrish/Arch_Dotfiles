return {

    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                theme = 'auto',
                component_separators = '│',
                section_separators = '',
            },
            sections = {
                lualine_b = { 'branch', 'diff', 'diagnostics' },
                lualine_x = { 'encoding', 'fileformat', 'filetype' },
                lualine_z = {
                    function() return ' ' .. os.date '%H:%M' end,
                },
            },
        },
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
                background_colour = '#000000',
                timeout = 3000,
                stages = 'fade',
                render = 'compact',
                top_down = true,
            }
        end,
    },

    {
        'folke/noice.nvim',
        event = 'VeryLazy',
        dependencies = {
            'MunifTanjim/nui.nvim',
            'rcarriga/nvim-notify',
        },
        opts = {
            cmdline = {
                enabled = true,
                view = 'cmdline_popup',
            },
            messages = {
                enabled = true,
                view = 'notify',
            },
            lsp = {
                override = {
                    ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
                    ['vim.lsp.util.stylize_markdown'] = true,
                },
            },
            presets = {
                bottom_search = false,
                command_palette = true,
                long_message_to_split = true,
                lsp_doc_border = true,
            },
        },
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
