# Settings Reference (Windows)

To open Settings, right-click the Nova Chat icon in your system tray and choose **Settings...** (or right-click the chat window if your tray icon is hidden).

Settings opens just below (or above) the chat window in a spacious `960×700` layout with rounded controls and a bordered left navigation rail so you can watch Appearance changes live as you slide controls.

- **Top Mode Banner:** Always displays your active mode, a **Tutorial** button to replay that mode's guided tour, and a **Switch Mode...** button.
- **Bottom Bar:** Shows your version (`Version 2.0.1 — up to date` or `Version X.Y.Z available`), an **Update** button, **Cancel** (discards unsaved changes and reverts live previews), and **Save**.
- **Adaptive Sidebar:** Nova hides Settings tabs that don't apply to your current App Mode so you aren't overwhelmed. Switch to **All Features** (or any mode that uses a feature) to see all **15** tabs.

---

## All 15 Settings Pages Explained

| # | Page | Shown In | What You Can Customize |
|---|---|---|---|
| 1 | **AI model** | All modes | Choose **On this PC** (local Gemma 4 model, install/pick `.gguf`/change download URL/delete model) or **Online API** (OpenAI, Anthropic Claude, Google Gemini, OpenRouter, Groq, or Other URL + API key + Model ID), plus **More models (optional)** to chain up to 6 extra models before the base model. |
| 2 | **Appearance** | All modes | **Font** (default `Segoe UI`), **Bold / Italic / Underline**, **Text size** (`9–24 pt`, default `13 pt`), **Reply bubble width** (`50–100%`, default `70%`), separate opacity sliders for **Window** (`40%`), **Chat bubble** (`60%`), and **Input box** (`60%`), **Animated tray icon** (in supported modes), **Hide tray icon** (requires a Show/Hide shortcut), and **Reset to defaults**. *Live previewed.* |
| 3 | **Position** | All modes | **Chat window** alignment (`Top`, `Center`, `Bottom`) and mode (`Fixed` or `Dynamic`). **Reply bubble** alignment (`Left`, `Center`, `Right`) and mode (`Fixed` or `Dynamic`). *(Locked to Fixed in Conversation mode.)* |
| 4 | **Input** | Speech-enabled modes | Choose **Typing**, **Speech**, or **Speech only**. Configure **Listen to** (PC audio vs. microphone), **Device**, **Language spoken** (`Detect automatically` + 11 languages), **Speech model** (`Small`, `Medium`, `Large`), **Responsiveness** (`Immediate`, `Balanced`, `Patient`), **Custom words** (up to 300 chars), **Live captions** + **Translate captions to**, and **Meeting Notes → Save full transcript**. |
| 5 | **Voice** | Read Aloud modes | Turn **Read replies aloud** on/off, pick **System voice** (installed Windows SAPI voices) or **Kokoro AI (Local Neural)** (optional ~135 MB on-demand download with 53 offline voices across 9 languages, language filter, Cancel/Resume/Delete), click **▶ Test voice** for a live preview, and adjust reading **Speed** (`Very slow` `-2` to `Very fast` `+2`, default `Normal` `0`). |
| 6 | **Vision** | Vision-enabled modes | Choose **Mode** (`Off`, `Live (On-Ask)`, `Live Watch`), **Capture area** (`Full screen`, `Active window only`, or `Selected region`), **Capture method** (`Standard capture (Recommended)` vs. `Fast direct capture`), **Snap & Explain** (`Instant capture (Recommended)` vs. `Drag to snip region first` — solves or explains what is on screen in one press, plus a customizable **Default prompt** up to 300 chars that adapts automatically to your active App Mode when left blank), **Only attach screen when prompt asks about it** (with `/see` override), **Attach before & after frames**, **Include 1:1 zoomed crop around mouse cursor**, **Supplement screenshots with local OS text recognition (OCR)**, **Image detail** (`512–1600 px`, default `1024 px`), **Online API image detail** (`Auto`/`Low`/`High`), **Live Watch** cooldown, **Custom focus** goal, **Pause during fullscreen video or apps**, Online API min cooldown & hourly cap, **Privacy guard** (excluded apps & title keywords with Reset), and local vision projector (`mmproj`) status + **Choose mmproj file...** / **Reset to auto**. *(When Chain Models are configured, On-Ask, `/see`, attachments, pinned/snipped frames, and Snap & Explain follow your **Chain flow** mode: every stage receives screenshots in **Message + previous reply**, or only the first upstream model in **Previous reply only**.)* |
| 7 | **Shortcut** | All modes *(sections filtered per mode)* | Customize every global shortcut (Click-through, Show/Hide, Previous/Next reply, Microphone, See screen, Snap & Explain, Focus Buddy, Quick Ask + Default Preset, Stop speaking, and Flow Radar's Brain Dump shortcut, away minutes, energy check-in hours, and Golden Window alerts). Every active shortcut must be unique. |
| 8 | **Instructions** | All modes | Edit the **Instructions** specifically for your **current App Mode** (each mode stores its own custom instructions independently!). Toggle **Base AI model — Read uploaded files** or click **Use the default instructions** to restore that mode's built-in persona. |
| 9 | **Files** | File-enabled modes | Add or remove reference files (PDF, Word, PowerPoint, Excel, OpenDocument, HTML, Markdown, CSV, JSON, text), adjust **Source budget** (`12,000–48,000 chars`, default `12,000`), and control **Model file access** individually for the base model and each chained model. |
| 10 | **Activity** | Activity-enabled modes | Opt-in **Track my activity** (asks for consent first), **Capture window titles** (off by default on Windows), **Let the AI use my activity when I ask about it** (Smart Intent), **Polling interval** (`1–60 s`, default `5 s`), **Keep records for** (`1–365 days`, default `30 days`), and **Delete all activity data**. *Saves immediately.* |
| 11 | **Focus** | Focus-enabled modes | Turn **Focus Buddy** on/off *(always on in Focus & Habits and Boss Arena)*, **Session length** (`5–90 min`, default `25 min`), **Nudge delay** (`1–30 min`, default `3 min`), **Nudge style** (`Gentle`, `Snarky`, `Drill Sergeant`), **Distraction apps** list, **Post an AI recap**, plus **Morning Brief** on/off and 24-hour **Brief time** (default `08:00`). |
| 12 | **Play** | Play-enabled modes | Toggle individual Play & Mastery tools across **Game Layer**, **Productivity & Flow**, **Skill Builders**, and **Fun & Companion** (including opt-in **Commitment Contracts** and **Nova Cameos** with daily cap `1–5`). Features locked on by your current mode show `(Managed by <Mode>)`. |
| 13 | **System** | All modes | Toggle **Run Nova Chat at startup** (launches Nova when you sign into Windows). Displays live status notes if disabled in Windows Task Manager → Startup Apps or if running a portable/custom-profile copy. |
| 14 | **Other** | All modes | **App Mode** switcher + `Remember my choice (don't ask at startup)`. **Product Tour** completion tracker (`X of 11 mode tours completed`), first-visit toggle, **Tutorial** button, and **Reset all mode tours**. **Speech processing** (`GPU (Recommended)` Vulkan vs. `CPU`). **Show achievements** toggle. |
| 15 | **About** | All modes | Shows version (`v2.0.1`), **Owned by VLT** badge, highlights, runtime/platform info, open-source acknowledgements (including `llama.cpp`, `Whisper`, `Kokoro-82M`, `sherpa-onnx`, and `eSpeak NG`), plus one-click **Copy system info** (handy when asking for support!) and **Open data folder**. |

---

## Updating Nova Chat

Every time you open **Settings**, Nova automatically checks the public Windows releases page in the background:
- If you are on the newest version, the footer says **`Version 2.0.1  —  up to date`**.
- If a newer release is available, the **Update** button lights up. Click **Update** to download the new `NovaChat-<version>-win-x64-setup.exe` installer and launch it automatically. The installer closes your running Nova Chat, updates the files cleanly (keeping all your chats, settings, and models intact), and offers to relaunch the new version.

---

*Previous: **[Shortcuts & Commands](shortcuts-and-commands.md)** &nbsp;|&nbsp; Next: **[Privacy & Data →](privacy-and-data.md)***
