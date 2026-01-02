return {
    -- Snippets engine
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
        dependencies = {
            "rafamadriz/friendly-snippets",
        },
        config = function()
        local luasnip = require("luasnip")

        -- Charge les snippets de friendly-snippets (VSCode format)
        require("luasnip.loaders.from_vscode").lazy_load()

        -- Snippets Unity (C#) custom
        local s = luasnip.snippet
        local t = luasnip.text_node
        local i = luasnip.insert_node
        local fmt = require("luasnip.extras.fmt").fmt

        luasnip.add_snippets("cs", {
            s("mono", {
                t({
                    "using UnityEngine;",
                    "",
                    "public class ",
                }),
                i(1, "MyScript"),
              t({ " : MonoBehaviour", "{", "    void Start()", "    {", "        " }),
              i(2, "// init"),
              t({ "", "    }", "", "    void Update()", "    {", "        " }),
              i(3, "// update"),
              t({ "", "    }", "}" }),
            }),

            s("start", {
                t({ "void Start()", "{", "    " }),
              i(1, "// init"),
              t({ "", "}" }),
            }),

            s("update", {
                t({ "void Update()", "{", "    " }),
              i(1, "// update"),
              t({ "", "}" }),
            }),

            s("dbg", {
                t('Debug.Log("'),
              i(1, "msg"),
              t('");'),
            }),
        })
        end,
    },

    -- Completion
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")

        cmp.setup({
            snippet = {
                expand = function(args)
                luasnip.lsp_expand(args.body)
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ["<CR>"] = cmp.mapping.confirm({ select = true }),

                                                ["<Tab>"] = cmp.mapping(function(fallback)
                                                if cmp.visible() then
                                                    cmp.select_next_item()
                                                    elseif luasnip.expand_or_jumpable() then
                                                        luasnip.expand_or_jump()
                                                        else
                                                            fallback()
                                                            end
                                                            end, { "i", "s" }),

                                                            ["<S-Tab>"] = cmp.mapping(function(fallback)
                                                            if cmp.visible() then
                                                                cmp.select_prev_item()
                                                                elseif luasnip.jumpable(-1) then
                                                                    luasnip.jump(-1)
                                                                    else
                                                                        fallback()
                                                                        end
                                                                        end, { "i", "s" }),

                                                                        ["<C-Space>"] = cmp.mapping.complete(),
                                                ["<Esc>"] = cmp.mapping.abort(),
            }),
            sources = cmp.config.sources({
                { name = "nvim_lsp" },
                { name = "luasnip" },
                { name = "path" },
                { name = "buffer" },
            }),
            -- optionnel: évite le menu trop agressif
            completion = { completeopt = "menu,menuone,noinsert" },
        })
        end,
    },
}
