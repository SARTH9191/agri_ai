# 🔊 Multilingual Text-to-Speech (Voice Output) Implementation Guide

## ✅ What We've Implemented

You now have a **comprehensive multilingual TTS (Text-to-Speech) system** with:

### 🎯 Features

1. **Dual TTS System**
   - **Backend TTS (gTTS)**: High-quality, accurate pronunciation for Hindi/Marathi/English
   - **Frontend TTS (Web Speech API)**: Browser-based fallback if backend fails
   - Automatic switching between both methods

2. **Multilingual Support**
   - ✅ English (en)
   - ✅ हिंदी Hindi (hi)
   - ✅ मराठी Marathi (mr)

3. **Auto-Language Detection**
   - Detects Devanagari script (Hindi/Marathi)
   - Distinguishes between Hindi and Marathi words
   - Detects romanized Hindi/Marathi text
   - Falls back to English if uncertain

4. **Voice Controls**
   - 🔊 **Replay**: Replay the AI response
   - ⏹️ **Stop**: Stop ongoing speech
   - Automatic playback after response
   - Visual feedback (Speaking... indicator)

5. **Smart Fallback System**
   ```
   User Query → AI Response → Backend gTTS → If fails → Browser Web Speech API → If fails → Silent (no disruption)
   ```

---

## 🚀 Installation & Setup

### Step 1: Install gTTS (Google Text-to-Speech)

Run this command in your backend directory:

```bash
cd backend
pip install gtts
```

Or add to `requirements.txt`:
```
gtts==2.3.2
```

### Step 2: Restart Backend Server

```bash
cd backend
python main.py
```

### Step 3: Restart Frontend (if running)

```bash
cd frontend
npm start
```

---

## 🎤 How It Works

### Architecture Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    USER VOICE INPUT                          │
│  (Speech-to-Text: Hindi/Marathi/English)                    │
└─────────────────┬───────────────────────────────────────────┘
                  │
                  v
┌─────────────────────────────────────────────────────────────┐
│          VOICE ASSISTANT AGENT (Backend)                     │
│  - Auto-detect language from text                           │
│  - Process command (weather, soil, market, etc.)            │
│  - Generate response in detected language                   │
└─────────────────┬───────────────────────────────────────────┘
                  │
                  v
┌─────────────────────────────────────────────────────────────┐
│                   TEXT-TO-SPEECH (TTS)                       │
│                                                              │
│  Method 1: Backend gTTS (Preferred)                         │
│  ├─ POST /text_to_speech?text=...&language=hi              │
│  ├─ Returns audio/mpeg stream                               │
│  └─ High-quality natural voice                              │
│                                                              │
│  Method 2: Browser Web Speech API (Fallback)                │
│  ├─ window.speechSynthesis.speak()                          │
│  ├─ Uses system voices (hi-IN, mr-IN, en-US)               │
│  └─ Works offline                                            │
└─────────────────┬───────────────────────────────────────────┘
                  │
                  v
┌─────────────────────────────────────────────────────────────┐
│                  USER HEARS RESPONSE                         │
│            (Audio in their native language)                  │
└─────────────────────────────────────────────────────────────┘
```

---

## 📝 Code Changes Summary

### 1. Backend: `main.py`

**Added new endpoint `/text_to_speech`**:
```python
@app.post("/text_to_speech")
async def text_to_speech(text: str, language: str = "en"):
    """Convert text to speech audio (Hindi/Marathi/English)"""
    from gtts import gTTS
    
    # Create TTS with proper language code
    tts = gTTS(text=text, lang=language, slow=False)
    
    # Return audio stream
    audio_buffer = io.BytesIO()
    tts.write_to_fp(audio_buffer)
    audio_buffer.seek(0)
    
    return StreamingResponse(audio_buffer, media_type="audio/mpeg")
```

### 2. Backend: `voice_assistant_agent.py`

**Added auto-language detection**:
```python
def _detect_language(self, text: str) -> str:
    """Auto-detect language from text based on character scripts"""
    # Detects Devanagari script (Hindi/Marathi)
    # Distinguishes between Hindi and Marathi specific words
    # Handles romanized text (mausam, barish, etc.)
    # Returns: "en", "hi", or "mr"
```

**Enhanced process_command**:
```python
def process_command(self, text: str, language: str = "en"):
    # Auto-detect language if not specified
    detected_lang = self._detect_language(text)
    if detected_lang and detected_lang != language:
        language = detected_lang  # Override with detected
