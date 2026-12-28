# Getting Started on Windows

This guide takes you from downloading Nova Chat to having your first conversation—usually in under 5 minutes.

---

## 1. System Requirements

| Requirement | Details |
|---|---|
| **Operating System** | **Windows 10 or Windows 11 (64-bit / x64)**. To hide Nova Chat from screen sharing and screenshots, you need **Windows 10 version 2004 or newer** (or any Windows 11 version). |
| **Disk Space** | **~5 GB** for the default local AI model (plus **~190 MB** if you turn on Speech, **~945 MB** if you turn on local Screen Vision, and **~135 MB** if you install optional Kokoro AI neural voices). If you use an **Online API** instead of the local model, Nova Chat takes less than 150 MB. |
| **Memory (RAM) / Graphics** | **8 GB RAM** minimum for running the local AI on CPU. A graphics card (NVIDIA, AMD, or Intel) with **6 GB+ VRAM** makes replies much faster automatically via Vulkan. |
| **Audio (Optional)** | Any speakers/headphones (to listen to PC audio) or any microphone (to speak to Nova). |
| **Internet** | Needed only for downloading Nova Chat, first-time local model downloads, updates, or if you choose an Online API. Once set up locally, Nova Chat works **100% offline**. |

---

## 2. Download & Install Nova Chat

