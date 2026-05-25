import gradio as gr
import pyttsx3
import speech_recognition as sr

# Initialize microphone and TTS engine
mic = None
mic_available = False

try:
    mic = sr.Microphone()
    mic_available = True
    print("🎤 Microphone initialized.")
except Exception as e:
    print(f"⚠️ Could not initialize microphone: {e}")
    mic_available = False

# Text-to-Speech function
def tutor_response(user_input):
    response = f"👩‍🏫 Tutor says: '{user_input}'"
    
    # Text-to-Speech Output
    if mic_available:
        engine = pyttsx3.init()
        engine.say(response)
        engine.runAndWait()
    return response

# Speech-to-Text function
def get_audio_input():
    if mic_available:
        try:
            print("🎤 Listening for audio...")
            with mic as source:
                audio = sr.Recognizer().listen(source)
                print("🎤 Audio captured!")
            return sr.Recognizer().recognize_google(audio)
        except Exception as e:
            return f"Error: {e}"
    return None

# Gradio interface
iface = gr.Interface(
    fn=lambda user_input: tutor_response(user_input if mic_available else get_audio_input()),
    inputs=gr.Textbox(label="Ask something about CBC", placeholder="Type your question..."),
    outputs="text",
    title="CBC Tutor (Offline Mode)",
    description="Interactive assistant for CBC materials.",
)

# Launch the app
iface.launch(share=True)
