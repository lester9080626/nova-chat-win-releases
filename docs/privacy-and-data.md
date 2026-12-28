# Privacy, Your Data & Uninstalling (Windows)

Nova Chat is built **local-first**: by default, your conversations, voice, documents, screen captures, and daily habits never leave your PC. There is no Nova Chat account, no cloud sync, and **zero telemetry**.

---

## 1. What Stays on Your PC vs. What Goes Online

| Data Type | When Using **Local AI** *(Default)* | When Using an **Online API** *(Optional)* |
|---|---|---|
| **Chat messages & replies** | Stays 100% on your PC (`127.0.0.1`). | Sent to the API service you chose (OpenAI, Anthropic, Gemini, OpenRouter, Groq, or custom URL). |
| **Uploaded Reference Files** | Read locally on your PC. | Relevant excerpts are sent to the API service for models where **Read uploaded files** is checked. |
| **Voice & Speech (Whisper)** | Transcribed 100% locally in memory—**audio is never saved to disk**. | Still transcribed 100% locally on your PC; only the resulting text is sent as your message. |
| **Live Captions** | Runs locally in memory; **never written to disk**. | If you enable **Translate captions to**, caption lines are sent to your API for translation (after a one-time warning). |
| **Meeting Notes** | Audio is transcribed in memory only (max 3 hours) and summarized locally. | Only the summarized transcript chunks go to your API. Full transcripts are **not** saved unless you check **Save full transcript**. |
| **Live Screen Vision** | Screenshots, **Snap & Explain** captures, snipped/pinned frames, pasted images, and optional local OS OCR text exist **only in RAM** and are discarded immediately after the reply. Nova Chat's own overlay is excluded, and **Privacy Guard** pauses capture for password managers and private windows. | Screenshots/images are sent to your vision-capable API (and any online **Chain Models** that receive screenshots under your **Chain flow** setting) only when Vision, **Snap & Explain**, or attachments are active (after a **one-time cloud warning** listing those online hosts). **Privacy Guard** still skips sensitive apps and private windows, and Live Watch enforces configurable API cooldown & hourly caps. |
| **Activity Tracking & Ask My Day** | **Off by default.** Requires your explicit consent. Stored only on your PC (auto-expires after 30 days by default). | Still stored locally; only sent when you explicitly ask about your activity (`/analyze`, `/askday`, or Smart Intent)—and Nova shows a **one-time cloud warning** first. |
| **Read Replies Aloud** | Uses Windows' built-in offline voices (`System.Speech`) or optional 100% offline **Kokoro-82M** local neural voices (`sherpa-onnx`). Nothing leaves your PC. | Still 100% offline on Windows. |
| **API Keys** | Not used. | Encrypted using **Windows DPAPI** tied exclusively to your Windows user account. |

### When Does Nova Chat Use the Internet?
With the Local AI selected, Nova Chat only connects to the internet for:
1. Downloading `llama.cpp`, the Gemma 4 model, the optional Vision projector (`mmproj`), Whisper speech models, and (if you opt in) the optional Kokoro-82M neural voice model (~135 MB) from GitHub / Hugging Face / winget.
2. Checking GitHub Releases for a newer Nova Chat version when you open **Settings**.

---

## 2. Where Your Data Lives on Windows

You can jump straight to your data folder anytime by opening **Settings → About** and clicking **Open data folder**.

All personal files live inside **`%LOCALAPPDATA%\NovaChat\`**:

| File or Folder | What's Inside |
|---|---|
| `usersettings.json` | All your preferences, shortcuts, mode settings, and DPAPI-encrypted API keys |
| `chats/` | One `.json` file per saved conversation (written atomically so crashes can't corrupt chats) |
| `models/` | Downloaded local AI `.gguf` models, the vision `mmproj`, and Whisper `.bin` speech models |
| `tts/kokoro/` | Optional downloaded **Kokoro-82M** local neural voice model (~135 MB; only created if you install Kokoro in **Settings → Voice**) |
| `llama.cpp/` | Local `llama-server` engine (if installed via GitHub fallback) |
| `activity/` | Daily local activity logs (only created if you opt into Activity Tracking) |
| `focus-sessions.jsonl` | Timing summaries for Focus Buddy sessions (stores durations & counts only—no app names or window titles) |
| `quizzes.json` | Your saved Quiz Me & Quiz Blitz flashcards and spaced-repetition schedule |
| `achievements.json` | Your unlocked Companion Achievements |
| `boss-battles.json`, `progression.json`, `daily-quests.json`, `loot.json`, `streak-freezes.json`, `contracts.json`, `brain-dumps.json`, `energy-map.jsonl`, `sparring-scorecards.json`, `devils-advocate.json`, `speech-coach.jsonl`, `quiz-blitz.json`, `time-capsules.json` | Your Play & Mastery progress, XP, cosmetics, and Time Capsules |

> **Tip — Backing Up Your Data:** Quit Nova Chat, then copy `%LOCALAPPDATA%\NovaChat` (you can skip the large `models/` folder to keep backups small—models can always be re-downloaded).

---

## 3. Deleting Specific Data

- **Delete individual or all chats:** Right-click tray icon → **Chats ▸** → **Manage chats...** → select chats (`Ctrl+A` for all) → **Delete**.
- **Delete all Activity Tracking logs:** Open **Settings → Activity** → click **Delete all activity data**.
- **Delete the local ~5 GB AI model to free disk space:** Open **Settings → AI model** → click **Delete model**.
- **Delete the optional ~135 MB Kokoro neural voice model:** Open **Settings → Voice** → select **Kokoro AI (Local Neural)** → click **Delete model**.

---

## 4. Uninstalling Nova Chat Completely

### Step 1: Uninstall the App
- **If installed with `.exe` setup:** Open **Windows Settings → Apps → Installed apps**, find **Nova Chat**, click **`...`**, and choose **Uninstall**. (This automatically removes Start Menu shortcuts, Desktop shortcuts, and Startup registry entries.)
  - By default, the uninstaller **keeps your local chats, settings, and downloaded AI models** in `%LOCALAPPDATA%\NovaChat` safe in case you reinstall later.
  - At the end of uninstall, a dialog gives you an opt-in checkbox (**Also remove local chats, settings, and downloaded AI models**) if you want the uninstaller to wipe `%LOCALAPPDATA%\NovaChat` automatically for you.
- **If using the portable `.zip`:** Exit Nova Chat and delete the unzipped folder.

### Step 2: Optional — Manually Delete Saved Chats, Settings & Downloaded Models
If you skipped the uninstall checkbox (or used the portable `.zip`) and want to remove everything permanently:
1. Press **`Win + R`**, type `%LOCALAPPDATA%`, and press **`Enter`**.
2. Delete the **`NovaChat`** folder.

---

## 5. Responsible Use

- **Uncensored default local model:** The default local Gemma 4 E4B build is uncensored and will not refuse prompts. You are responsible for how you use it.
- **Audio recording consent:** Listening to PC audio or recording meetings transcribes other people's voices. Make sure you have any consent required by local laws or workplace policies before transcribing calls.
- **Screen-share hiding:** Hiding Nova from screen sharing is designed as a privacy convenience for presentations and recordings—always follow the rules of any meeting, exam, or interview you participate in.

---

*Previous: **[Settings Reference](settings-reference.md)** &nbsp;|&nbsp; Next: **[Troubleshooting & FAQ →](troubleshooting-and-faq.md)***
