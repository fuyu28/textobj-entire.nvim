# textobj-entire.nvim

A simple Neovim plugin that provides `ae` / `ie` text objects to select the entire buffer.

---

## 📦 Installation (Lazy.nvim)

```lua
{
  "fuyu28/textobj-entire.nvim",
  lazy = false, -- always available
  config = function()
    require("textobj_entire").setup()
  end,
}
```

## 🧩 Usage

- `yae` → Yank entire buffer

- `die` → Delete inner (without surrounding blank lines)

- `vae` → Visual select entire buffer

- `vie` → Visual select inner buffer
