# Contributing to blooder

Bug reports, translations and code are all welcome, in English or Spanish.

## Translations

You don't need to know Blood. [docs/TRANSLATING.md](docs/TRANSLATING.md) explains every step, for people and for coding agents.

## Code

1. Install [Blood](https://github.com/anomalyco/blood#get-started) and Clang 16 or newer. `package.blood` pins the Blood version, and `blood` downloads it if you have another one.
2. Run `blood pkg fetch` once, to download the packages blooder depends on.
3. Try your change with `blood run`.
4. Before you send it, run all three:

   ```sh
   blood check
   blood test
   blood lint
   ```

   `blood lint` also reports advice about the packages blooder depends on. Only what it says about files in `src/` matters here.

[AGENTS.md](AGENTS.md) describes how the code is organized and the rules it keeps. Please add a test for anything you fix or add: they run in memory, without a terminal.

For a large change, open an issue first so we can agree on it.

## Reporting a bug

Say what you did, what you expected and what happened. Include your system, your terminal and the output of `blood --version`. If files were lost or changed by mistake, say so in the title.

By contributing you agree that your work is released under the [MIT license](LICENSE).
