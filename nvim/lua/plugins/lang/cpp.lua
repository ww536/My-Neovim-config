vim.lsp.enable("clangd")

return {
  {
    "nvim-treesitter/nvim-treesitter",
    optional = true,
    opts = {
      ensure_installed = {
        "cpp", -- C++ 语法解析
        "c", -- C 语法解析
        "cmake", -- CMake 语法解析（可选，推荐添加）
      },
    },
    opts_extend = { "ensure_installed" },
  },

  {
    "williamboman/mason.nvim",
    optional = true,
    opts = {
      ensure_installed = {
        "clangd", -- C/C++ 官方 LSP 服务器
        "clang-format", -- C/C++ 格式化工具
        "cmake-language-server", -- CMake LSP（可选）
      },
    },
    opts_extend = { "ensure_installed" },
  },

  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        c = { "clang_format" }, -- C 文件使用 clang-format 格式化
        cpp = { "clang_format" }, -- C++ 文件使用 clang-format 格式化
        cmake = { "cmake_format" }, -- CMake 文件格式化（可选）
      },
      -- 可选：自定义 clang-format 配置
      formatters = {
        clang_format = {
          prepend_args = { "--style=file" }, -- 优先读取项目中的 .clang-format 文件
        },
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    optional = true,
    opts = {
      servers = {
        -- 配置 clangd LSP 服务器的额外选项
        clangd = {
          cmd = {
            "clangd",
            "--background-index", -- 后台建立索引
            "--clang-tidy", -- 启用 clang-tidy 检查
            "--completion-style=detailed", -- 详细的补全样式
            "--header-insertion=iwyu", -- 自动插入头文件
            "--function-arg-placeholders", -- 函数参数占位符
          },
          filetypes = { "c", "cpp", "objc", "objcpp" }, -- 支持的文件类型
          root_dir = require("lspconfig.util").root_pattern(
            ".clangd",
            ".clang-tidy",
            ".clang-format",
            "compile_commands.json",
            "compile_flags.txt",
            "CMakeLists.txt",
            ".git"
          ),
        },
      },
    },
  },
}
