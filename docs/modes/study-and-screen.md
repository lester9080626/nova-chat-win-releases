# ◈ Study & Screen Mode (Windows)

> **Shelf:** Core Workspaces &nbsp;|&nbsp; **Best For:** Studying lecture slides, textbooks, PDFs, code, or online courses—with Live Screen Vision ready automatically and built-in **Quiz Me** spaced-repetition flashcards.

**Study & Screen** pairs Nova's eyes (**Live Screen Vision**), your study materials (**Reference Files**), instant definitions (**Quick Ask**), and a science-backed flashcard trainer (**Quiz Me**) into one focused learning workspace.

---

## 1. What's Enabled in This Mode

| Tool | Behavior in Study & Screen |
|---|---|
| **Live Screen Vision (`Ctrl+Alt+V`) & Snap & Explain (`Ctrl+Alt+E`)** | **Automatic (Managed)** — Ready immediately! Defaults to **Live (On-Ask)** even if Vision was Off in other modes (you can still toggle it off/on with the **👁 Eye** button or switch to **Live Watch**), and **`Ctrl+Alt+E`** treats your screenshot as the prompt to solve or explain problems, exercises, and errors step by step. |
| **Reference Files (`Settings → Files`)** | **Available** — Upload syllabi, lecture slides (`.pptx`), PDFs, Word notes, and study guides. |
| **Quiz Me Flashcards (`/quiz`)** | **Available** — Generate flashcards from any Nova reply or uploaded file, and review them with smart **SM-2 spaced repetition**. |
| **Quick Ask (`Ctrl+Alt+Q`)** | **Available** — Highlight any tough vocabulary word or paragraph on a webpage or PDF to get an instant plain-English explanation. |
| **Typing Chat, Model Chaining, Dynamic Positioning & Screen-Share Hiding** | **Available** — Speech stays hidden so the workspace stays quiet and focused. |

