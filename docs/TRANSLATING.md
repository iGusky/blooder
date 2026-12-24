# Translating blooder

A language is one file, `src/locales/CODE.blood`. The context for each text (where it appears, what it means, how long it can be) is the comment above its name in `enum Text`, in `src/i18n.blood`. **Read those comments first**: `src/locales/en.blood` alone isn't enough to translate well.

## Add a language

This example adds French, `fr`.

1. Copy `src/locales/en.blood` to `src/locales/fr.blood`. Rename the functions `en` and `en_amount` to `fr` and `fr_amount`, including where they are called, and change the first comment.
2. Translate the text between quotes.
3. In `src/i18n.blood`, at the three places marked `NEW LANGUAGE`:
   - add `Fr` to `enum Lang`;
   - add `.Fr` to `LANGS`, and raise the number in `[Lang; 2]` by one;
   - add `.Fr => "fr",` to `Lang.code`, and `.Fr => blooder.locales.fr(t),` to `Lang.text`.
4. Run `blood check`, then `blood test`. The tests cover every language by themselves.
5. Look at it: `LC_ALL=fr_FR.UTF-8 blood run`. Open a file, press `Tab`, press `n`, and copy something.
6. Add the language to the list in `README.md`.

For a regional variant use a code such as `pt_br`, and a function of the same name. It wins over `pt` for users of that region.

## Rules

- **Keep `${name}`, `${what}`, `${why}`, `${n}`** exactly as they are. Move them wherever your grammar needs them.
- **Don't change key letters.** `c copy` can become `c copier`, but the key is still `c`. A key's name can change to what local keyboards print, such as `Shift` to `Mayús`.
- **Respect the limits in the comments.** They are counted in terminal cells; Chinese, Japanese and Korean characters take two. If a key hint doesn't fit, shorten the actions and keep every key.
- **Plurals:** English and Spanish only separate 1 from the rest. If yours has more forms, add the conditions you need: `.Items(n) => if n == 1 { ... } else if n < 5 { ... } else { ... }`.
- **`CopyWord` goes into file names**, so it must be a single plain word.
- **Tone:** short and neutral. Say what happened, without exclamation marks or apologies.

## When something fails

| Message | Cause |
|---|---|
| `blood check` says a `match` doesn't cover a variant | That text is missing in the language file it names |
| "every text exists in every language" fails | A text is empty, has spaces at the ends, or lost its `${...}` |
| "texts with a fixed space fit in it" fails | A key hint or dialog text is too long |
| "the key hints name the real keys" fails | A key is missing from a hint or was translated |
