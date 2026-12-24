# blooder

A file explorer for the terminal, written in [Blood](https://github.com/anomalyco/blood). The name is *Blood* + *file explorer*. It was born as an experiment in agentic development, using a language designed for agents.

```
 /  ›  home  ›  ana  ›  projects
────────────────────────────────────────────────────────────────────────────────
   ▸ docs                       │ notes.txt                                   1/3
 >   notes.txt            42 B  │  1 Things to do
     todo.md             1.2 KB │  2 - water the plants
                                │  3 - call home
────────────────────────────────────────────────────────────────────────────────
 3 items
 Esc files · c copy · Shift+arrows or v select · a select all · q close
```

- **Clickable path bar.** Jump to any directory above you with the mouse or the keyboard.
- **Copy, cut and paste** files and whole directories. Nothing is ever overwritten: a taken name becomes `notes (copy).txt`.
- **Text viewer** beside the list, with selection and copy to the clipboard. It is read-only, and keeps its place while you browse.
- **In your language:** English and Spanish so far. [Adding one](docs/TRANSLATING.md) takes a single file.

> blooder is young, and so is Blood, which is pre-alpha. It has been tested on Linux only.

## Install

On Linux x86-64 with glibc 2.34 or newer (Ubuntu 22.04, Debian 12, Fedora 35...), download the [latest release](https://github.com/iGusky/blooder/releases/latest):

```sh
curl -fsSLO https://github.com/iGusky/blooder/releases/latest/download/blooder-linux-x86_64.tar.gz
tar -xzf blooder-linux-x86_64.tar.gz
mkdir -p ~/.local/bin
cp blooder-linux-x86_64/blooder ~/.local/bin/
```

It's a single file of about 1.5 MB. If `blooder` isn't found afterwards, add `~/.local/bin` to your `PATH`.

### From source

On Linux x86-64 or arm64, with [Blood](https://github.com/anomalyco/blood#get-started) and Clang 16 or newer:

```sh
git clone https://github.com/iGusky/blooder.git && cd blooder
blood pkg fetch
mkdir -p ~/.local/bin
blood build -o ~/.local/bin/blooder
```

## Use

```sh
blooder         # start in your home directory
blooder DIR     # start in DIR
```

| In the list | |
|---|---|
| `↑` `↓` `PgUp` `PgDn` `Home` `End` | Move |
| `Enter` or `→` | Open a directory or a text file |
| `←` or `Backspace` | Go to the parent directory |
| `Tab` | Go to the path bar, then `←` `→` and `Enter` |
| `c` / `x` / `v` | Copy / cut / paste |
| `n` / `N` | New file / new folder |
| `.` | Show or hide hidden files |
| `r` | Reload |
| `q` | Quit |

| In the viewer | |
|---|---|
| Arrows, `PgUp` `PgDn`, `g` `G` | Move |
| `Shift`+arrows, `v`, or drag the mouse | Select |
| `a` | Select everything |
| `c` or `Ctrl+C` | Copy the selection, or the current line |
| `Esc` | Back to the list, leaving the file open |
| `q` | Close the viewer |

`h` `j` `k` `l` also move, in both.

**Clipboard.** blooder uses `wl-copy` on Wayland and `xclip` on X11. Without them, it asks the terminal to do it (OSC 52), which also works over ssh in terminals that support it.

**Language.** blooder follows `LC_ALL`, `LC_MESSAGES`, `LANG` and `LANGUAGE`, and falls back to English. To try another one: `LC_ALL=es_ES.UTF-8 blooder`.

**Limits.** The viewer opens UTF-8 text up to 16 MB. There is no delete or rename yet.

## Contribute

See [CONTRIBUTING.md](CONTRIBUTING.md). Coding agents should start with [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE)
