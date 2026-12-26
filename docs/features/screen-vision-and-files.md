# Live Screen Vision & Reference Files (Windows)

Give Nova Chat real-world context by letting it **see what's on your screen** or **read your own PDFs, Office documents, and notes**—all privately on your PC by default.

---

## 1. Live Screen Vision

Available in **Conversation**, **Study & Screen**, **The Sparring Ring**, **Brain Arcade**, **Flow Radar**, and **All Features**.

With Screen Vision turned on, Nova can read error messages, explain charts, walk through math problems, review slide decks, or help answer questions shown during a call—without you ever having to copy-paste or upload screenshots manually.

### How to Turn Screen Vision On or Off
Use any of three quick methods:
1. Click the **👁 Eye button** right next to the message box (or next to the microphone when listening).
2. Press **`Ctrl+Alt+V`** from any app.
3. Right-click the system tray icon → **See screen ▸** and pick your mode:
   - **Off** — No screen capture.
   - **Live (see on ask & speech)** *(On-Ask)* — Looks at your screen only when you send a message or speak a question.
   - **Live Watch (proactive commentary)** — Same as Live, **plus** Nova quietly watches for meaningful screen changes and offers helpful commentary automatically (respecting your cooldown timer).

> **First-time local download:** If you use Nova's local Gemma 4 model, turning on Screen Vision for the first time automatically downloads the matching local vision projector (`mmproj`, **~945 MB**) to `%LOCALAPPDATA%\NovaChat\models`. You only download this once.

### Customizing Vision in **Settings → Vision**

| Setting | Default | What It Does |
|---|---|---|
| **Capture area** | `Full screen` | Choose **Full screen** (the monitor showing your active app) or **Active window only** (sharper text and keeps other windows private). |
| **Only attach screen when prompt asks about it** | **ON** | Smart filter! Keeps unrelated chats fast by skipping screenshots when your question clearly isn't about your screen (e.g., *"Give me a pasta recipe"*), while attaching your screen whenever you say *"this"*, *"my screen"*, *"this error"*, etc. |
| **Attach before & after frames** | **ON** | If your screen changes mid-sentence while you're typing or speaking, Nova attaches both the "before" and "after" views so it sees what changed! |
| **Include 1:1 zoomed crop around mouse cursor** | **OFF** | Adds a crisp magnified crop right around where your mouse is pointing—amazing for tiny spreadsheet cells, small UI buttons, or dense code. |
| **Image detail (max edge)** | `1024 px` *(512–1600 px)* | Higher pixels read smaller text better; lower pixels reply faster. |
| **Live Watch cooldown** | `6 s` *(3–30 s)* | Minimum wait between proactive commentary messages in **Live Watch** mode. |

### Privacy Guarantee
- Captured frames live **only in your PC's memory (RAM)** and are discarded right after the reply—they are never written to disk.
- Nova Chat's own floating overlay is excluded from every capture so Nova never gets confused by its own window.

---

## 2. Reference Files & Sources

Available in **Everyday Chat**, **Conversation**, **Study & Screen**, **The Sparring Ring**, **Brain Arcade**, **Flow Radar**, **Companion Lounge**, and **All Features**.

Upload your study notes, project specs, résumé, client contracts, or meeting handouts so Nova pulls accurate answers straight from **your** documents.

### Supported File Formats

| Category | Supported Extensions |
|---|---|
| **Documents & Slides** | `.pdf` *(selectable text)*, `.docx` *(Word)*, `.pptx` *(PowerPoint — slide-ordered)*, `.xlsx` *(Excel — sheet-ordered)*, `.odt`, `.odp`, `.ods` *(OpenDocument)* |
| **Web Pages** | `.html`, `.htm` *(visible text extracted cleanly)* |
| **Plain & Structured Text** | `.txt`, `.md`, `.csv`, `.json`, `.yaml`, `.yml`, `.xml`, `.properties`, `.log`, and other plain-text files |

> **Not supported:** Scanned image-only PDFs (no OCR yet) and legacy binary Office formats (`.doc`, `.ppt`, `.xls`—re-save those as `.docx`, `.pptx`, or `.xlsx`).

### Step-by-Step: Adding & Managing Files
1. Open **Settings → Files** (you can also jump here from the Product Tour's *"Add a file"* button).
2. Click **Add files...** and select one or more files from your PC.
3. Nova immediately checks each file and shows its status (readable character count, unreadable, or scanned PDF with no text).
4. **Live updates:** You don't need to re-upload a file after editing it! Nova automatically re-reads modified files before your next message.
5. **Source budget (`12,000` – `48,000` characters, default `12,000`):**
   - If your total files fit under the budget, Nova can read all of them.
   - If your files exceed the budget, Nova's smart **Source Librarian** automatically splits documents into passages and pulls only the **most relevant passages** matching your current question and recent conversation! *(Exceeding the budget also unlocks the **Source Scholar** achievement!)*
6. **Model file access:** Use the checkboxes at the bottom of **Settings → Files** to choose individually whether your **Base AI model** and each **Chained model** should read your uploaded files.
7. Click **Save**.

---

*Previous: **[Speech, Captions & Read Aloud](speech-and-audio.md)** &nbsp;|&nbsp; Next: **[All 11 App Modes Overview →](../modes/README.md)***
