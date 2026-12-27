# ♫ Meetings & Voice Mode (Windows)

> **Shelf:** Core Workspaces &nbsp;|&nbsp; **Best For:** Hands-free voice conversations, automatic 6-section Meeting Notes, floating Live Captions (with optional real-time translation), and hearing Nova's replies read aloud.

**Meetings & Voice** turns Nova Chat into a complete private audio suite—all powered by on-device Whisper speech recognition, Windows built-in voices, and optional offline **Kokoro AI** neural voices.

---

## 1. What's Enabled in This Mode

| Tool | Behavior in Meetings & Voice |
|---|---|
| **Hands-Free Speech (`Ctrl+Alt+M`)** | **Automatic (Managed)** — Uses **Speech** or **Speech only** (Typing-only is hidden). You can freely switch between **PC audio** and **Microphone**. |
| **Record Meeting (Auto Meeting Notes)** | **Available** — Transcribes up to **3 hours** of PC audio in memory and generates structured 6-section meeting minutes in a fresh chat. |
| **Floating Live Captions (+ Translation)** | **Available** — 3-line click-through subtitle bar with optional live translation into 11 languages. |
| **Read Replies Aloud (`Ctrl+Alt+S`)** | **Available** — Reads Nova's replies out loud 100% offline using Windows voices or optional **Kokoro AI** neural voices (53 voices across 9 languages), with live preview, adjustable speed, and built-in echo protection. |
| **Model Chaining, Dynamic Positioning & Screen-Share Hiding** | **Available** — Works just like Everyday Chat. |

*(Default Persona: Sharp, structured meeting and voice assistant—great at extracting decisions, key takeaways, and action items with owners.)*

---

## 2. Step-by-Step: Recording Automatic Meeting Notes

Stop scrambling to type notes while trying to listen on a call. Nova transcribes your meeting privately in memory and writes crisp, ready-to-share minutes when you finish.

### How to Record a Meeting
1. **Join your call** (Zoom, Teams, Google Meet, Discord, or play a recorded presentation).
2. **Start recording:** Right-click the Nova tray icon → click **Record meeting**.
   - *(First time only)* Nova displays a brief consent reminder confirming it listens to audio playing through your PC in memory only.
   - Note: Regular live chat listening pauses automatically while a meeting is being recorded so the two don't clash.
   - The status line at the bottom of the chat window displays your live recording timer (up to **3 hours** maximum; Nova stops and summarizes automatically if it reaches 3 hours).
3. **Stop & generate notes:** When the meeting ends, right-click the tray icon → click **Stop recording meeting**.
   - The status bar updates to **`Writing meeting notes...`** while Nova processes the transcript (using smart chunking for long meetings so nothing gets cut off).
4. **Review your structured Meeting Notes:** Nova opens a brand-new chat containing **6 clean sections in exact order**:
   1. **Speaker disclaimer:** *"Speakers are not identified. Names appear only where they were said in the transcript."*
   2. **Summary:** Exactly 5 crisp one-sentence overview lines.
   3. **Decisions:** Bullet list of decisions agreed upon (or `None recorded.`).
   4. **Action items:** Formatted as `task | owner | due` (clearly marking `unassigned` or `no date said` when unstated—never guessing!).
   5. **Open questions:** Unresolved follow-ups to revisit later.
   6. **Follow-up email draft:** Ready-to-send email starting with a `Subject:` line and `"Hi all,"` greeting!

### Want to Keep the Full Timestamped Transcript Too?
By default, the raw transcript stays strictly in RAM and is discarded right after generating your notes.
- To also save the full `[m:ss]` timestamped transcript inside that meeting's local chat: open **Settings → Input** → check **Save full transcript** under **Meeting Notes** → click **Save**.

---

## 3. Step-by-Step: Using Floating Live Captions & Translation

Need real-time subtitles for a fast speaker, noisy video, or foreign-language call?

1. Right-click the tray icon → **Settings...** → **Input**.
2. Scroll to the **Live Captions** section:
   - Check **Live captions**.
   - *(Optional)* Under **Translate captions to**, pick a target language (*English, Filipino (Tagalog), Spanish, Portuguese, French, German, Japanese, Korean, Chinese, Hindi, Indonesian*) or leave it **Off** for same-language captions.
3. Click **Save**.
4. Turn on listening (**🎤** button or **`Ctrl+Alt+M`**).
5. As speech is heard, a sleek floating 3-line subtitle bar appears automatically near the top or bottom of your screen:
   - Completely **click-through** (never blocks your mouse).
   - **Hidden from screen sharing** when screen-share hiding is on.
   - Fades away gently during silence and **never saves caption text to disk**.

---

## 4. Step-by-Step: Talking Hands-Free & Hearing Replies Aloud

Want a natural back-and-forth voice assistant while your hands are busy?

1. **Choose your voice engine, voice & speed:**
   - Open **Settings → Voice**.
   - Check **Read replies aloud**.
   - Choose **System voice** (any installed Windows voice or `System default`) or **Kokoro AI (Local Neural)** (click **Install Kokoro** once for ~135 MB to unlock **53 offline neural voices across 9 languages** with a language filter).
   - Click **▶ Test voice** to preview how it sounds right inside Settings.
   - Adjust **Speed** from **`-2` (Very slow)** to **`+2` (Very fast)** (`0` = Normal).
   - Click **Save**.
2. **Choose your audio source:**
   - Open **Settings → Input** → set **Listen to** to **A microphone** (if talking to Nova yourself) or **Sound playing on this PC** (if listening to a video/call).
   - Click **Save**.
3. **Start chatting out loud:** Click **🎤** (or press **`Ctrl+Alt+M`**) and speak naturally.
   - Nova transcribes your question, streams the reply, and reads it aloud cleanly (skipping Markdown syntax and symbols).
4. **Stop Nova mid-sentence anytime:** Press **`Ctrl + Alt + S`** from any app, click **Stop speaking** in the tray menu, or send a new prompt.

---

## 5. Real-World Workflows

- **Weekly Team Sync:** Click **Record meeting** at the start, keep **Live captions** on for tricky audio, click **Stop recording meeting** at the end, copy the **Follow-up email draft**, and send it to your team in 30 seconds!
- **Watching a Foreign-Language Tutorial:** Set **Listen to → Sound playing on this PC**, set **Language spoken** to the video's language (e.g., Japanese or Spanish), set **Translate captions to → English**, and enjoy private on-device subtitles!

---

## 6. Quick Shortcuts in Meetings & Voice

| Action | Shortcut |
|---|---|
| Toggle Listening On / Off | **`Ctrl + Alt + M`** |
| Stop Reading Reply Aloud | **`Ctrl + Alt + S`** |
| Click-Through On / Off | **`Alt`** *(tap alone)* |
| Slide Hide / Show Nova | **`Ctrl`** *(tap alone)* |
| Previous / Next Reply | **`Shift + Up`** / **`Shift + Down`** |

---

*Previous: **[◉ Conversation Mode](conversation.md)** &nbsp;|&nbsp; Next: **[◈ Study & Screen Mode →](study-and-screen.md)***