```

### 3. Frontend: `VoiceAssistant.js`

**Enhanced TTS function with dual system**:
```javascript
const speakText = async (text, lang) => {
  // Method 1: Backend gTTS (preferred)
  try {
    const audioResponse = await axios.post(
      `${apiUrl}/text_to_speech`,
      null,
      { params: { text, language: lang }, responseType: 'blob' }
    );
    
    const audioBlob = new Blob([audioResponse.data], { type: 'audio/mpeg' });
    const audio = new Audio(URL.createObjectURL(audioBlob));
    await audio.play();
    return;
  } catch (error) {
    console.warn('Falling back to browser TTS');
  }
  
  // Method 2: Browser Web Speech API (fallback)
  const utterance = new SpeechSynthesisUtterance(text);
  utterance.lang = lang === 'hi' ? 'hi-IN' : lang === 'mr' ? 'mr-IN' : 'en-US';
  window.speechSynthesis.speak(utterance);
};
```

**Added voice controls**:
```javascript
const stopSpeech = () => {
  if (currentAudio) currentAudio.pause();
  if ('speechSynthesis' in window) window.speechSynthesis.cancel();
};

const replaySpeech = () => {
  if (response) speakText(response, language);
};
```

---

## 🧪 Testing the System

### Test 1: English Voice Output
1. Click the 🎤 microphone button
2. Say: **"What's the weather?"**
3. ✅ Should hear response in English

### Test 2: Hindi Voice Output
1. Change language to **हिंदी (Hindi)**
2. Click ⌨️ Type button
3. Type: **"मौसम कैसा है?"** (How's the weather?)
4. ✅ Should hear response in Hindi

### Test 3: Marathi Voice Output
1. Change language to **मराठी (Marathi)**
2. Click ⌨️ Type button
3. Type: **"हवामान कसे आहे?"** (How's the weather?)
4. ✅ Should hear response in Marathi

### Test 4: Auto-Detection
1. Keep language as **English**
2. Type: **"बारिश होगी?"** (Will it rain? - in Hindi)
3. ✅ Should auto-detect Hindi and respond in Hindi

### Test 5: Voice Controls
1. Ask any question
2. Wait for response to play
3. Click **⏹️ Stop** to stop speech
4. Click **🔊 Replay** to hear again

---

## 🎯 Language Detection Logic

### Devanagari Script Detection
- Checks for characters in Unicode range: `\u0900` - `\u097F`
- If >30% Devanagari → Hindi or Marathi

### Hindi vs Marathi Distinction
**Hindi indicators**: है, हैं, क्या, कैसे, आप, मिट्टी, बारिश
**Marathi indicators**: आहे, आहेत, काय, कशी, तुम्ही, माती, पाऊस

### Romanized Text Detection
**Hindi romanized**: mausam, barish, mitti, kaise, aap
**Marathi romanized**: hava, paus, maati, kashi, tumhi

---

## 🔧 Troubleshooting

### Issue 1: "gTTS not installed" error
**Solution**:
```bash
pip install gtts
```

### Issue 2: No audio plays (backend TTS fails)
**Solution**: System automatically falls back to browser Web Speech API
- Check browser console for errors
- Ensure browser supports Web Speech API (Chrome, Edge, Safari)

### Issue 3: Hindi/Marathi pronunciation incorrect
**Backend TTS (gTTS)**: Usually accurate
**Browser TTS**: Quality depends on system voices installed
- Windows: Install Hindi/Marathi language packs
- Android: Install Google Text-to-Speech
- iOS: Built-in support

### Issue 4: Cannot stop speech
**Solution**: 
- Backend TTS: Audio object is properly stopped with `audio.pause()`
- Browser TTS: Use `window.speechSynthesis.cancel()`

---

## 🌟 Benefits of This System

### 1. **Farmer-Friendly**
- Farmers can hear responses in their native language
- No need to read text (helpful for low literacy)

### 2. **Accessibility**
- Visually impaired users can use the system
- Hands-free operation while working in fields

### 3. **Natural Experience**
- High-quality natural voices (gTTS)
- Proper pronunciation of Hindi/Marathi words

### 4. **Robust & Reliable**
- Dual fallback system ensures speech always works
- Graceful degradation (backend → browser → silent)

### 5. **Smart Detection**
- Automatically detects language from input
- No need to manually switch language every time

---

## 📊 API Reference

### POST `/text_to_speech`

**Description**: Convert text to speech audio

**Parameters**:
- `text` (string, required): Text to convert to speech
- `language` (string, optional): Language code (en/hi/mr), default: "en"

**Returns**: Audio stream (audio/mpeg)

**Example**:
```javascript
const response = await axios.post(
  'http://localhost:8000/text_to_speech',
  null,
  {
    params: {
      text: 'नमस्ते! मैं आपका स्मार्ट फार्मिंग सहायक हूँ।',
      language: 'hi'
    },
    responseType: 'blob'
  }
);

