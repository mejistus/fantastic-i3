-- EXAMPLE
-- local on_attach = require("nvchad.configs.lspconfig").on_attach
local on_attach = function(client, bufnr)
    local opts = { noremap = true, silent = true, buffer = bufnr }

    -- Remove the default mapping of K (optional)
    vim.keymap.set("n", "K", "<C-u>", opts)

    -- F shows the documentation
    vim.keymap.set("n", "F", vim.lsp.buf.hover, opts)
end
local on_init = require("nvchad.configs.lspconfig").on_init
local capabilities = require("nvchad.configs.lspconfig").capabilities
local servers = { "html", "cssls", "pyright",
    "clangd", "cmake", "cssls", "html", "ts_ls",
    "texlab", "bashls", "jsonls", "arduino_language_server" }

-- lsps with default config
for _, lsp in ipairs(servers) do
    vim.lsp.config(lsp, {
        on_attach = on_attach,
        on_init = on_init,
        capabilities = capabilities,
    })
end

vim.lsp.config("clangd", {
    cmd = { "clangd", "--background-index", "--clang-tidy" },
    filetypes = { "c", "cpp", "objc", "objcpp" },
})

vim.lsp.config("pyright", {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        python = { -- this level is required
            analysis = {
                -- autoSearchPaths = true,
                -- diagnosticMode = "workspace",
                diagnosticSeverityOverrides = {
                    reportAttributeAccessIssue         = "warning",
                    reportIncompatibleMethodUsage      = "information",
                    reportIncompatibleVariableUsage    = "information",
                    reportOptionalSubscript            = "none",
                    reportOptionalUnnecessary          = "information",
                    reportOptionalUnspecified          = "warning",
                    reportUnnecessaryTypeIgnoreComment = "none",
                    reportAssignmentType               = "information",
                    reportArgumentType                 = 'warning',
                    reportCallIssue                    = "warning",
                    reportOperatorIssue                = "warning",
                    reportPrivateImportUsage           = "information"
                },
            },
        },
    },
    cmd_env = { NODE_OPTIONS = "--max-old-space-size=6000" },
})

for _, lsp in ipairs(servers) do
    vim.lsp.enable(lsp)
end
