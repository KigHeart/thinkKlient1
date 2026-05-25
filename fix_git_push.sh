#!/bin/bash
echo "🔧 Fixing DNS and ensuring GitHub connectivity..."

# Windows DNS flush (works in Git Bash or WSL)
if command -v ipconfig &>/dev/null; then
  ipconfig /flushdns
else
  sudo systemd-resolve --flush-caches 2>/dev/null || true
fi

echo "🌐 Checking connectivity to GitHub..."
ping -c 3 github.com || {
  echo "❌ Cannot reach GitHub. Check your internet connection."
  exit 1
}

echo "🔄 Verifying Git remote..."
git remote set-url origin https://github.com/KigHeart/thinKlient.git
git remote -v

echo "🚀 Attempting to push current branch..."
branch=$(git rev-parse --abbrev-ref HEAD)
git push origin "$branch" || {
  echo "⚠️ Push failed. Retrying with reauthentication..."
  git pull origin "$branch" --rebase
  git push origin "$branch"
}

echo "✅ Push completed successfully!"
