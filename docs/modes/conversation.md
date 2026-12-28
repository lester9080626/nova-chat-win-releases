# ◉ Conversation Mode (Windows)

> **Shelf:** Core Workspaces &nbsp;|&nbsp; **Best For:** Live video calls, client meetings, technical demos, and interviews where you want a quiet, invisible copilot listening to call audio and reading shared slides or code.

**Conversation Mode** automatically configures Nova Chat for distraction-free live calls. Every setting that could get in your way mid-call—timers, games, moving windows, or accidental screen-share exposure—is locked down automatically so you can focus 100% on the conversation.

---

## 1. What Turns On Automatically vs. What's Optional

| Tool | Behavior in Conversation Mode |
|---|---|
| **Live Speech on PC Audio** | **Automatic (Managed)** — Uses **Speech** or **Speech only** (Typing-only is hidden), locked to **Sound playing on this PC** (hears the other person on Zoom/Teams/Meet without opening your mic) with **Balanced** smart turn-taking. |
| **Hide from Screen Sharing** | **Automatic & Locked ON (Managed)** — Guaranteed excluded from screen shares, screenshots, and recordings (checked & locked in the tray menu). |
| **Fixed Window & Bubble Position** | **Automatic (Managed)** — Dynamic click-dodging is turned off so the window never jumps around while you click during a call. |
| **Live Screen Vision (`Ctrl+Alt+V`)** | **Optional (Available)** — Click the **👁 Eye** button so Nova can see shared slides, charts, or questions on your screen alongside what's spoken! |
| **Reference Files (`Settings → Files`)** | **Optional (Available)** — Load talking points, product sheets, or notes before your call so every answer stays grounded in your real facts. |
| **Model Chaining** | **Optional (Available)** — Supported in **Settings → AI model** (note: chaining adds latency, so most users keep only the Base model during live calls). |

*(Default Persona: Calm, concise real-time conversation copilot—gives direct, structured talking points you can glance at and speak naturally, with zero preamble or filler.)*

> **Reassurance:** Entering Conversation Mode **never overwrites** your saved microphone device or saved screen-share toggle from other modes. When you switch back to another mode later, your original preferences return intact!

---

## 2. Step-by-Step: Before, During & After a Live Call

### Phase 1: 2-Minute Prep Before the Call
1. **Switch to Conversation Mode:** Right-click the tray icon → **Switch Mode...** → select **◉ Conversation** → click **Switch Mode**.
2. **Load your prep documents (Recommended):**
   - Open **Settings → Files** → click **Add files...**
   - Add your résumé, product spec sheet, pricing FAQ, or meeting agenda (`.pdf`, `.docx`, `.pptx`, `.txt`, `.md`).
   - Click **Save**.
3. **Verify your audio output device:**
   - Open **Settings → Input**.
   - Confirm **Device** matches the speakers or headphones where your call audio plays (leaving it on Windows default works automatically for most setups).
   - Pick your exact **Language spoken** (e.g., `English`) instead of `Detect automatically` for faster, sharper transcription.
   - Add client names, product names, or acronyms to **Custom words** (e.g., `VLT, AcmeCorp, PostgreSQL`).
   - Choose **Speech** (auto-sends every spoken question on pause) or **Speech only** (gathers everything said and sends only when you toggle the mic OFF).
   - Click **Save**.
4. **Confirm the green safety dot:** Look at the bottom-right pill of Nova's window and verify it shows a **🟢 green dot: `Hidden from screen sharing`**.
5. **Position Nova cleanly:** Put Nova at **Top** (right under your webcam!) in **Settings → Position** so reading replies keeps your eyes naturally near the camera.

---

### Phase 2: During the Call
1. **Start listening:** Click the **🎤 Microphone** button (or press **`Ctrl+Alt+M`**).
   - The text box hides cleanly and the mic moves to the top-left corner so you have maximum reading room.
   - When the other person speaks, the mic dot indicates active speech detection; when they pause, **Smart Turn-Taking (Balanced)** merges mid-sentence pauses and sends their full question to Nova automatically.
   - **Want to pause listening** during small talk? Press **`Ctrl+Alt+M`** (or click **🎤**).
2. **Need Nova to see a shared slide, chart, or coding prompt?**
   - Click the **👁 Eye** button next to the mic (or press **`Ctrl+Alt+V`**)—or press **`Ctrl+Alt+E`** (**Snap & Explain**) anytime for a one-press capture that directly solves or answers visible questions, coding tasks, or errors and returns concise talking points without clearing your draft or stealing focus while Click-Through is on.
   - Nova now sees both what the other person says **and** what's displayed on your screen! Start a typed question with **`/see`** to force attaching the screen, or use **See screen ▸ Snip screen region...** / **Pin current screen** to lock onto a specific slide or prompt.
   - *(Tip: In **Settings → Vision**, turning on **Active window only** focuses Nova sharply on your call or browser window, and **Privacy Guard** automatically pauses capture if you open a password manager or private window.)*
3. **Click right through Nova:** Tap **`Alt`** to turn on **Click-through** so you can click Zoom/Teams controls, scroll slides, or type notes behind Nova while glancing at its talking points.
4. **Glance back at an earlier answer:** Press **`Shift + Up`** / **`Shift + Down`** to step through earlier replies without touching the mouse.
5. **Need to tuck Nova away for a moment?** Tap **`Ctrl`** to slide it cleanly off-screen—listening continues in the background—and tap **`Ctrl`** again to slide it back.

---

### Phase 3: After the Call
1. Press **`Ctrl+Alt+M`** (or click **🎤**) to turn off listening.
2. Want to keep a copy of the Q&A? Right-click the tray icon → **Chats ▸** → **Manage chats...** → select the chat → **Rename** (e.g., `"Client Demo - Acme"`) or **Export…** to Markdown.
3. Want structured meeting minutes with action items and a follow-up email next time? Try **[♫ Meetings & Voice Mode](meetings-and-voice.md)**!

---

## 3. Speed & Accuracy Pro Tips

- **Fastest live replies:** On a laptop without a dedicated GPU, connecting a fast cloud API (like **Groq**, **Gemini Flash**, or **GPT-4o-mini**) in **Settings → AI model** delivers talking points in under 1 second!
- **Customize how Nova formats talking points:** Open **Settings → Instructions** (this edits *only* Conversation Mode's instructions). For example:
  > *"Reply in 3 short bullet points maximum. Put the key takeaway in bold first. Never repeat the question back to me."*
- **Responsible use reminder:** Make sure transcribing call audio complies with your local laws and any meeting or interview rules.

---

## 4. Quick Shortcuts in Conversation Mode

| Action | Shortcut |
|---|---|
| Pause / Resume Live Listening | **`Ctrl + Alt + M`** |
| Toggle Live Screen Vision (Eye) | **`Ctrl + Alt + V`** |
| Snap & Explain Current Screen | **`Ctrl + Alt + E`** |
| Click-Through On / Off | **`Alt`** *(tap alone)* |
| Slide Hide / Show Nova | **`Ctrl`** *(tap alone)* |
| Previous / Next Reply | **`Shift + Up`** / **`Shift + Down`** |
| Stop Generating Reply | **`Esc`** |

---

*Previous: **[✦ Everyday Chat](everyday-chat.md)** &nbsp;|&nbsp; Next: **[♫ Meetings & Voice Mode →](meetings-and-voice.md)***