*(Default Persona: Patient, clear tutor and screen-aware study assistant—explains concepts step by step, references what's on your screen or in your notes, and checks your understanding.)*

---

## 2. Step-by-Step: Studying With Live Screen Vision

1. Open your lecture slides, textbook PDF, math problem, spreadsheet, or coding exercise on your screen.
2. Confirm the **👁 Eye** button next to Nova's text box is lit (if not, click it or press **`Ctrl+Alt+V`**).
   - *(First time using Local AI?)* Nova automatically downloads the ~945 MB local vision projector (`mmproj`) once—after that, Vision works completely offline!
3. Ask naturally about what you see:
   - *"Walk me through step 3 of the equation on my screen without giving away the final answer yet."*
   - *"Explain what this diagram shows in simple terms."*
   - *"Why is this Excel formula returning `#VALUE!`?"*
4. **Reading tiny text, snipping a diagram, or pinning a problem:**
   - **One-press Snap & Explain (`Ctrl+Alt+E`):** Press **`Ctrl+Alt+E`** from any app (or right-click the tray icon → **See screen ▸ Snap & Explain**) to capture your screen—or drag to snip if configured in **Settings → Vision**—and immediately solve or answer any visible question, problem, exercise, or error step by step without clearing anything you've started typing.
   - **Snip a specific region:** Right-click the tray icon → **See screen ▸ Snip screen region...** and drag around just the diagram, equation, or slide area you want Nova to inspect.
   - **Pin a slide while switching apps:** Right-click the tray icon → **See screen ▸ Pin current screen** so Nova keeps referencing that frame even after you open your notes (`📌 Screen pinned ×`).
   - **Paste or drop images directly:** Press **`Ctrl + V`** or drag up to **3 images** onto the message box to ask about screenshots or photos of handwritten notes.
   - **Force screen capture anytime:** Start your prompt with **`/see`** to guarantee Nova looks at your screen even if smart filtering would otherwise skip it.
   - **Tiny formulas or code:** Open **Settings → Vision** to enable **Include 1:1 zoomed crop around mouse cursor** or **Supplement screenshots with local OS text recognition (OCR)**, or pick **Active window only** / **Selected region** for sharper focus.
5. **Want proactive study tips as you flip slides?**
   - Right-click the tray icon → **See screen ▸** → **Live Watch (proactive commentary)**. You can even set a **Custom focus** rule in **Settings → Vision** (e.g., *"Only alert me when a new quiz question or compiler error appears"*), and Live Watch pauses automatically during fullscreen videos.

---

## 3. Step-by-Step: Mastering Notes with Quiz Me Flashcards

Nova includes a full **SM-2 Spaced Repetition** flashcard engine—the same memory scheduling method used by Anki—built right into Study & Screen!

### Method A: Make Flashcards From Any Chat Explanation (`/quiz`)
1. Ask Nova to explain a topic (or break down a slide on your screen).
2. Right after Nova replies, type **`/quiz`** in the message box and press **`Enter`**.
3. The **Quiz Me** window opens on the **Generate** tab and automatically turns Nova's latest reply into draft Question/Answer flashcards!
4. Uncheck any cards you don't want, keep the best ones checked, and click **Save selected**.

### Method B: Make Flashcards From Your Uploaded Study Files
1. First add your course PDFs, `.pptx` slides, or `.docx` notes in **Settings → Files**.
2. Right-click the tray icon → click **`Quiz: <N> due`** to open **Quiz Me**.
3. Switch to the **Generate** tab.
4. *(Optional)* Type a specific **Topic** (e.g., `"Cellular respiration"` or `"Chapter 4 treaties"`) so Nova focuses on those passages.
5. Click **Make cards from a source**.
6. Review the checklist of generated cards and click **Save selected**.

### Reviewing Your Flashcards (Spaced Repetition)
1. Right-click the tray icon → click **`Quiz: <N> due`** (opens directly on the **Review** tab).
2. Read the **QUESTION**, think of the answer in your head, then click **Show answer**.
3. Grade yourself honestly using the four buttons:
   - **Again:** Forgot it — Nova resets the card to review again in **1 day** so you nail it next time.
   - **Hard:** Tough recall — schedules a shorter interval.
   - **Good:** Solid recall — grows the interval smoothly (**1 day → 6 days → weeks**).
   - **Easy:** Effortless — pushes the card further out so you don't waste time on things you already know.
4. **Daily study nudge (Optional):** Check **`Remind me at launch when cards are due`** at the bottom of the Quiz Me window so Nova pops a friendly once-daily tray notification whenever you have flashcards waiting!

*(Reviewing 25 flashcards unlocks the **Study Buddy** achievement!)*

---

## 4. Real-World Study Workflow

1. **Before studying:** Add your chapter PDF or lecture slides in **Settings → Files**.
2. **While reading:** Highlight unfamiliar terms in your browser or PDF and press **`Ctrl+Alt+Q`** (Quick Ask set to **Explain**) for instant definitions without losing your place.
3. **When stuck on a diagram or practice problem:** Ask Nova directly with **👁 Eye** turned ON so it sees the exact problem on screen.
4. **Before closing your laptop:** Type **`/quiz`** on the hardest explanations you covered today and save 5–10 flashcards. Tomorrow, spend 3 minutes clicking **`Quiz: N due`**!
5. **Want a fast-paced game version of your flashcards?** Switch to **[⚡ Brain Arcade](brain-arcade.md)** to play **60-Second Quiz Blitz** with your exact same saved deck!

---

## 5. Quick Shortcuts & Commands in Study & Screen

| Action | Shortcut / Command |
|---|---|
| Turn Live Screen Vision On / Off | **`Ctrl + Alt + V`** |
| Snap & Explain Current Screen | **`Ctrl + Alt + E`** |
| Always Attach Screen for One Message | Start with **`/see`** |
| Paste Screenshot / Image Into Chat | **`Ctrl + V`** *(up to 3 images)* |
| Explain Highlighted Text (Quick Ask) | **`Ctrl + Alt + Q`** |
| Turn Latest Reply Into Flashcards | Type **`/quiz`** |
| Click-Through / Slide Hide | **`Alt`** / **`Ctrl`** *(tap alone)* |
| Previous / Next Reply | **`Shift + Up`** / **`Shift + Down`** |

---

*Previous: **[♫ Meetings & Voice](meetings-and-voice.md)** &nbsp;|&nbsp; Next: **[◷ Focus & Habits Mode →](focus-and-habits.md)***
