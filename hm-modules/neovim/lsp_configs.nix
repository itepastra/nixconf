{
  "*" = {
    config = {
      capabilities = {
        textDocument = {
          semanticTokens = {
            multilineTokenSupport = true;
          };
        };
      };
      root_markers = [
        ".git"
      ];
    };
  };

  clangd = {
    enable = true;
  };
  lua_ls = {
    enable = true;
  };
  html = {
    enable = true;
  };
  nil_ls = {
    enable = true;
  };
  basedpyright = {
    enable = false;
  };
  ty = {
    enable = true;
  };
  gopls = {
    enable = true;
    packageFallback = true;
  };
  rust_analyzer = {
    enable = true;
    packageFallback = true;
  };
  hls = {
    enable = true;
    packageFallback = true;
  };
  jsonls = {
    enable = true;
  };
  wgsl_analyzer = {
    enable = true;
    packageFallback = true;
  };
  typst = {
    enable = true;
    packageFallback = true;
  };
  harper_ls = {
    enable = true;
    config = {
      filetypes = [
        "typst"
        "markdown"
        "gitcommit"
      ];
      settings."harper-ls" = {
        dialect = "British";
        diagnosticSeverity = "warning";
      };
    };
  };
  ltex_plus = {
    enable = true;
    config = {
      filetypes = [
        "typst"
        "markdown"
        "gitcommit"
      ];
      settings.ltex = {
        enabled = [
          "typst"
          "markdown"
          "gitcommit"
        ];
        language = "en-GB";
        diagnosticSeverity = "warning";
        # Harper already checks spelling, and can save words to a dictionary
        disabledRules."en-GB" = [ "MORFOLOGIK_RULE_EN_GB" ];
      };
    };
  };
  templ = {
    enable = true;
    packageFallback = true;
  };
  ts_ls = {
    enable = true;
  };
  eslint = {
    enable = true;
  };
  csharp_ls = {
    enable = true;
  };
}
