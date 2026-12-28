# AI Models & Model Chaining (Windows)

Nova Chat lets you choose **how** your AI thinks—private and offline right on your PC, connected to a cloud service like OpenAI or Claude, plugged into Ollama / LM Studio, or even **chaining up to 7 AI models together** in a relay pipeline.

---

## 1. Option A: Private Local AI (**On this PC**)

By default, Nova Chat runs **`Gemma 4 E4B`** through **`llama.cpp`** right on your Windows PC.

### Why People Love Local AI
- **100% private:** Your chats, voice transcripts, files, and screenshots never leave your computer.
- **Works offline:** Reply on planes, trains, or anywhere without Wi-Fi.
- **No subscriptions or API bills:** Free forever after the one-time download.

### Managing Your Local Model
Open **Settings → AI model** and select **On this PC — private, works offline**:
- **Install:** Downloads `llama.cpp` and/or the default Gemma 4 E4B model (~5 GB) if missing.
- **Switch to a different GGUF model:** Paste any Hugging Face GGUF download URL into **Model download URL** (for example, a smaller/faster `Q3_K_M` build or a higher-quality `Q6_K_P` build) and click **Install**.
- **Use a model file...:** Pick any `.gguf` model file you already downloaded on your PC.
- **Delete model:** Cleanly stops `llama-server` and deletes the large `.gguf` file from `%LOCALAPPDATA%\NovaChat\models` to free up disk space.

### Using Ollama or LM Studio Instead
Already running **Ollama** or **LM Studio** on your PC?
1. Start Ollama (`http://127.0.0.1:11434/v1`) or LM Studio's Local Server (`http://127.0.0.1:1234/v1`).
2. Either point `appsettings.json` (`BaseUrl`, `Model`, and `"Server": { "AutoStart": false }`) to your server, **or** select **Online API → Other (enter the URL)** in **Settings → AI model**, paste `http://127.0.0.1:11434/v1` (or `1234`), leave the API key blank (or enter `local`), type your model's name, and click **Save**.

---

## 2. Option B: Online AI Services (**Online API**)

Want the fastest possible replies on an older laptop, or prefer a giant cloud model? Nova Chat connects directly to any OpenAI-compatible API.

### Step-by-Step Setup
1. Open **Settings → AI model**.
2. Select **Online API — OpenAI-compatible service, needs an API key**.
3. Pick your provider from the **Service** dropdown—the **Base URL** fills in automatically:

