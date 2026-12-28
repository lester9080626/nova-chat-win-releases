# Everyday Basics (Windows)

This guide covers the core controls you'll use in every single Nova Chat mode—understanding the floating chat window, using the System Tray menu, hiding Nova on command, managing past chats, and running interactive tours.

---

## 1. Anatomy of the Floating Chat Window

Nova Chat is designed as a sleek, distraction-free overlay that floats at the top (or center/bottom) of your screen without taking up a slot in your taskbar or `Alt+Tab` switcher.

```text
┌──────────────────────────────────────────────────────────────────────────────┐
│  [Show prompt ▾]                                     [Markdown | Plain text] │
│  ┌────────────────────────────────────────────────────────┐                  │
│  │ Responder  •  2:15 PM                                  │             [▲]  │
│  │ Here is your latest reply. Long replies scroll right   │             [▼]  │
│  │ inside this translucent bubble.                        │                  │
│  │                                             [📋] [↻]   │                  │
│  └────────────────────────────────────────────────────────┘                  │
│ ──────────────────────────────────────────────────────────────────────────── │
│  ╭─────────────────────────────────────────────────────────╮                 │
│  │ Write something…                                        │ [👁] [🎤] [➤]   │
│  ╰─────────────────────────────────────────────────────────╯                 │
│  Press Enter to send  •  Shift + Enter for a new line    ● Hidden from...    │
└──────────────────────────────────────────────────────────────────────────────┘
       ▲                                                              ▲
  Drag left or right edge to widen or narrow the window (stays centered)
```

### Key Controls Explained
- **Show / Hide Prompt (`Show prompt ▾` / `Hide prompt ▴`):** Nova keeps the window uncluttered by showing only the latest reply by default. Click **Show prompt ▾** whenever you want to glance back at the exact message you sent.
- **Reply Format Switch (`Markdown | Plain text`):** Located at the top-right of the chat window (synced with **Markdown formatting** in the tray menu). Click **Markdown** or **Plain text** anytime to switch how the current and future replies are displayed immediately.
- **Reply Navigation Arrows (`▲` / `▼`):** Appear stacked vertically centered at the edge of the reply area once a chat has 2 or more turns. Click them—or press **`Shift+Up`** / **`Shift+Down`** from any app—to step backward and forward through earlier replies in the current chat without opening another window.
- **In-Bubble Action Icons (`📋` Copy & `↻` Retry) & Code-Block Copy Chips:**
  - Hover over message action buttons to see clear tooltips (**`Copy`**, **`Copied`**, **`Retry`**). Click **Copy** (bottom-right of any bubble) to copy the message text; it flips to a checkmark briefly to confirm.
  - Hover over any Markdown **code block** to reveal a floating rounded **Copy** chip right on that block (flips to **Copied** when clicked).
  - Click **Retry** (Responder bubbles only) to regenerate Nova's last answer.
  - **Right-click any bubble** for `Copy reply`, `Copy code block`, and `Regenerate reply`.
- **Unified Rounded Composer, Eye Button (`👁`) & Vision Pills:** The floating dark-purple rounded composer pill (`Write something…`) houses the crisp vector **Send / Stop** button alongside mode controls. In Vision-enabled modes, click **👁** to toggle Live Screen Vision, or paste screenshots (**`Ctrl+V`**) / drag and drop up to **3 images** (`.png`, `.jpg`, `.jpeg`, `.webp`, `.bmp`) directly onto the message box—rounded removable pills (like `🖼 1 image attached ×` or `📌 Screen pinned ×`) appear right above the input box.
- **Microphone Button (`🎤`):** Shown in speech-enabled modes when Input is set to **Speech** or **Speech only**. Click (or press **`Ctrl+Alt+M`**) to toggle live listening on or off.
- **Send / Stop Button (`➤` / `■`):** Click the vector **`➤`** arrow (or press **`Enter`**) to send. While Nova is generating a reply, this button turns into a square **Stop** button—click it or press **`Esc`** to stop mid-reply cleanly.
- **Screen-Share Status Pill (bottom-right):**
  - 🟢 **`Hidden from screen sharing`** — Confirmed hidden from Zoom, Teams, Meet, Discord, OBS, and Snipping Tool.
  - 🔴 **`Visible in screen sharing`** — Screen-share hiding is unchecked in the tray menu.
  - 🔴 **`Can’t hide from screen sharing`** — Windows rejected capture exclusion (usually means Windows 10 is older than version 2004).
