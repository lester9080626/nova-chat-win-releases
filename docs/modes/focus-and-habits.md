# ◷ Focus & Habits Mode (Windows)

> **Shelf:** Core Workspaces &nbsp;|&nbsp; **Best For:** Calm deep-work timers, gentle (or cheeky!) distraction nudges, Morning Brief daily goal check-ins, private Activity insights, weekly **Nova Wrapped**, and Companion Achievements.

**Focus & Habits** turns Nova Chat into a supportive, guilt-free productivity coach that stays completely private on your PC.

---

## 1. What's Enabled in This Mode

| Tool | Behavior in Focus & Habits |
|---|---|
| **Focus Buddy (`Ctrl+Alt+F`)** | **Automatic (Managed)** — Timed focus sprints (5–90 min, default 25 min), customizable distraction nudges, streaks, and AI session recaps. |
| **Animated Mood Tray Icon** | **Automatic (Managed)** — Your tray icon shifts mood & expression live (*Calm, Focus, Drifting, Thinking, Milestone, Offline*). |
| **Activity Tracking (`/analyze`)** | **Optional (Available — Off until you consent)** — Logs active app durations locally so you can review your day or week privately. |
| **Morning Brief** | **Optional (Available)** — Once-a-day check-in that recaps yesterday and asks for your **one key goal today**. |
| **Nova Wrapped (`/wrapped`)** | **Available** — Shareable weekly summary card of your focus time, top apps, streaks, and work personality label. |
| **Companion Achievements** | **Available** — 15 unlockable milestone badges with non-intrusive celebratory toasts. |

*(Default Persona: Supportive, grounded focus and habits coach—helps set clear daily goals, reflect constructively, and build momentum without guilt.)*

---

## 2. Step-by-Step: Running a Focus Buddy Session

### 1. Tune Your Focus Settings (One-Time)
Open **Settings → Focus**:
- **Session length:** Slide between **5 and 90 minutes** (default **25 minutes**).
- **Nudge delay:** How many continuous minutes in a distraction app before Nova gently taps your shoulder (**1–30 minutes**, default **3 minutes**).
- **Nudge style:** Pick the coaching tone that motivates you best:
  - **Gentle** *(default)* — Warm, encouraging reminders.
  - **Snarky** — Playful, witty reality checks.
  - **Drill Sergeant** — Direct, no-excuses bootcamp energy.
- **Distraction apps:** Nova comes pre-loaded with 14 common distraction apps (*Discord, Steam, Epic Games Launcher, RiotClientServices, Battle.net, Spotify, Netflix, Twitch, Telegram, WhatsApp, Messages, TikTok, VLC*). Add or remove any app name (without `.exe`).
  - *Smart classification:* Code editors, terminals, Word/Excel/PowerPoint, Notion, and Obsidian count as **Focus** apps. **Web browsers intentionally stay Neutral** so researching in Chrome/Edge never triggers annoying false alarms!
  - *Stepping away:* Idle time pauses the distraction clock so grabbing coffee never triggers a false nudge.
- **Post an AI recap:** Keep checked to receive a crisp `<120`-word recap (total focus time, top 3 apps, drift count, and one actionable tip) in a fresh chat when your session finishes.
- Click **Save**.

