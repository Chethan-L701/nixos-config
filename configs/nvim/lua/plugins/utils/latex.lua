-- Lazy.nvim configuration snippet
return {
    {
        "lervag/vimtex",
        lazy = false, -- VimTeX shouldn't be lazy-loaded
        init = function()
            -- Configure your PDF viewer (e.g., 'zathura', 'skim', or 'SumatraPDF')
            vim.g.vimtex_view_method = "zathura"

            -- Optional: Set target engine if you prefer lualatex over pdflatex
            -- vim.g.vimtex_compiler_latexmk = { options = { "-outdir=.latex" } }
        end
    },
    {
        "frabjous/knap",
        config = function()
            -- Configure knap to use latexmk for instant compilation
            vim.g.knap_settings = {
                texoutputext = "pdf",
                textopdf = "latexmk -pdf -interaction=nonstopmode -synctex=1 %srcfile%",
                textopdfviewerlaunch = "zathura %outputfile%",
                textopdfviewerrefresh = "none" -- Zathura auto-reloads on its own
            }
        end
    }
}
