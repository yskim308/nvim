-- Lazy
return {
    'dgagn/diagflow.nvim',
    event = 'LspAttach',
    opts = {
        enable = function()
            return not vim.fn.mode():find('^i')
        end,
        render_event = { 'DiagnosticChanged', 'CursorMoved', 'InsertLeave' },
    },
    config = function(_, opts)
        require('diagflow').setup(opts)

        local ns = vim.api.nvim_get_namespaces()['DiagnosticsHighlight']
        if not ns then
            return
        end

        vim.api.nvim_create_autocmd('InsertEnter', {
            callback = function()
                vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
            end,
        })
    end,
}