### 2. Start & Complete a Session
1. Press **`Ctrl + Alt + F`** from any app—or right-click the tray icon → **Start focus session (streak: N)**.
2. Work normally! If you drift into a listed distraction app past your Nudge delay, a sleek **click-through, screen-share-hidden** nudge banner glides in without stealing keyboard focus (throttled so it never spams you—at least 5 minutes between nudges).
3. **Great Escape bonus:** Switch straight back from a distraction app to a Focus app and Nova celebrates your quick recovery!
4. When the timer finishes, your **Focus Streak** increments by `+1` and Nova posts your session recap! *(Stopping a session early resets the streak—unless you've earned **Streak Freezes** in Boss Arena!)*

---

## 3. Step-by-Step: Setting Up Morning Brief

Start every workday with clarity instead of inbox chaos:

1. Open **Settings → Focus** and scroll to **Morning Brief**.
2. Check **Morning Brief** and set your **Brief time** in 24-hour format (default **`08:00`**).
3. Click **Save**.
4. **How it works each morning:**
   - The first time Nova is open on or after your Brief time, it opens a fresh chat titled **`Morning Brief - YYYY-MM-DD`**.
   - It summarizes yesterday's tracked activity and focus blocks, then asks:
     > *"What's the one thing you want to get done today?"*
   - Type your answer and press **`Enter`**!
   - Nova saves your goal right inside the tray menu as **`Today: <your goal>`** and adds a one-click **`Start focus block on this goal`** action directly underneath it!

---

## 4. Step-by-Step: Private Activity Insights (`/analyze`)

**Activity Tracking is strictly opt-in**—Nova records nothing until you explicitly turn it on.

1. Turn it on via tray menu → **Track My Activity** (or **Settings → Activity → Track my activity**). Read and accept the one-time consent prompt.
2. In **Settings → Activity**, customize:
   - **Capture window titles** *(Off by default on Windows)* — Keep OFF to record only app names, or check ON to also see specific document/tab titles.
   - **Let the AI use my activity when I ask about it** *(On by default)* — Enables natural questions like *"Summarize my day"* or *"What did I do yesterday?"*.
   - **Keep records for:** Auto-deletes older logs (`1–365 days`, default **30 days**).
   - **Delete all activity data:** Wipes every local activity log immediately.
3. **Ask about your time anytime:**
   - Tray shortcuts: Right-click tray icon → **Summarize My Day** or **Analyze Last 7 Days**.
   - Chat commands: Type `/analyze today`, `/analyze yesterday`, `/analyze week`, `/analyze 14d`, or `/analyze 6h`.
   - *(Note: Nova Chat's own windows are never logged, and idle time after 5 minutes is not counted.)*

---

## 5. Weekly Nova Wrapped (`/wrapped`) & 15 Achievements

### Viewing Your Weekly Nova Wrapped
Type **`/wrapped`** in chat (or click **Nova Wrapped** in the tray menu) to open your 7-day highlight card featuring:
- Total focus time, completed sessions, longest streak, and **Top 3 apps**.
- Your weekly **Work Personality Label** (*Warming Up, Marathon Mind, Sprint Specialist, Night-owl Deep Worker, Early Bird Builder, Morning Momentum, Afternoon Grinder,* or *Evening Focuser*).
- Optional 1-line AI flourish (never shares app names with cloud APIs) and a **Copy** button to save or share your summary!

### Companion Achievements (15 Badges)
As you build habits across Nova Chat, you unlock 15 badges (toggle toast popups anytime in **Settings → Other → Show achievements**):
- **Core Habits (12):** *First Words*, *Focus Starter*, *Five-Day Streak*, *Deep Worker* (3+ hrs focus in 7 days), *Night Owl* (finish focus after 11 PM), *Early Bird* (5 Morning Briefs), *Quick Thinker* (10 Quick Asks), *Meeting Minutes*, *Good Listener* (1 hr speech), *Study Buddy* (25 flashcards), *Source Scholar*, *Wrapped Regular* (4 Wrapped views).
- **Boss Arena Milestones (3):** *First Blood* (first boss defeated), *Combo King* (5-step combo), *Slayer* (10 bosses defeated).

---

## 6. Quick Shortcuts & Commands in Focus & Habits

| Action | Shortcut / Command |
|---|---|
| Start / Stop Focus Buddy | **`Ctrl + Alt + F`** |
| Open Weekly Nova Wrapped | Type **`/wrapped`** |
| Summarize Today / Week / Custom Range | **`/analyze today`**, **`/analyze week`**, **`/analyze 14d`** |
| Click-Through / Slide Hide | **`Alt`** / **`Ctrl`** *(tap alone)* |

---

*Previous: **[◈ Study & Screen](study-and-screen.md)** &nbsp;|&nbsp; Next: **[⚔ Boss Arena Mode →](boss-arena.md)***
