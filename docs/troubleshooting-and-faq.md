# Troubleshooting & FAQ (Windows)

Running into a snag? Find your symptom below for a plain-English fix.

---

## Installation & Startup

### Windows SmartScreen says *"Windows protected your PC"*
This is normal for independent, unsigned Windows installers.
1. Click **More info**.
2. Click **Run anyway**.

### I can't find the Nova Chat window or tray icon
- **Look in the taskbar overflow:** Click the small **`^`** arrow near your Windows clock (bottom-right) and drag the Nova icon onto the visible taskbar.
- **Left-click** the tray icon—or tap **`Ctrl`** (your Show/Hide shortcut)—to slide the window back onto the screen.
- **Did you turn on "Hide tray icon"?** Tap **`Ctrl`** to bring the window back, then **right-click anywhere on the chat window** to open **Settings...** and uncheck **Hide tray icon** under **Appearance**.

### Nova Chat isn't launching automatically when I turn on my PC
1. Open **Settings → System** and verify **Run Nova Chat at startup** is checked, then click **Save**.
2. Check Windows **Task Manager → Startup apps** (or **Windows Settings → Apps → Startup**) to ensure **Nova Chat** is set to **Enabled**. Saving with the checkbox checked in Nova's **Settings → System** automatically re-enables it if it was previously disabled.

---

## Controls, Click-Through & Screen Sharing

### My mouse clicks go straight through the Nova window!
**Click-through is turned on.**
- Tap **`Alt`** by itself (or right-click the tray icon and uncheck **Click-through**).

### Tapping `Alt` or `Ctrl` triggers something in another app
Change the shortcut to a key combination (like `Ctrl+Alt+T` or `F8`) in **Settings → Shortcut**. To turn off a shortcut completely, click its box and press **`Backspace`**.

### The screen-share dot is red: *"Can't hide from screen sharing"*
- Screen-share hiding requires **Windows 10 version 2004 or newer** (or Windows 11). On older Windows 10 builds, Nova falls back to showing as a black box in captures.
- Note: Software capture hiding protects against Zoom, Teams, Meet, Discord, OBS, and Snipping Tool, but cannot hide your monitor from a physical phone camera or external HDMI capture card.

---

## Local AI & Online APIs

### The chat says *"Setup isn't finished yet"* or *"llama-server.exe was not found"*
If you completed a **minimal install** (leaving optional AI add-ons unchecked in the 5-step installer), Nova intentionally opens straight into chat without nagging you with a 5 GB download popup. Whenever you're ready:
1. Open **Settings → AI model** and click **Install** to download `llama.cpp` and the default local model (`Gemma 4 E4B`).
2. Prefer not to download the 5 GB model? Switch to **Online API** on that same page and plug in an OpenAI, Claude, Gemini, OpenRouter, or Groq key.

### The local model download stopped halfway
Your progress is saved as a `.part` file! Reopen Setup (or **Settings → AI model → Install**) and click **Resume** to continue right where it left off.

### Local replies feel slow
- Wait a few seconds on first launch while the model loads into memory.
- If you have a dedicated GPU (NVIDIA, AMD, or Intel), Nova automatically uses Vulkan acceleration.
- Large uploaded **Files** take extra time to process on every turn—keep only the files you currently need, or lower **Source budget** in **Settings → Files**.
- You can also switch to a smaller model file or connect a fast **Online API** (like Groq or Gemini Flash) in **Settings → AI model**.

### My Online API returns an error (401 / 404 / quota)
- **401 Unauthorized:** Re-paste your API key carefully (check for extra spaces) and make sure billing/credits are active on your provider account.
- **404 Model not found:** Double-check the exact **Model** ID expected by your provider (for example, `gpt-4o-mini`, `claude-sonnet-4-20250514`, or `gemini-2.5-flash`).

---

## Speech, Audio & Meeting Notes

### Listening is ON, but nothing appears when people speak
1. Open **Settings → Input** and verify **Listen to** is set to the right source:
   - Choose **Sound playing on this PC** to hear Zoom/Teams/YouTube audio.
   - Choose **A microphone** to hear your own voice.
2. Check **Device**: if you use Bluetooth headphones or a USB headset, make sure audio is actually playing through that exact device (or leave it on the Windows default device).
3. Remember: Whisper ignores music, silence, and background noise—only human speech is transcribed.
4. For better accuracy, pick your exact **Language spoken** instead of **Detect automatically**, and add unusual names/jargon to **Custom words**.

### The microphone button is missing from the chat window!
- Check your active App Mode: modes like **Everyday Chat**, **Study & Screen**, **Focus & Habits**, and **Brain Arcade** are typing-focused and hide the microphone by design. Switch to **Conversation**, **Meetings & Voice**, **The Sparring Ring**, or **All Features**.
- In speech-capable modes, check **Settings → Input** and make sure Input mode is set to **Speech** or **Speech only** (not **Typing**).