- **Resizing the Window:** Hover over the far-left or far-right edge of the window until the resize cursor appears, then drag inward or outward. The window automatically stays centered across your monitor and adjusts its height to fit the reply.

---

## 2. The System Tray Menu

Nova Chat runs in the Windows notification area (bottom-right of your taskbar, near the clock).
- **Left-click** the icon: Brings the chat window to the front (or slides it back on screen if hidden).
- **Right-click** the icon: Opens Nova's menu.

The menu automatically adapts to your **Active Mode** so you only see the tools relevant to what you're doing:

| Section | Menu Items | What They Do |
|---|---|---|
| **Mode & Tour** | `Mode: <Active Mode>`<br>`Switch Mode...`<br>`Take Mode Tour...` / `Replay Mode Tour...`<br>`Show Chat Window` | Shows your current mode, opens the Mode Picker, starts/replays the spotlight tutorial for your current mode, or slides the window in/out. |
| **CHATS** | `New chat`<br>`Chats ▸` | Starts a fresh conversation with clean memory, or switches among your **25 most recent chats** (plus **Manage chats...** for all of them). |
| **WINDOW** | `Always on top`<br>`Click-through`<br>`Hide from screen sharing` | Controls whether Nova floats over other apps, lets clicks pass through, and stays invisible in screen shares/recordings. |
| **REPLIES AND VOICE** | `Markdown formatting`<br>`Read replies aloud` / `Stop speaking`<br>`Listen to PC audio` / `Listen to microphone`<br>`Record meeting`<br>`See screen ▸` | Switches replies between formatted Markdown and plain text, controls spoken replies (Windows or Kokoro AI voices), toggles Whisper speech listening, records meetings, and controls Live Screen Vision (mode, capture area, **Snap & Explain**, **Snip screen region...**, and **Pin current screen**). Items appear when supported by your active mode. |
| **ACTIVITY** *(mode-dependent)* | `Track My Activity`, `Summarize My Day`, `Analyze Last 7 Days`, `Nova Wrapped`, `Quiz: N due`, Focus session, Today's goal, and active Play & Mastery launchers | Opens mode-specific tools like Focus Buddy, Boss Arena, Sparring Ring, Quiz Blitz, Roulette, Brain Dump, Energy Map, Time Capsules, and Wardrobe. |
| **App Controls** | `Settings...`<br>`Exit` | Opens the Settings window or cleanly quits Nova Chat (stopping local `llama-server` automatically). |

> **Live Mood Icon & Tooltip:** Hover your mouse over the tray icon to see Nova's live connection status and mood (for example, `Nova Chat  •  Responder online  •  Calm`, `Thinking`, `Listening`, `Focus`, `Milestone`, or `Offline`). In Focus & Play modes, the tray icon subtly animates and reflects any equipped **Tray Pet Skin**!

### Hiding the Tray Icon (Stealth Mode)
Want an ultra-minimal taskbar?
1. Make sure you have a **Show/Hide shortcut** set in **Settings → Shortcut** (default: **`Ctrl`**).
2. Open **Settings → Appearance** and check **Hide tray icon**, then click **Save**.
3. The tray icon disappears! Use your Show/Hide shortcut to slide Nova in/out, and **right-click anywhere on the chat window** to access **Switch Mode...**, **Take/Replay Mode Tour...**, **Settings...**, and **Exit**.

---

## 3. Staying Out of Your Way

Nova gives you three effortless ways to work alongside it without ever fighting for screen space:

### A. Click-Through (Default: Tap `Alt`)
- Tap **`Alt`** on its own in any app (or check **Click-through** in the tray menu).
- Every mouse click and scroll wheel motion goes straight through Nova to the app underneath—so you can read a reply while typing in Word, coding, or browsing.
- Tap **`Alt`** again to click inside Nova again.
- *(Holding `Alt+Tab` or `Alt+F4` will NOT accidentally toggle click-through; Nova only responds to a quick standalone tap under 0.6 seconds.)*

