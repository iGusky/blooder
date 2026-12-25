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
 Esc files · e edit · o other editor · c copy · v select · a all · q close
```

- **Clickable path bar.** Jump to any directory above you with the mouse or the keyboard.
- **Copy, cut and paste** files and whole directories. They never overwrite anything: a taken name becomes `notes (copy).txt`.
- **Text viewer** beside the list, with selection and copy to the clipboard. It keeps its place while you browse.
- **Text editor** with undo, one key away (`e`) so that reading a file never changes it by accident. It won't save over changes another program made, and asks before dropping yours.
- **Works with your other programs.** Pictures, PDFs and the like open in the system's usual program, and `o` opens a file in the editor you choose.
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
| `Enter` or `→` | Open a directory or a file |
| `o` | Open the file in your other editor |
| `O` | The same, choosing the editor again |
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
| `e` | Edit |
| `o` / `O` | Open in your other editor / choose it again |
| `Esc` | Back to the list, leaving the file open |
| `q` | Close the viewer |

`h` `j` `k` `l` also move, in both.

In the viewer and the editor, the wheel scrolls the text. For long lines, scroll sideways with a touchpad or a tilting wheel, or with `Shift`+wheel if your terminal passes it on.

| In the editor | |
|---|---|
| Arrows, `PgUp` `PgDn` `Home` `End`, `Ctrl+Home` `Ctrl+End` | Move; with `Shift`, select |
| `Ctrl+S` | Save |
| `Ctrl+Z` / `Ctrl+Y` | Undo / redo |
| `Ctrl+A` | Select everything |
| `Ctrl+C` / `Ctrl+X` | Copy / cut the selection, or the current line |
| Your terminal's paste key, usually `Ctrl+Shift+V` | Paste |
| `Esc` | Stop editing |

**Other programs.** Text files, web pages (`.html`) included, open inside blooder. Everything else opens in the system's usual program, and so do pictures written as text, such as `.svg`. If there's no program for a file, the desktop's own dialog asks for one, just for that time.

The first time you press `o`, the same dialog asks for your editor. blooder remembers it in `~/.config/blooder/editor`, and `O` changes it. All this needs a graphical desktop, the `gio` and `gdbus` commands (part of GLib), and for the dialog, the GNOME, KDE or GTK backend of `xdg-desktop-portal`. Without a desktop, as over ssh, `.svg` files open as text.

**Clipboard.** blooder uses `wl-copy` on Wayland and `xclip` on X11. Without them, it asks the terminal to do it (OSC 52), which also works over ssh in terminals that support it.

**Language.** blooder follows `LC_ALL`, `LC_MESSAGES`, `LANG` and `LANGUAGE`, and falls back to English. To try another one: `LC_ALL=es_ES.UTF-8 blooder`.

**Limits.** The viewer and the editor open UTF-8 text up to 16 MB. The editor refuses files with several hard links, or with another owner or group, because saving would change that. Access control lists and extended attributes may not survive a save. There is no search yet. There is no delete or rename yet.

## Contribute

See [CONTRIBUTING.md](CONTRIBUTING.md). Coding agents should start with [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE)
