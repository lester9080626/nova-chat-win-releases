# Keyboard Shortcuts & Slash Commands (Windows)

Keep this page handy as your quick-reference cheat sheet. Every global shortcut can be customized—or cleared by pressing **`Backspace`**—in **Settings → Shortcut**.

---

## 1. Global Shortcuts (Work From Any App)

> **Rule of thumb:** Every active shortcut must have its own unique key. Lone modifier taps (`Alt`, `Ctrl`, `Shift`) only trigger on a quick tap by themselves (under 0.6 seconds), so normal combinations like `Alt+Tab` or `Ctrl+C` continue to work normally.

| Action | Default Shortcut | Where It Works | What It Does |
|---|---|---|---|
| **Click-Through** | **`Alt`** *(tap alone)* | All modes | Toggles passing mouse clicks & scrolls through Nova to windows behind it |
| **Show / Hide Chat Window** | **`Ctrl`** *(tap alone)* | All modes | Smoothly slides the chat window off/on your screen edge |
| **Previous Reply** | **`Shift + Up`** | All modes *(when chat is visible & has older replies)* | Steps backward to the previous reply in the current chat |
| **Next Reply** | **`Shift + Down`** | All modes *(when chat is visible & has newer replies)* | Steps forward to the next reply in the current chat |
| **Microphone (Listen On/Off)** | **`Ctrl + Alt + M`** | Speech-enabled modes *(when Input ≠ Typing)* | Starts or stops Whisper listening (PC audio or microphone) |
| **See Screen (Live Vision)** | **`Ctrl + Alt + V`** | Vision-enabled modes | Toggles Live Screen Vision between Off and Live (On-Ask) |
| **Snap & Explain** | **`Ctrl + Alt + E`** | Vision-enabled modes *(works even when See Screen is Off)* | Captures your screen (instantly or via drag-to-snip) and immediately asks Nova to solve or explain what is on screen without changing your See Screen mode or clearing your typed draft |
| **Focus Buddy (Start/Stop)** | **`Ctrl + Alt + F`** | Focus-enabled modes | Starts or stops a timed Focus Buddy session |
| **Quick Ask** | **`Ctrl + Alt + Q`** | Quick Ask-enabled modes *(while in another app)* | Sends your currently highlighted text to Nova with your default preset (preserves your clipboard) |
| **Stop Speaking** | **`Ctrl + Alt + S`** | Read Aloud-enabled modes *(while Nova is speaking)* | Immediately stops Read Replies Aloud |
| **Brain Dump (60s)** | *(Unassigned / `None`)* | Brain Dump-enabled modes | Opens the 60-second Brain Dump Sorter window |

---

## 2. Chat Window Shortcuts

| Key | Action |
|---|---|
| **`Enter`** | Send your message |
| **`Shift + Enter`** | Insert a new line in the message box |
| **`Ctrl + V`** | Paste a screenshot or image file from your clipboard directly into the message box (up to 3 images in Vision-enabled modes) |
| **`Esc`** | Stop Nova while generating a reply (or skip the startup splash screen) |
| **`Left` / `Right` / `Home` / `End`** | Move keyboard focus across composer toolbar buttons (`👁`, `🎤`, `➤`) when focused on the toolbar |
| **`Alt + F4`** | Close Nova Chat completely (and stop local `llama-server`) |

---

## 3. Dialog & Game Shortcuts

### Mode Picker
| Key | Action |
|---|---|
| **`Arrow Keys` / `Home` / `End`** | Move between the 11 mode cards |
| **`Space`** | Select the focused mode |
| **`Enter`** | Launch / switch to the selected mode |
| **`Esc`** | Cancel (or exit on startup) |

### Manage Chats Window
| Key | Action |
|---|---|
| **`Enter`** *(or double-click)* | Open the selected chat |
| **`F2`** | Rename the selected chat |
| **`Delete`** | Delete selected chat(s) *(confirmation defaults to Keep)* |
| **`Ctrl + A`** | Select all visible chats (great for bulk Export or Delete) |

### 60-Second Quiz Blitz (Brain Arcade)
| Key | Action |
|---|---|
| **`Space`** | Reveal the answer on a self-grade flashcard |
| **`Y`** or **`Right Arrow`** | Grade **Got It!** (builds up to a **5x combo**) |
| **`N`** or **`Left Arrow`** | Grade **Missed** (resets combo & saves card to spaced repetition) |
| **`1` – `4`** | Pick option 1–4 on multiple-choice questions |
| **`Esc`** | Stop the current Blitz run |

---

## 4. Chat Slash Commands

Type these directly into Nova's message box and press **`Enter`**:

| Command | Available In Modes | What It Does |
|---|---|---|
| **`/see`** or **`/see <message>`** | Conversation, Study & Screen, The Sparring Ring, Brain Arcade, Flow Radar, All Features | Forces Nova to attach a live screen capture on this message—even if *"Only attach screen when prompt asks about it"* is ON (typing `/see` alone asks Nova to describe and help with what's on screen) |
| **`/quiz`** | Study & Screen, Brain Arcade, All Features | Turns Nova's latest reply in the current chat into editable Quiz Me flashcards |
| **`/wrapped`** *(or `Nova Wrapped`)* | Focus & Habits, Boss Arena, Flow Radar, Companion Lounge, All Features | Opens your 7-day **Nova Wrapped** card (focus stats, top apps, personality label, Adventurer's Log, Brain Weather) |
| **`/askday <question>`** | Flow Radar, Companion Lounge, All Features | Searches your private local activity log and past chats to answer questions like `/askday what was I working on yesterday afternoon?` with timestamped citations |
| **`/analyze`** or **`/analyze today`** | Focus & Habits, Boss Arena, Flow Radar, Companion Lounge, All Features *(requires Activity Tracking ON)* | Generates an AI summary of your activity today so far |
| **`/analyze yesterday`** | Same as above | Summarizes yesterday's tracked activity |
| **`/analyze week`** | Same as above | Summarizes the last 7 days of activity |
| **`/analyze <N>d`** *(e.g., `/analyze 14d`)* | Same as above | Summarizes the last `N` days (1 to 365 days) |
| **`/analyze <N>h`** *(e.g., `/analyze 6h`)* | Same as above | Summarizes the last `N` hours (1 to 8,760 hours) |

> **Natural-language tip:** When **Activity Tracking** and **Let the AI use my activity when I ask about it** are enabled, you don't even have to type `/analyze`—simply ask *"Summarize my day"*, *"What did I do yesterday?"*, or *"What app am I in?"* and Nova attaches the right activity summary automatically.

---

*Previous: **[Everyday Basics](everyday-basics.md)** &nbsp;|&nbsp; Next: **[App Modes Overview →](modes/README.md)***
