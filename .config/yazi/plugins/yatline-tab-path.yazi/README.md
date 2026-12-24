# yatline-tab-path.yazi

An addon for [yatline.yazi](https://github.com/imsi32/yatline.yazi) to allow colorizing the `tab_path` section.
You can have separate colors for the path and for the filter and also customize the filter labels.

## Compatibility

Works on Yazi 26.9.1 and on Yazi nightly (tested with the nightly build of 2026-12-03, `7edd4cc`).
No changes to your configuration are needed when switching between them. On nightly, search
results show the search query and the real directory instead of the raw `fd://` / `rg://` URL.

> [!NOTE]
> On Yazi nightly, [yatline.yazi](https://github.com/imsi32/yatline.yazi) itself fails to render
> its `tab_path`, `search` and `count` components in search results, because nightly renamed
> `Spec.is_search` to `Spec.is_view`. Until that is fixed upstream, install a patched yatline that
> works on both versions (`ya pkg` cannot install a branch, so clone it):
>
> ```sh
> git clone -b nightly-compat https://github.com/blackdaemon/yatline.yazi ~/.config/yazi/plugins/yatline.yazi
> ```
>
> If yatline was installed with `ya pkg`, remove it first with `ya pkg delete imsi32/yatline`.

## Requirements

- [yazi](https://github.com/sxyazi/yazi) version >= 25.2.7, including nightly
- [yatline.yazi](https://github.com/imsi32/yatline.yazi)

## Installation

```sh
ya pkg add blackdaemon/yatline-tab-path
```

## Usage

> [!IMPORTANT]
> Add this to your `~/.config/yazi/init.lua` after `yatline.yazi` initialization.

With default settings:
```lua
require("yatline-tab-path"):setup()
```

Overriding the default settings:
```lua
require("yatline-tab-path"):setup({
    path_fg = "cyan",
    filter_fg = "brightyellow",
    search_label = " search",
    filter_label = " filter",
    no_filter_label = "",
    flatten_label = " flatten",
    separator = "  ",
})
```

Then, add it in one of your sections in the yatline configuration using:

```lua
{ type = "coloreds", custom = false, name = "tab_path" }
```

NOTE:
    It differs from the default `tab_path` provided by `yatline.yazi` in that it's of type
    `coloreds` instead of `string`.

## Credits

- [Yazi](https://github.com/sxyazi/yazi)
- [yatline.yazi](https://github.com/imsi32/yatline.yazi)