### B. Slide Hide & Show (Default: Tap `Ctrl`)
- Tap **`Ctrl`** on its own in any app (or uncheck **Show Chat Window** in the tray menu).
- Nova glides smoothly off the edge of your screen (**Top**, **Bottom**, **Left**, or **Right** depending on where it sits) and leaves a tiny, unobtrusive pull-back tab with an inward arrow on that edge.
- **Keep working while hidden:** Replies keep streaming, Focus Buddy keeps ticking, and Speech input keeps listening while Nova is tucked away.
- Tap **`Ctrl`** again—or click the edge tab—to slide Nova smoothly back into view.

### C. Dynamic Positioning (Dodge Your Clicks Automatically)
1. Open **Settings → Position**.
2. Set **Chat window** and/or **Reply bubble** to **Dynamic — moves away from your clicks**, then click **Save**.
3. Whenever **Click-through is ON**:
   - Clicking in the **upper half** of your monitor sends Nova to the **Bottom**; clicking in the **lower half** sends it to the **Top**.
   - Clicking in the **left half** moves the reply bubble to the **Right**; clicking in the **right half** moves it to the **Left**.
4. When Click-through is OFF, Nova stays put so it never runs away while you are trying to click it!
*(Note: In **Conversation** mode, positioning is automatically locked to **Fixed** so it stays rock-steady during live calls.)*

---

## 4. Formatting Replies: Plain Text vs. Markdown

- Click the **`Markdown | Plain text`** segmented switch at the top-right of the chat window—or right-click the tray icon and toggle **Markdown formatting** (both stay synced).
  - **Markdown:** Displays headings, **bold**, *italic*, clickable `http://`/`https://` web links, bulleted/numbered/task lists, block quotes, shaded code blocks with hover **Copy** chips, and formatted tables.
  - **Plain text (Windows default):** Shows clean plain text with no Markdown symbols.
- Switching updates the current reply **instantly** (even mid-stream!) and tells Nova which format to use for future replies.

---

## 5. Managing, Searching & Exporting Chats

Every conversation you start is saved automatically on your PC (`%LOCALAPPDATA%\NovaChat\chats`), named after your first message, and has its own independent memory—so what you discuss in one chat stays separate from another.

### Opening **Manage Chats**
Right-click the tray icon → **Chats ▸** → **Manage chats...**.

Inside the **Your chats** window (action bar: **Delete**, **Export…**, **Rename**, **Close**, **Open**), you can:
- **Search everything:** Type in the top search bar (`Search titles and messages…`) to filter instantly across both chat titles and every message inside them.
- **Open a chat:** Double-click any chat (or select it and click **Open** / press **`Enter`**) to resume right where you left off. The currently open chat is marked with a **`●`**.
- **Rename a chat:** Select a chat and click **Rename** (or press **`F2`**). Clear the name and confirm to revert to its first-message title.
- **Export to Markdown / Text:** Select one or multiple chats (hold `Ctrl`/`Shift` or press **`Ctrl+A`**) and click **Export…** to save clean `.md` or `.txt` transcripts anywhere on your PC.
- **Delete chats:** Select one or more chats and click **Delete** (or press **`Del`**). For safety, the confirmation dialog highlights **Keep** by default so you never delete a chat by accident.

---

## 6. Interactive Product Tours

Every one of Nova Chat's **11 App Modes** includes a built-in guided spotlight tour that dims the background, highlights real buttons on your screen, and lets you try features safely.

- **First-visit tours:** Enabled by default. The first time you launch a mode, Nova walks you through 4–5 quick cards.
- **Replay anytime:**
  - Right-click the tray icon → **Take Mode Tour...** / **Replay Mode Tour...**
  - Or click **Tutorial** in the top banner of **Settings**.
- **Track your progress & reset:** Open **Settings → Other → Product Tour** to see how many of the 11 mode tours you've completed (`X of 11 mode tours completed`), toggle auto-start on first visit, or click **Reset all mode tours**.
- **Smart shortcut pills:** Clicking any shortcut badge inside a tour card jumps straight to **Settings → Shortcut** so you can customize it—and automatically resumes your tour right where you left off when you close Settings!

---

*Previous: **[Getting Started](getting-started.md)** &nbsp;|&nbsp; Next: **[Keyboard Shortcuts & Slash Commands →](shortcuts-and-commands.md)***
