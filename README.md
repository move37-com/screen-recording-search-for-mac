# Screen recording app with search for Mac: Raycast commands for your screen history

Search what was on your Mac's screen from anywhere, without opening a terminal. These are [Raycast](https://www.raycast.com/) script commands for [ReMynd](https://remyndai.com), a desktop app that gives your computer a photographic memory, for you and your AI agents.

ReMynd records the window you're working in and reads the text on it with Apple Vision, on your Mac. These commands call the `remynd` CLI that ships inside the app.

| Command | What it runs |
| --- | --- |
| Search Screen History | `remynd search "<words>"` |
| What Was On Screen At | `remynd moment "<time>"` |
| Where Did I Leave Off | `remynd recent` |
| What Did I Do Today | `remynd day <today>` |
| Time By App This Week | `remynd apps 7` |

## Set up

1. [Download ReMynd for Mac](https://remyndai.com/), install it, and grant screen-recording permission. There is nothing to search until it has been recording. ReMynd captures from the moment you install it; it cannot recover earlier work.
2. In ReMynd, open **Settings → Integrations** and turn on the **Claude** switch or the **Codex & ChatGPT** switch. That installs the CLI at `~/.local/bin/remynd`.
3. Check it in Terminal:

   ```bash
   ~/.local/bin/remynd status
   ```

4. In Raycast, open **Extensions → Script Commands → Add Directories** and add this repo's `raycast/` folder.

The scripts call `~/.local/bin/remynd` by full path, because Raycast does not read your shell's PATH. Set `REMYND` in a script if yours lives elsewhere.

## Use it

Open Raycast and type:

- `search screen` then the words you remember, for example `stripe webhook`
- `what was on screen at` then a time, for example `yesterday 14:30` or `2026-11-24 09:15`
- `where did i leave off`
- `what did i do today`
- `time by app`

Results open in Raycast's full output view. Copy what you need from there.

## Search tips

- Start with a few specific words, then drop words if there are no hits.
- Hits are newest first, one line per hit: `YYYY-MM-DD HH:MM:SS  text`. Paste a timestamp into **What Was On Screen At** to read around it.
- `search` does not take a date range. For one day, use **What Did I Do Today**, or run `remynd day YYYY-MM-DD` in Terminal.
- OCR can be messy, and a timestamp is when something was on screen, not when the event it describes happened.

## Privacy

- Reading your history with the CLI does not upload it. Recordings are stored on your computer by default, and ReMynd does not sell user data.
- Optional sync stays off until you turn it on.
- By default, credential-shaped strings (API keys, tokens, `password=` values, card numbers) are redacted in CLI text. Screen frames are not redacted.
- You can pause recording and exclude apps in ReMynd. More: [remyndai.com/security](https://remyndai.com/security/).

## See also

- [remynd-cli-examples](https://github.com/move37-com/remynd-cli-examples): the same commands in a terminal.
- [remyndai.com/cli](https://remyndai.com/cli/)

## License

The example files in this repo are MIT licensed. ReMynd itself is a separate app from [remyndai.com](https://remyndai.com/).
