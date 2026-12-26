# Speech Input, Live Captions & Read Replies Aloud (Windows)

Nova Chat's voice stack runs **100% on your PC**—powered by **Whisper** (for turning speech into text) and **Windows voices** (for reading replies aloud). Nothing spoken is ever uploaded to a cloud transcription service.

---

## 1. The Three Input Modes

In any speech-enabled mode (**Conversation**, **Meetings & Voice**, **Boss Arena**, **The Sparring Ring**, **Flow Radar**, **Companion Lounge**, or **All Features**), open **Settings → Input** to choose how you talk to Nova:

| Input Mode | How It Works | Best For |
|---|---|---|
| **Typing** | Classic text box only. The microphone button is hidden and listening is off. *(Not shown in Conversation or Meetings & Voice, which are speech-first.)* | Quiet desk work and writing |
| **Speech** | Gives you both typing and hands-free voice! Click the **🎤 Microphone** button (or press **`Ctrl+Alt+M`**) to toggle listening on/off. While listening is ON, the text box hides and each spoken phrase sends automatically when the speaker pauses. Turn listening OFF and the text box returns. | Live calls, podcasts, videos, and flexible voice + typing chat |
| **Speech only** | No text box at all—only the **🎤 Microphone** button. Everything spoken while the mic is ON is gathered together and sent as **one combined message** the moment you turn the mic OFF. | Dictating long thoughts, stories, or full questions without premature cutoffs |

> **Remembered automatically:** Nova remembers whether your microphone was ON or OFF the next time you launch.

---

## 2. Choosing What Nova Listens To (**PC Audio vs. Microphone**)

In **Settings → Input**, pick **Listen to**:

1. **Sound playing on this PC (an output: speakers or headphones)**
   - Listens directly to whatever plays out of your Windows speakers or headset (Zoom, Microsoft Teams, Google Meet, YouTube videos, lectures, podcasts)—**without opening your microphone**.
   - Perfect when you want Nova to hear the *other person* on a call or a video playing on screen.
2. **A microphone (an input)**
   - Listens to your own voice through your chosen mic or headset.
   - Automatically filters out low desk rumble and levels quiet speech so even soft first syllables come through cleanly.

**Device selection:** Leave **Device** on your Windows default so Nova automatically follows if you plug in headphones, or lock it to a specific headset/mic.

---

## 3. Fine-Tuning Speech Accuracy & Speed

Inside **Settings → Input** (and **Settings → Other**):

- **Language spoken:** Choose **Detect automatically** or lock in one of **11 languages** (*English, Filipino (Tagalog), Spanish, Portuguese, French, German, Japanese, Korean, Chinese, Hindi, Indonesian*).
  - **Tip:** If you mostly speak one language, selecting it directly is noticeably more accurate on short phrases than auto-detect!
- **Speech model (Whisper):** Downloaded automatically the first time you use it:
  - **Small — fast (~190 MB)** *(Windows default)*: Snappy, low resource usage, great for real-time calls.
  - **Medium — more accurate (~540 MB)**: Better accuracy on accents and background noise; slightly slower per phrase.
  - **Large — most accurate (~575 MB, `large-v3-turbo`)**: Highest accuracy; best when your PC has GPU acceleration enabled.
- **Responsiveness (Smart Turn-Taking):** Controls how patiently Nova waits before sending a spoken phrase:
  - **Immediate:** Sends right away on every short pause (`0 ms` hold).
  - **Balanced *(Recommended & default)*:** Merges mid-sentence pauses (~1.25 s) automatically, skips standalone filler noises, and if you continue talking while Nova just started replying, cleanly cancels and merges your full thought!
  - **Patient:** Waits longer (~2.2 s) during slow or thoughtful speech so you're never cut off mid-idea.
- **Custom words (up to 300 characters):** Type tricky names, company acronyms, or technical terms separated by commas (for example: `VLT, NovaChat, Kubernetes, Shyla`). Whisper uses these as spelling hints.
- **GPU vs. CPU Acceleration (**Settings → Other → Speech processing**):** Defaults to **GPU (Recommended)** using Vulkan (works on NVIDIA, AMD, and Intel GPUs with automatic CPU fallback). Switch to **CPU** only if you prefer keeping your graphics card completely free for games or rendering.

---

## 4. Floating Live Captions & Live Translation

Available in **Meetings & Voice**, **The Sparring Ring**, and **All Features**.

### How to Turn On Live Captions
1. Open **Settings → Input** and scroll to **Live Captions**.
2. Check **Live captions**.
3. *(Optional)* Choose a target language under **Translate captions to** (`Off`, or any of the 11 supported languages) to see live translated subtitles right below what's spoken!
4. Click **Save**.

### What Appears on Screen
- A sleek, frameless, **click-through** floating subtitle bar appears near the top (or bottom) of your monitor whenever speech is heard.
- Shows up to **3 recent lines** (newest at the bottom) and fades out automatically during silence.
- **Always private:** Hidden from screen sharing and **never saved to disk**.
- **Bonus in The Sparring Ring:** If Speech Coach's *"Highlight filler words subtly in Live Captions"* is checked, filler words like `um`, `uh`, and `like` gently highlight in amber right inside the caption bar!

---

## 5. Read Replies Aloud (Offline Text-to-Speech)

Available in **Meetings & Voice**, **The Sparring Ring**, **Brain Arcade**, **Companion Lounge**, and **All Features**.

### Turning It On & Customizing Voice
- **Quick toggle:** Right-click the system tray icon → check **Read replies aloud**.
- **Choose voice & speed:** Open **Settings → Voice**:
  - Pick **System default** or any voice installed on Windows.
  - Slide **Speed** from **`-2` (Very slow)** to **`+2` (Very fast)** (default **`0` Normal**).
  - Click **Save**.

### Smart Cleanup & Stopping Anytime
- Nova automatically cleans up Markdown symbols, URLs, and LaTeX math before speaking so it sounds natural instead of reading *"asterisk asterisk"*.
- **Built-in echo protection:** If you listen to **PC audio** while **Read replies aloud** is on, Nova guards against transcribing its own voice.
- **Stop speaking anytime:** Press **`Ctrl+Alt+S`** from any app, click **Stop speaking** in the tray menu, or simply send a new message.

---

*Previous: **[AI Models & Chaining](ai-models-and-chaining.md)** &nbsp;|&nbsp; Next: **[Live Screen Vision & Reference Files →](screen-vision-and-files.md)***
