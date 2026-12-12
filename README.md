# Prompt or Application Advisor

Should the tool you have in mind be **a prompt** you use with an AI assistant, or **an application** you build? Describe the tool, and the advisor recommends one, with reasons and the pros and cons of each.

The answer turns on one question: **is the tool's value in judgment or in guarantees?**

- **Judgment:** reading, weighing, drafting, critiquing, with a person reviewing each result. This favors a prompt.
- **Guarantees:** the same steps every time, running unattended, touching systems or sensitive data, keeping a record, serving many people consistently. This favors an application.

Often the right answer is **both**, or **a prompt now and an application later**. The advisor will say so when that fits.

## What you get

For each tool you describe, the advisor gives:

- A recommendation: prompt, application, both, or prompt now and application later.
- How confident it is.
- The factors that decided it, such as data sensitivity, keys and system access, actions, need for consistency and who maintains it.
- Pros and cons of each option for this tool.
- A suggested starting shape.
- What would change the answer.
- Safety notes when sensitive data, credentials or actions are involved.

If your description leaves out something that matters, it asks up to three short questions first.

To discuss another tool in the same conversation, say "start over" or "new tool". The advisor sets the earlier tool aside and, if it can read the prompt file, rereads it to pick up any changes. Earlier messages still sit in the conversation, though, so for a completely clean start, open a new conversation (or double-click the launcher again).

## From recommendation to a ready-to-use prompt

When the recommendation is a prompt (or both, or a prompt now and an application later), the advisor offers to write the prompt for you. In any AI assistant, you get it in a block you can copy.

If the advisor can create files, as it can when you open it with the launcher below, it also offers to set up a ready-to-use folder for the new prompt. It asks you to confirm the folder's name and location first, then creates:

- `Prompt.md`: the new prompt.
- `README.md`: what it does, how to use it, its limits and any safety notes.
- `Ask the Advisor.app`, `Ask the Advisor.bat` and `launcher/`: the same launcher tooling as here, copied unchanged (all but `new-prompt-folder.sh`, which only the advisor needs), so double-clicking opens a Claude session for the new prompt.
- `.gitignore`: keeps a `private/` folder, for your own documents and results, out of git.

It never changes files in the advisor's folder, never overwrites an existing folder, and doesn't create a git repository or commit unless you ask.

You can also set up a folder yourself:

```bash
bash launcher/new-prompt-folder.sh ../my-new-prompt
```

Then add your `Prompt.md` (and a `README.md`) to it.

## How to use it

### Option 1: any AI assistant

1. Open [`Prompt.md`](Prompt.md).
2. Copy everything below the horizontal line.
3. Paste it into the assistant of your choice. It can go in as a system prompt, custom instructions, project instructions or your first message.
4. Describe the tool you have in mind.

The prompt doesn't depend on any particular AI product.

### Option 2: one click into Claude (Claude desktop app)

These launchers open a new Claude session with the advisor ready. Claude asks you to confirm the folder, and the first message is typed in for you. Nothing is sent until you press Enter.

- **Mac:** double-click **`Ask the Advisor.app`**.
- **Windows:** double-click **`Ask the Advisor.bat`**.

Keep the launcher in the same folder as the prompt file. You need the [Claude desktop app](https://claude.ai/download); if it isn't installed, the launcher offers to take you to the download page.

**Mac: the first time you open the app.** The app is signed only for the computer it was built on, so macOS may refuse to open a copy downloaded from GitHub. You can get past this in either of two ways:

- Right-click (or Control-click) the app, choose **Open**, then confirm. If that doesn't work, go to **System Settings → Privacy & Security** and click **Open Anyway**.
- Or build the app yourself. It takes a few seconds and needs nothing installed:

  ```bash
  bash launcher/build.sh
  ```

## Changing the advisor

Everything about the advisor lives in `Prompt.md`: how it opens the conversation, its criteria, its output format and its examples. The launchers only point Claude at that file. They read it each time they open, so you don't need to rebuild anything after editing it.

## Use the launcher for your own prompt

The launcher isn't tied to this advisor. It works with any prompt:

1. Put your prompt in a folder, either as `Prompt.md` or as the only `.md` file there besides `README.md`.
2. Copy the launcher into that folder: `Ask the Advisor.app` on Mac, `Ask the Advisor.bat` on Windows.
3. Rename the launcher to suit your prompt, for example "Review My Proposal". The name is shown in its messages.
4. Optionally, add a `first-message.txt` with the exact first message you want. Without one, the launcher sends a standard message: read the prompt file, follow everything below its horizontal line (or the whole file if it has none), change no files, then begin as the instructions say, or, if they don't say how to begin, briefly say what it can help with and ask how to start.

Double-clicking the launcher then opens a new Claude session for your prompt. It's best to keep everything, including how the conversation should open, in the prompt file itself, as this advisor does. That way the prompt works the same way when it's pasted into any other AI assistant.

How it picks the prompt file:

- If the folder has a `Prompt.md` (any capitalization, so `PROMPT.md` works too), it uses that.
- Otherwise, if there is exactly one other `.md` file besides `README.md`, it uses that.
- If there are none, or several, it explains what to do and opens nothing.

It looks only in its own folder, not in subfolders.

On a Mac you can also build a launcher with its name already set:

```bash
bash launcher/build.sh "Review My Proposal"
```

## What's here

| File | What it is |
|---|---|
| `Prompt.md` | The advisor prompt, for any AI assistant. |
| `Ask the Advisor.app` | Mac launcher for the Claude desktop app. It works with any prompt. |
| `Ask the Advisor.bat` | Windows launcher for the Claude desktop app. It works with any prompt. |
| `launcher/open-prompt.sh` | What the Mac launcher runs. It finds the prompt and the first message, then builds the `claude://code/new` link that opens Claude. |
| `launcher/main.applescript` | Source for the Mac launcher. |
| `launcher/build.sh` | Rebuilds the Mac launcher with macOS's built-in tools. |
| `launcher/new-prompt-folder.sh` | Sets up a new prompt folder with the launcher tooling copied in. The advisor uses it; you can too. |

If you change how the launchers choose the prompt file or word the standard message, change both `launcher/open-prompt.sh` (Mac) and `Ask the Advisor.bat` (Windows), then rebuild the Mac app with `bash launcher/build.sh`.

## How the launchers work

They use the Claude desktop app's link format, `claude://code/new?folder=…&q=…`. It opens a new session on a folder with a first message typed in. The prompt stays in its file. Claude reads it from the folder, which keeps the link short whatever the prompt's length.

## Status

- The prompt has been written but not yet tried across many tools or with different AI assistants.
- The Mac launcher was tested with a stand-in for opening the link. That test checked how it picks the prompt file (`Prompt.md` in any capitalization, a single `.md` file, none, several, a name with accents), the standard and custom first messages, and the link's encoding. Nobody has double-clicked it yet.
- The Windows launcher has not been tested on Windows.

Feedback and examples of tools where the advice was right or wrong are welcome.

## License

Not yet chosen.
