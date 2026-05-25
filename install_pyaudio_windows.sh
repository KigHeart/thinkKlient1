#!/usr/bin/env bash
# 🧩 Automatically install PyAudio on Windows (no manual downloads)

echo "🔧 Step 1: Installing pipwin (Windows helper for prebuilt packages)..."
pip install --upgrade pip setuptools wheel pipwin

echo "📦 Step 2: Installing PyAudio via pipwin..."
pipwin install pyaudio

echo "✅ Step 3: Verifying PyAudio installation..."
python -c "import pyaudio; print('🎤 PyAudio OK - version:', pyaudio.__version__)"
