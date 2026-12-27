# Nova Chat End-User License Agreement & Privacy Summary

Maintainer: VLT
Website: https://nova-chat.ai-sandbox.win

Please read this agreement carefully before installing or using Nova Chat.

## 1. Acceptance & Official Release Channels

By installing or running Nova Chat, you agree to this End-User License Agreement and acknowledge our Privacy Policy (https://nova-chat.ai-sandbox.win/privacy-policy) and Terms & Conditions (https://nova-chat.ai-sandbox.win/terms). If you do not agree, cancel installation and do not use the software.

Official desktop releases of Nova Chat are distributed by VLT through our linked GitHub release channels:
- Windows: https://github.com/lester9080626/nova-chat-win-releases
- macOS: https://github.com/lester9080626/nova-chat-mac-releases

## 2. Privacy & Local-First Operation

Nova Chat is built to run privately on your own computer by default with no user account and no app telemetry:
- Local AI inference (llama.cpp), speech recognition (Whisper), document reading, and in-memory screen vision execute locally on your machine (127.0.0.1).
- Chat histories and settings stay in local files on your device. Any API keys you enter are stored locally using Windows DPAPI encryption or macOS user-private file permissions.
- External network requests occur only when you opt to download local runtimes or models, check for updates on GitHub, or connect third-party cloud AI providers you configure with your own API keys (governed by those providers' terms and privacy policies).

Full Privacy Policy: https://nova-chat.ai-sandbox.win/privacy-policy

## 3. Responsible & Lawful Use

Nova Chat gives you direct local control over AI models, audio transcription, and window visibility. By using the software, you agree to follow all applicable laws and these obligations:

- AI Output Accuracy & No Professional Advice: AI models (local or online) can make mistakes, hallucinate facts, or omit critical details. Outputs are provided for informational and productivity assistance only and must not be relied upon as professional medical, legal, financial, tax, or safety-critical advice. Always verify important outputs independently.
- Optional Default Local Model: If you choose to download the default local model, Nova Chat downloads an abliterated (reduced-refusal) build of Google's Gemma 4 E4B-IT so benign creative, coding, or personal prompts are not falsely refused. You are solely responsible for all prompts you submit and outputs you generate or share, and you must comply with applicable laws and the Gemma Prohibited Use Policy: https://ai.google.dev/gemma/prohibited_use_policy. You may switch to any standard GGUF model or cloud provider at any time.
- Audio & Meeting Recording Consent: System-audio loopback and microphone transcription can capture other people's voices during calls, meetings, lectures, or media playback. You are solely responsible for notifying participants and obtaining any legally required prior consent under applicable one-party or all-party consent laws, including the Philippine Anti-Wiretapping Act (Republic Act No. 4200), U.S. federal and state consent laws, and EU/UK data protection laws.
- Screen-Share Capture Exclusion ("Hide from Screen Sharing"): Display-affinity exclusion is intended for personal desktop privacy, such as keeping private notes out of livestreams, recordings, or presentations. You must not use this feature to violate employment agreements, non-disclosure agreements (NDAs), academic integrity policies, proctored examinations, or live interview rules. Technical Limitation Notice: OS display-affinity flags apply only to standard OS screen-capture APIs and are not guaranteed to block hardware capture cards, camera recordings, kernel-level proctoring or monitoring drivers, or unsupported OS versions.

## 4. Third-Party Software & Models

Nova Chat integrates or optionally downloads third-party open-source components and models governed by their respective licenses and terms:
- Local Inference & Speech: llama.cpp, whisper.cpp, and Whisper.net.
- Optional Neural Voices: Kokoro-82M and sherpa-onnx (Apache-2.0), plus eSpeak NG phonemizer data (GPL-3.0).
- AI Models: Google Gemma Terms of Use (https://ai.google.dev/gemma/terms) and the license of any custom GGUF model or external API provider you choose to use.

VLT does not control, endorse, or assume responsibility for third-party models, external cloud APIs, uptime, pricing, or generated outputs.

## 5. Unsigned Builds, Warranty Disclaimer, Liability & Governing Law

- Unsigned Builds: Independent builds of Nova Chat may not be signed with paid Microsoft Authenticode or Apple Developer ID certificates, which can trigger Windows SmartScreen or macOS Gatekeeper prompts. Always verify that your installer came directly from our official release channels before proceeding.
- Disclaimer of Warranties ("AS IS"): To the maximum extent permitted by applicable law, Nova Chat is provided on an "AS IS" and "AS AVAILABLE" basis without warranties of any kind, whether express, implied, or statutory, including implied warranties of merchantability, fitness for a particular purpose, non-infringement, or uninterrupted, error-free, or capture-proof operation.
- Limitation of Liability: To the maximum extent permitted by applicable law, VLT and its maintainers shall not be liable for any indirect, incidental, special, consequential, exemplary, or punitive damages, or any loss of data, profits, goodwill, or business interruption arising out of or related to your use of Nova Chat or generated AI outputs. Nothing in this agreement excludes or limits mandatory consumer rights that cannot lawfully be excluded under applicable law (including, where applicable, the Consumer Act of the Philippines, RA 7394, or mandatory EU/UK consumer protection laws).
- Governing Law: This agreement is governed by the laws of the Republic of the Philippines, without regard to conflict-of-law principles, except where mandatory consumer protection laws in your country of residence apply.

Full Terms & Conditions: https://nova-chat.ai-sandbox.win/terms