Every release on the [Nova Chat for Windows Releases page](https://github.com/lester9080626/nova-chat-win-releases/releases/latest) offers two options:

| Download File | Best For |
|---|---|
| **`NovaChat-<version>-win-x64-setup.exe`** *(Recommended)* | Everyday users. Guided **5-step installer** supporting per-user install (no admin password needed) or all-users install, opt-in first-launch add-ons, Start Menu shortcuts, optional Desktop icon, and safe uninstall that keeps your chats & models by default. |
| **`NovaChat-<version>-win-x64.zip`** *(Portable)* | Users who want to unzip into any folder and run `WinFormsApp1.exe` directly without running an installer. Keep all files in the folder together. |

### Step-by-Step Installation (5-Step Installer)

1. Download **`NovaChat-2.0.0-win-x64-setup.exe`** (or the latest version) from the Releases page.
2. Double-click the downloaded `.exe` file.
3. **If Windows SmartScreen appears ("Windows protected your PC"):**
   Nova Chat is an independent release and is not yet code-signed with a commercial Windows certificate, so Windows shows a standard warning on first run.
   - Click **More info** (small underlined link under the warning text).
   - Click **Run anyway**.
4. Walk through the **5-step guided installer**:
   - **Welcome:** Overview of Nova Chat and confirmation that upgrades keep your existing chats, settings, and downloaded models intact.
   - **License:** Plain-language End-User License Agreement & Privacy Summary.
   - **Install Scope & Location:** Choose **Install for me only** (no administrator password required) or **Install for all users** (prompts for UAC admin approval), and pick your install folder.
   - **Optional Add-Ons & Tasks:** All optional AI, neural voice, and speech add-ons start **unchecked by default** so minimal or Online API installs stay fast and lightweight. Check any add-ons you want queued automatically on first launch:
     - **Local AI Engine — `llama.cpp`** (~35 MB, downloaded on first launch)
     - **Default Local AI Model — `Gemma 4 E4B`** (~5 GB, downloaded on first launch; automatically selects Local AI Engine)
     - **Kokoro-82M Neural Voice Pack — Read Aloud TTS** (~135 MB, downloaded on first launch)
     - **Whisper Speech-to-Text Model — Small** (~190 MB, downloaded on first launch)
     - **Optional tasks:** **Launch Nova Chat when I sign in** *(offered only on fresh installs so upgrades preserve your existing **Settings → System** choice)* and **Create a desktop shortcut**.
   - **Summary & Install:** Review your choices, click **Install**, then **Finish** to launch Nova Chat.

> **Run at startup:** You can change whether Nova Chat launches automatically when you sign into Windows anytime in **Settings → System → Run Nova Chat at startup**.

---

## 3. Launch Experience: Splash Screen & Mode Picker

When you open Nova Chat, two quick screens greet you:

### A. Constellation Card Splash Screen
A floating dark cosmic card appears in the center of your screen with swirling stars assembling the Nova icon and a progress ring (`0% → 100%`) as Nova loads your settings and prepares your workspace.
- **In a hurry?** Click anywhere on the card or press **`Esc`** to skip the animation immediately.
- **Privacy from frame one:** Even the splash screen is hidden from screen shares and screenshots if screen-share hiding is on.

### B. Choose a Mode (Mode Picker)
On a fresh install, the **Choose a Mode** window opens so you can pick the workspace that fits what you want to do right now (for example, **✦ Everyday Chat** to start simple, or **◉ Conversation** for a live call).

- Click any mode card to select it, then click **Launch** (or double-click a card).
- **Take tour after launching:** Checked by default on your first visit to a mode—Nova will walk you through that mode's key buttons in 3–5 quick spotlight steps.
- **Remember my choice (don't ask at startup):** Check this if you want Nova Chat to skip the Mode Picker next time and open straight into your chosen mode. (You can still switch modes anytime from the system tray!)

---

## 4. First-Launch Add-Ons & AI Setup

- **Minimal install (all optional add-ons unchecked):** Nova Chat opens **directly into the chat window** without nagging you with a 5 GB download popup on every launch. Whenever you're ready, open **Settings → AI model** to install the local model or connect an online AI provider (or install Kokoro voices / Whisper speech later in **Settings → Voice** or **Settings → Input**).
- **Optional add-ons selected during install:** Nova Chat automatically opens a compact setup window on first launch to download only the add-ons you checked (`llama.cpp`, Gemma 4 E4B, Kokoro-82M, or Whisper) with full pause/resume support.

If you open **Settings → AI model** (or trigger Local AI setup manually), the **Welcome to Nova Chat** setup window offers **three choices**—pick the one that fits you best:

### Option 1: Install the Private On-Device AI *(Default & Recommended for Offline Privacy)*
Nova Chat installs two items automatically:
1. **`llama.cpp` (local AI engine)** — installed silently via Windows Package Manager (`winget`), or automatically downloaded from GitHub (~35 MB) if `winget` isn't available. *(If Microsoft's Visual C++ Runtime is missing on your PC, Windows may ask for permission once to install it.)*
2. **The local AI model (`Gemma 4 E4B`, ~5 GB)** — downloaded from Hugging Face to `%LOCALAPPDATA%\NovaChat\models`.

**Steps:**
1. Click **Install**.
2. Watch the progress bar, download speed, and estimated time remaining.
3. If your Wi-Fi drops or you need to pause, click **Cancel**—your progress is saved. Next time, click **Resume** to pick up right where you left off.
4. Once both items show a green checkmark (**✔**), the window closes and Nova loads the model automatically.

### Option 2: Use an Online AI Service *(No 5 GB Download Needed)*
If your PC has limited disk space or you already have an API key for **OpenAI (ChatGPT), Anthropic (Claude), Google Gemini, OpenRouter, or Groq**:
1. Click **Use an online API...**.
2. Settings opens directly to the **AI model** page with **Online API** selected.
3. Pick your **Service** from the dropdown (the Base URL fills in automatically).
4. Paste your **API key** (encrypted securely for your Windows account) and enter/pick a **Model** name.
5. Click **Save**.

> See **[AI Models & Model Chaining](features/ai-models-and-chaining.md)** for full instructions and model names for each provider.

### Option 3: Already Have a `.gguf` Model File?
1. Click **I have the model...**.
2. Browse to your `.gguf` file on your PC and click **Open**. Nova remembers that file for future sessions.

*(Clicking **Not now** closes setup without installing anything; sending a message later reopens setup whenever you're ready.)*

---

## 5. Your First 5 Minutes with Nova Chat

Once the system tray tooltip shows **`Nova Chat  •  Responder online`** (or **`Online API • <model>`**), try these five quick actions to feel right at home:

1. **Send your first message:**
   Click the text box at the bottom of the translucent Nova panel, type *"Give me 3 quick ways to stay focused today"*, and press **`Enter`**.
   - Use **`Shift + Enter`** to add a new line without sending.
   - Press **`Esc`** (or click the square **Stop** button) if you ever want Nova to stop mid-reply.

2. **Find the Nova Chat System Tray icon:**
   Look at the bottom-right corner of your Windows taskbar (near the clock). If you don't see Nova's icon, click the small **`^`** (Show hidden icons) arrow and drag the Nova icon directly onto your taskbar so it's always one click away.
   - **Left-click** the tray icon to bring the chat window to the front.
   - **Right-click** the tray icon to open Nova's full menu (switch modes, chats, audio, screen vision, settings, exit).

3. **Practice Click-Through (work right underneath Nova):**
   Tap **`Alt`** by itself (press and release without holding another key). The status bar confirms **Click-through is on**. Try clicking a webpage or document behind Nova—your clicks pass right through! Tap **`Alt`** again to interact with Nova.

4. **Practice Slide Hide & Show (tuck Nova out of sight):**
   Tap **`Ctrl`** by itself. Nova glides smoothly off the top of your screen, leaving a tiny pull-back arrow tab on the screen edge. Tap **`Ctrl`** again—or click the tab—to slide Nova right back in.

5. **Check the Screen-Share Safety Dot:**
   Look at the bottom-right pill under the text box:
   - **Green dot — `Hidden from screen sharing`**: You see Nova; Zoom, Teams, Meet, Discord, OBS, and screenshots do **not**.
   - **Red dot — `Visible in screen sharing`**: Screen-share hiding is turned off (re-enable it from the tray menu).

---

*Previous: **[Documentation Hub](README.md)** &nbsp;|&nbsp; Next: **[Everyday Basics →](everyday-basics.md)***