const audioBlob = new Blob([response.data], { type: 'audio/mpeg' });
const audio = new Audio(URL.createObjectURL(audioBlob));
audio.play();
```

---

## 🎓 Example Conversations

### Example 1: Weather Query (Hindi)
**User** (speaks): "आज का मौसम कैसा है?" *(What's the weather today?)*

**System**:
1. Speech-to-Text: "आज का मौसम कैसा है?"
2. Auto-detects: Hindi (hi)
3. Processes command: weather intent
4. Generates response: "मैं आपके लिए मौसम की जानकारी देख रहा हूँ..."
5. **Speaks aloud** (gTTS): Natural Hindi voice

### Example 2: Soil Health (Marathi)
**User** (types): "माती कशी आहे?" *(How's the soil?)*

**System**:
1. Auto-detects: Marathi (mr)
2. Processes: soil intent
3. Response: "मी तुमची मातीची आरोग्य स्थिती तपासतो आहे. ओलावा: 65%, pH: 6.8, तापमान: 25°C"
4. **Speaks aloud** (gTTS): Natural Marathi voice

### Example 3: Market Prices (English)
**User** (speaks): "What are wheat prices?"

**System**:
1. Detects: English (en)
2. Processes: market intent
3. Response: "Current wheat price is ₹2,100 per quintal. Market trend: Rising (+5%)"
4. **Speaks aloud**: Clear English voice

---

## 🚀 Next Steps

### Enhancement Ideas

1. **Adjust Speech Speed**
   ```javascript
   utterance.rate = 0.8; // Slower for elderly farmers
   ```

2. **Add More Languages**
   - Punjabi (pa)
   - Tamil (ta)
   - Telugu (te)
   - Bengali (bn)

3. **Offline Support**
   - Cache gTTS audio for common responses
   - Pre-generate responses for offline use

4. **Voice Selection**
   - Let users choose male/female voice
   - Different voice personalities

5. **Emotion in Voice**
   - Happy tone for good news (prices up)
   - Urgent tone for weather alerts

---

## 📱 User Guide (for Farmers)

### How to Use Voice Output

1. **Ask a Question**
   - Press 🎤 to speak, or
   - Press ⌨️ to type

2. **Select Your Language**
   - English
   - हिंदी (Hindi)
   - मराठी (Marathi)

3. **Listen to Response**
   - System speaks automatically
   - Audio plays in your language

4. **Control Audio**
   - 🔊 **Replay**: Hear again
   - ⏹️ **Stop**: Stop speaking
   - **Close**: Exit and ask another question

### Tips
- Speak clearly near microphone
- Use simple sentences
- You can type if speech recognition fails
- System auto-detects your language

---

## 📋 Technical Specifications

### Backend TTS (gTTS)
- **Library**: gTTS (Google Text-to-Speech)
- **Voice Quality**: High (Google Cloud TTS)
- **Languages**: 100+ languages supported
- **Audio Format**: MP3 (audio/mpeg)
- **Latency**: ~1-2 seconds
- **Offline**: ❌ Requires internet

### Browser TTS (Web Speech API)
- **API**: SpeechSynthesis
- **Voice Quality**: Medium (system voices)
- **Languages**: Depends on OS
- **Audio Format**: Native (no file)
- **Latency**: <500ms
- **Offline**: ✅ Works offline (if voices installed)

### Language Support Matrix
| Language | Code | gTTS | Browser | Auto-Detect |
|----------|------|------|---------|-------------|
| English  | en   | ✅   | ✅      | ✅          |
| Hindi    | hi   | ✅   | ✅      | ✅          |
| Marathi  | mr   | ✅   | ✅      | ✅          |

---

## ✅ Checklist

- [x] Install gTTS library
- [x] Add `/text_to_speech` endpoint
- [x] Implement dual TTS system (backend + browser)
- [x] Add auto-language detection
- [x] Add voice controls (replay, stop)
- [x] Test with Hindi text
- [x] Test with Marathi text
- [x] Test with English text
- [x] Test auto-detection
- [x] Test fallback mechanism

---

## 🎉 Success!

Your Smart Farming AI now has **full multilingual voice output support**! Farmers can:
- ✅ Hear responses in Hindi/Marathi/English
- ✅ Get accurate pronunciation (gTTS)
- ✅ Control audio playback
- ✅ Experience seamless auto-language detection

**Ready for judge demonstration! 🏆**

---

## 📞 Support

If you encounter issues:
1. Check backend logs: `python main.py`
2. Check browser console (F12)
3. Verify gTTS installed: `pip show gtts`
4. Test endpoint directly: 
   ```
   http://localhost:8000/text_to_speech?text=Hello&language=en
   ```

---

**Created by**: Smart Farming AI Team  
**Date**: February 2026  
**Version**: 1.0