| Service | Automatic Base URL | Example Model IDs |
|---|---|---|
| **OpenAI** | `https://api.openai.com/v1` | `gpt-4o`, `gpt-4o-mini` |
| **Anthropic (Claude)** | `https://api.anthropic.com/v1` | `claude-sonnet-4-20250514`, `claude-3-5-haiku-latest` |
| **Google Gemini** | `https://generativelanguage.googleapis.com/v1beta/openai` | `gemini-2.5-flash`, `gemini-2.5-pro` |
| **OpenRouter** | `https://openrouter.ai/api/v1` | `openai/gpt-4o-mini`, `anthropic/claude-sonnet-4` |
| **Groq** | `https://api.groq.com/openai/v1` | `llama-3.3-70b-versatile` |
| **Other (enter the URL)** | *(type your custom endpoint)* | *(your server's model ID)* |

4. Paste your **API key** into the masked field. *(On Windows, your key is encrypted using Windows DPAPI tied to your user account.)*
5. Type the exact **Model** ID you want to use.
6. Click **Save**. The tray tooltip updates to **`Online API • <model>`**.

> **Note on Vision with Online APIs:** If you turn on **Live Screen Vision**, make sure the cloud model you choose supports image inputs (such as GPT-4o, Claude Sonnet, or Gemini Flash/Pro).

---

## 3. Model Chaining (**More models (optional)**)

Available in **all 11 App Modes**, Model Chaining lets you send every message through **up to 6 extra helper models** before your **Base model** writes the final answer you see in the chat (up to **7 models total**).

```mermaid
flowchart LR
    U["Your Message"] --> MLast["Last Added Model<br/>(e.g., Translator)"]
    MLast --> MPrev["Previous Added Model<br/>(e.g., Fact-Checker)"]
    MPrev --> Base["Base Model<br/>(AI model page)"]
    Base --> Out["Final Reply Shown<br/>& Saved in Chat"]
```

### How the Order Works (Important!)
- Your message goes to the **last model added first**.
- Each model passes its output up to the model added before it.
- The **first model added** hands its result to your **Base model**, which writes the final reply shown in the chat window.
- Only the **Base model's** reply is displayed and saved in your chat history.

### Choosing a Chain Flow
In **Settings → AI model → More models (optional)**, pick how both your message and any attached screenshots flow between steps:
- **Message + previous reply — every model sees your message and screenshots** *(Recommended)*: Every chain model and your Base model receive your original message, the previous model's reply, and any attached screenshots (including **Snap & Explain**), with smart handoff guidance when multiple stages inspect the same screen.
- **Previous reply only — only the first model sees your message and screenshots**: Only the first (furthest upstream) model in the chain sees your original message and screenshots; downstream chain models and your Base model work strictly from the previous reply.

### Step-by-Step: Adding a Chained Model
1. Open **Settings → AI model** and scroll down to **More models (optional)**.
2. Choose **Runs:**
   - **On this PC** (Ollama, LM Studio, or another local `llama-server`)
   - **Online API** (OpenAI-compatible service)
3. Enter the **Base URL**, **API key** (optional for local servers), and **Model** ID.
4. Write optional **Instructions for this model** (for example: *"List 3 potential blind spots or factual errors in the user's claim."*).
5. Check or uncheck **Read uploaded files** depending on whether this helper model should also read your reference documents. *(Note: this box stays unchecked if your current App Mode hides Files.)*
6. Click **Add model**, then click **Save** at the bottom of Settings.
7. Use **Edit** or **Remove** anytime to tweak your chain.

### How Screen Vision Works With Model Chaining
When you have one or more chained models configured, screenshots and images from **Live (On-Ask)**, `/see`, pasted/dropped images, pinned screens, region snips, and **Snap & Explain** follow your **Chain flow** setting consistently:
- **`Message + previous reply`:** Every chain model and your Base model receive your message, the prior model's reply, and any attached screenshots, with updated handoff guidance when multiple stages inspect the same screen.
- **`Previous reply only`:** Only the **first (furthest upstream) chain model** (the last model you added) receives your message and screenshots, passing its visual findings down to downstream models and your Base model without duplicating image uploads.
- **Mixed online/local chains & clean fallbacks:** Online API cloud warnings and local `mmproj` vision checks cover every stage that actually receives screenshots—so mixed online+local chains aren't blocked when only non-vision stages lack a local projector. If a stage doesn't support images, Nova retries it cleanly as text-only (falling back to the Base model when needed, without false warnings if an earlier chain model already inspected the screen). *(If you remove chain models while **See screen** is on, Nova reloads local vision automatically.)*
- **Live Watch stays fast:** Proactive **Live Watch** checks always go directly to your Base model, and setups without chain models send all screenshots directly to your Base model as before.

### 3 Practical Recipes for Non-Technical Users
- **Foreign-Language Helper:** Add a helper model with instructions *"Translate the user's message into clear English"* → let your Base model answer warmly in your preferred language.
- **Built-In Fact-Checker / Critic:** Add a helper model with instructions *"Critique the user's draft for unclear logic, missing data, or harsh tone. Output bullet notes only."* → Base model rewrites the draft cleanly using those notes.
- **Supercharged Devil's Advocate (in The Sparring Ring):** Chain a second perspective model so your debate opponent challenges your decision from multiple angles before the Judge scores you.

> **Keep in mind:** Each chained model adds the time of one extra AI reply before your Base model begins streaming. Also note that Activity commands (`/analyze`) bypass the chain and go directly to the Base model.

---

*Next: **[Speech, Captions & Read Aloud →](speech-and-audio.md)***