### Nova Chat keeps replying to its own Read Aloud voice!
Nova has a built-in echo guard when both **Read replies aloud** (System or Kokoro voices) and **Listen to PC audio** are on, but very loud speakers feeding back into a desk microphone can still be picked up. Use headphones when combining **Microphone** listening with **Read replies aloud**, or press **`Ctrl+Alt+S`** to stop speaking anytime.

### Kokoro AI neural voices won't play or preview yet
- **Kokoro AI (Local Neural)** requires a one-time ~135 MB offline model download. Open **Settings → Voice**, select **Kokoro AI (Local Neural)**, and click **Install Kokoro** (or **Resume download** if an earlier download was cancelled).
- Until Kokoro is installed, Read Replies Aloud automatically falls back to Windows' built-in voice so replies still speak reliably.

---

## Screen Vision, Files & Modes

### Snap & Explain says to turn on See screen first (local model)
When every vision-receiving stage uses Nova's managed local `llama-server` and **See screen** has not been turned on yet in the current session, `llama-server` starts without the vision projector (`mmproj`) loaded. Click the **👁 Eye** button (or press **`Ctrl+Alt+V`**) once to download/enable local vision support—after that, **Snap & Explain (`Ctrl+Alt+E`)** works even if you switch See screen back off. *(If you use a vision-capable Online API—or a mixed online/local chain where an online or external vision **Chain Model** handles screenshots—Snap & Explain works immediately without being blocked by a missing local `mmproj`.)*

### Screen Vision says *"Paused for privacy"*
Nova's **Privacy Guard** is ON by default and automatically pauses screen capture whenever a password manager (like 1Password, Bitwarden, KeePassXC, etc.) or a private browsing / sensitive window (`InPrivate`, `Incognito`, `.env`, `Password`, `2FA`) is in the foreground. Switch away from the sensitive window to resume, or edit the excluded lists in **Settings → Vision → Privacy guard**.

### Custom local model says no matching vision projector (`mmproj`) was found
To avoid crashing `llama-server` with a mismatched projector, Nova checks that your local `mmproj` matches your active `.gguf` model. Open **Settings → Vision** → **Local vision projector (mmproj)** and click **Choose mmproj file...** to point to the projector built for your model—or switch to an Online vision API.

### My active model answered without seeing my screenshot or attached image
If your active Online API or local model doesn't support vision/images, Nova automatically retries your question using text only and displays a short notice at the top of the reply. Switch to a vision-capable model (like the default local Gemma 4 + `mmproj`, GPT-4o, Claude, or Gemini) to inspect images.

### I don't see a feature (like Boss Arena, Focus Buddy, or Quiz Me)
Nova filters menus and Settings tabs to match your **Active Mode** so things stay clean.
- Right-click the tray icon → **Switch Mode...** to jump to the mode that includes that tool—or pick **❖ All Features** to unlock everything at once.

### My uploaded PDF or Word file shows as unreadable
- **Scanned PDFs (images of pages without selectable text)** cannot be read yet (no built-in OCR).
- **Legacy Office formats** (`.doc`, `.ppt`, `.xls`) are not supported—open them in Microsoft Office / Google Docs and save as `.docx`, `.pptx`, or `.xlsx`.
- Check **Settings → Files** to confirm **Base AI model — Read uploaded files** is checked.

### Flow Radar timers or Brain Dump shortcut didn't save in Settings → Shortcut
If you customize **Brain Dump shortcut**, **Where Was I? away (min)**, **Energy check-in interval**, or **Golden Window alerts** on the **Shortcut** page, switch briefly to **All Features** or **Companion Lounge** when clicking **Save** so those four fields persist reliably across restarts.

---

## Frequently Asked Questions (FAQ)

**Q: Does Nova Chat cost money or require an account?**  
No! Nova Chat runs locally on your PC for free with no account required. You only pay a third-party provider if you choose to plug in your own Online API key.

**Q: Will switching App Modes erase my chats, files, XP, or settings?**  
Never. Switching modes only shows or hides tools and switches the mode's default persona. All your data, preferences, XP, quests, and streaks stay safe.

**Q: Can I stop Nova halfway through a long reply?**  
Yes! Click the square **Stop** button (where the Send arrow is) or press **`Esc`**.

**Q: How do I share diagnostic details when reporting a bug?**  
Open **Settings → About** and click **Copy system info**. It copies your exact Nova Chat version, Windows architecture, runtime, active mode, and data folder path—with zero personal chat content.

---

*Previous: **[Privacy & Data](privacy-and-data.md)** &nbsp;|&nbsp; Back to **[Documentation Hub](README.md)***
