-- LazyVim's Markdown extra lints with markdownlint-cli2, which takes rules from a config file
-- rather than flags. Give it this repo's base rules (nvim.markdownlint.yaml).
return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", vim.fn.stdpath("config") .. "/nvim.markdownlint.yaml" },
        },
      },
    },
  },
}
