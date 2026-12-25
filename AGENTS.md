# blooder

A terminal file explorer, written in Blood. This is a Blood package (`package.blood` + `.blood` files).

Blood is newer than most models' training data, so don't guess its syntax. Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, `blood guide ui` for the `tui` package, and `blood guide list` for all topics.

## Commands

- `blood pkg fetch` once after cloning; without it nothing else runs.
- `blood check` and `blood test` after every edit (both auto-sync disk), and `blood lint` once at the end.
- `blood run -- DIR` needs a real terminal. To see the program from a script, run it inside `tmux` and read it with `tmux capture-pane -p`.

## Layout

| File | Holds |
|---|---|
| `src/main.blood` | Startup: language, first directory, terminal loop |
| `src/app.blood` | `App`, the whole state, and what each key and click does |
| `src/view.blood` | Drawing. Nothing here touches the disk |
| `src/viewer.blood` | The text viewer: cursor, selection, scrolling |
| `src/editor.blood` | Changing the viewer's text: typing, deleting, undo |
| `src/ops.blood` | File operations, and saving |
| `src/owners.blood` | The `Owners` service: whether a file can be replaced without changing its owner or cutting a hard link |
| `src/programs.blood` | Opening files in other programs: installed programs, the preferred editor, the system's dialog |
| `src/clipboard.blood` | The `Clipboard` service |
| `src/i18n.blood` | Every visible text with its context, and language detection |
| `src/locales/*.blood` | One file per language |
| `src/*_tests.blood` | Tests |

## Rules

- **Never lose the user's files.** No operation overwrites anything: a taken name gets a new one (`free_name`). A move between disks removes the original only after the whole copy succeeded.
  - The one exception is saving from the editor (`save_text`). It writes a copy beside the file and renames it over the original only once it's complete, and refuses if the file no longer has the contents that were opened.
- **Unsaved changes exist only in `Mode.Edit` and `Mode.Leave`.** Anything that leaves the editor goes through `may_leave`, which asks first. There, no key may answer `.None` to Ctrl-C: it quits.
- **No visible text outside `src/locales/`.** Add a variant to `Text` in `src/i18n.blood`, with a comment saying where it appears and how much room it has. Then write it in every language, and add it to `samples()` or `named()` in `src/i18n_tests.blood`. The compiler reports any language that lacks it.
- **Show names from the disk with `text_untrusted`**, never `text`: they can hold terminal escapes.
- **`App` never runs or waits for another program.** It adds a `Job` to `app.jobs`, a worker in `src/main.blood` does it, and the answer arrives as a `Msg`. It can arrive in any mode, so handling one never changes `app.mode`.
- **Tests use `std.sys.MemFs`, `Clipboard.InFile` and `Owners.Mine`**, so they never touch the real disk or clipboard. The exceptions are the tests that need real links and permissions, which work in a `TempDir`.
- Code, comments and documentation are in English.

## Common tasks

- **Add or fix a translation:** follow `docs/TRANSLATING.md`.
- **Add a key:** handle it in `list_key`, `crumb_key`, `viewer_key` or `edit_key` (`src/app.blood`), name it in the matching `Hints...` text if there's room, add it to the tables in `README.md`, and test it with `press`.
- **Release:** set `version` in `package.blood`, add a `## VERSION` section to `CHANGELOG.md`, run `blood pkg lock`, and once that is on `main` push the tag `vVERSION`. `.github/workflows/release.yml` does the rest, with `tools/package-linux.sh`.
