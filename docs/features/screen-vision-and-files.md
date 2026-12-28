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
3. Right-click the system tray icon → **See screen ▸** to pick your mode, capture area, or quick capture actions:
   - **Mode:** **Off**, **Live (see on ask & speech)** *(On-Ask)*, or **Live Watch (proactive commentary)** (watches quietly for meaningful screen changes and offers helpful commentary automatically, respecting your cooldown and rate limits).
   - **Capture area:** **Capture full screen**, **Capture active window only**, or **Capture selected region**.
   - **Quick actions:** **Snap & Explain** (`Ctrl+Alt+E`), **Snip screen region...**, and **Pin current screen** *(flips to **Unpin screen** when active)*.

> **First-time local download:** If you use Nova's local Gemma 4 model, turning on Screen Vision for the first time automatically downloads the matching local vision projector (`mmproj`, **~945 MB**) to `%LOCALAPPDATA%\NovaChat\models`. You only download this once.

### Snap & Explain (One-Press Solve-First Screen Action)

Need an instant answer or solution to a visible question, math/coding problem, exercise, error message, chart, or slide without switching windows or typing a prompt?

1. Press **`Ctrl + Alt + E`** from any app—or right-click the system tray icon and choose **See screen ▸ Snap & Explain**.
2. Nova treats the attached screenshot itself as the primary prompt:
   - **Solve-first intelligence:** Nova directly solves or answers any visible question, math/coding problem, exercise, or error (including in **Conversation** mode with concise talking points), and clearly identifies/explains what is shown when there is nothing to solve—while obeying all of your active **Settings → Instructions**.
   - **Direct answers on normal prompts too:** When you type or speak your own question with Screen Vision active (outside Snap & Explain), screenshots and local OCR are placed ahead of your question so Nova answers your exact prompt directly using the screen as context rather than defaulting to narrating the screen.
   - **Works even when See Screen is Off:** Snap & Explain never overwrites your saved See Screen mode (`Off`, `On-Ask`, or `Live Watch`).
   - **Preserves your draft:** Any unfinished text already sitting in Nova's input box stays untouched.
   - **Respects Click-Through focus:** When **Click-Through** is turned on, Snap & Explain slides Nova into view—and returns from region snipping—without stealing keyboard focus from the app you're using.
   - **Instant capture vs. Drag to snip:** Open **Settings → Vision → Snap & Explain** to choose **Instant capture (Recommended)** (uses your configured **Capture area** and **Capture method** to solve or explain what is on screen in one press) or **Drag to snip region first** (opens the region-snip overlay and sends as soon as you release the mouse).
   - **Mode-aware & custom Default prompt:** Leave **Default prompt** blank in **Settings → Vision** to automatically tailor the solve-first prompt to your active App Mode (for example, step-by-step problem solving in **Study & Screen**, solve + concise talking points in **Conversation**, pushback & talking points in **The Sparring Ring**, solve + quick recall check in **Brain Arcade**, or resolving blockers + next step in **Flow Radar**)—or write your own prompt (up to 300 characters).
   - **Shortcut & privacy checks:** Customize or clear the shortcut in **Settings → Shortcut** (with automatic conflict checks). Snap & Explain honors **Privacy Guard**, **Hide from Screen Sharing**, and the one-time Online API cloud reminder (including when an online **Chain Model** receives screenshots). *(If your local base model handles vision and you haven't loaded vision yet in this session, turn on **See screen** once so the local `mmproj` vision projector downloads and loads—unless an online or external vision Chain Model is handling images first.)*

### Region Snipping, Pinned Screens, Image Paste & `/see`

- **Snip Screen Region (`See screen ▸ Snip screen region...`):** Opens a translucent crosshair overlay across your monitors (hidden from screen sharing). Drag a rectangle over any chart, formula, error log, or diagram—press **`Esc`** or **right-click** to cancel. Nova immediately attaches that snipped image to your next message and remembers the rectangle if you use **Selected region** mode.
- **Pin Current Screen (`See screen ▸ Pin current screen`):** Captures your current view once and pins it as a rounded **`📌 Screen pinned ×`** pill above the message box. Now you can switch to another app and keep asking follow-up questions about that pinned screen until you click the **`×`** pill or **Unpin screen**.
- **Paste or Drag-and-Drop Images (Up to 3):** Press **`Ctrl + V`** to paste a screenshot from your clipboard—or drag and drop `.png`, `.jpg`, `.jpeg`, `.webp`, or `.bmp` files straight onto the message box. A rounded removable **`🖼 N image(s) attached ×`** pill appears above the input box. *(If you press `Enter` with images attached and an empty text box, Nova automatically describes and helps with the attached image(s).)*
- **Force Screen Attachment (`/see`):** Start any prompt with **`/see`** (for example, `/see check my formatting`)—or send **`/see`** on its own—to guarantee a live screen capture is attached even when *"Only attach screen when prompt asks about it"* is checked.
- **Chain Model Vision Routing & Automatic Fallback:** When **Chain Models** are configured in **Settings → AI model → More models (optional)**, screenshots and images from **Live (On-Ask)**, `/see`, pasted/dropped images, pinned screens, region snips, and **Snap & Explain** follow your **Chain flow** setting:
  - In **Message + previous reply** *(default)*, every chain stage and your base model receive your message, the prior reply, and any attached screenshots.
  - In **Previous reply only**, only the **first (furthest upstream) chain model** receives your message and screenshots, passing its visual findings down to downstream models and your base model without duplicating image uploads.
  - If a stage doesn't support images, Nova automatically retries it as text-only (and falls back to the base model when needed, without false warnings if an earlier chain model already inspected the screen). *(**Live Watch** stays fast on your base model, and setups without chain models send all screenshots directly to your base model.)*
- **Online API Notice & Text-Only Fallback:** The first time you send a screenshot or image to any Online API stage receiving screenshots (your base model and/or online Chain Models), Nova displays a one-time reminder listing those services. If no receiving model supports images, Nova retries automatically using text only and notes it at the top of the reply.

### Customizing Vision in **Settings → Vision**

| Setting | Default | What It Does |
|---|---|---|
| **Capture area** | `Full screen` | Choose **Full screen** (the monitor showing your active app), **Active window only** (sharper text and keeps other windows private), or **Selected region** (captures only the rectangular area you snip). |
| **Capture method** | `Standard capture (Recommended)` | Choose **Standard capture (Recommended)** for compatible desktop capture across all screens and apps, or **Fast direct capture** to capture active windows directly from Windows' compositor (cleaner for covered windows, with automatic desktop fallback). |
| **Snap & Explain behavior** | `Instant capture (Recommended)` | Choose **Instant capture (Recommended)** to capture your configured capture area and solve or explain what is on screen in one press, or **Drag to snip region first** to draw a box around the exact area you want before sending automatically on release. |
| **Snap & Explain default prompt** | *(Blank — adapts per mode)* | Optional custom prompt (up to 300 characters) sent whenever you trigger **Snap & Explain**. Leave blank to automatically adapt to your active App Mode. |
| **Only attach screen when prompt asks about it** | **ON** | Smart filter! Keeps unrelated chats fast by skipping screenshots when your question clearly isn't about your screen (e.g., *"Give me a pasta recipe"*), while attaching your screen whenever you reference it (including multilingual visual cues) or start with **`/see`**. |
| **Attach before & after frames** | **ON** | If your screen changes mid-sentence while you're typing or speaking, Nova attaches both the "before" and "after" views so it sees what changed! |
| **Include 1:1 zoomed crop around mouse cursor** | **OFF** | Adds a crisp magnified crop right around where your mouse is pointing—amazing for tiny spreadsheet cells, small UI buttons, or dense code. |
| **Supplement screenshots with local OS text recognition (OCR)** | **OFF** | Opt-in local OCR powered by Windows' built-in OCR engine (`Windows.Media.Ocr`). Extracts tiny code, numbers, and error text right on your PC to help the model read fine details without uploading extra data. |
| **Image detail (max edge)** | `1024 px` *(512–1600 px)* | Higher pixels read smaller text better; lower pixels reply faster. |
| **Online API image detail** | `Auto` | *(Shown for Online APIs)* Choose **Auto**, **Low — faster & cheaper**, or **High — sharper text** to balance token cost and text clarity. |
| **Live Watch cooldown** | `6 s` *(3–30 s)* | Minimum wait between proactive commentary messages in **Live Watch** mode. |
| **Custom focus (optional)** | *(Blank, up to 300 chars)* | Tell **Live Watch** exactly what to watch for (e.g., *"Only alert me when a compiler error or new quiz question appears"*). |
| **Pause Live Watch during fullscreen video or apps** | **ON** | Automatically pauses proactive commentary while watching fullscreen videos, presentations, or playing games. |
| **Online API min cooldown & hourly cap** | `20 s` *(5–120 s)* / `30/hr` *(5–120/hr)* | *(Shown for Online APIs)* Protects against runaway cloud API costs during proactive **Live Watch** monitoring. |
| **Privacy guard** | **ON** | Automatically pauses screen capture whenever a sensitive app or private window is active. Customize comma-separated **Excluded apps** (pre-filled with password managers like `1Password`, `Bitwarden`, `KeePass`, `KeePassXC`, `LastPass`, `Dashlane`, `ProtonPass`, `NordPass`, `RoboForm`, `Enpass`) and **Excluded title keywords** (`InPrivate`, `Incognito`, `Private Browsing`, `Private Window`, `.env`, `Password`, `Passkey`, `2FA`, `Authenticator`), with one-click **Reset** buttons. |
| **Local vision projector (`mmproj`)** | Auto-resolved | Automatically matches the built-in Gemma 4 projector or a compatible local projector for custom GGUF models (preventing crashes from mismatched projectors). Click **Choose mmproj file...** to pick a specific `.gguf` projector manually, or **Reset to auto**. |

### Privacy Guarantee
- Captured frames and local OCR text live **only in your PC's memory (RAM)** and are discarded right after the reply—they are never written to disk or saved to chat history.
- Nova Chat's own floating overlay (including the region-snip overlay) is excluded from every capture, and **Privacy Guard** pauses capture automatically for password managers and private windows.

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
