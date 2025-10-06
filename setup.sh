#!/usr/bin/env bash
echo "==========================================="
echo "  COCO Ship Log - First Run Setup (macOS/Linux)"
echo "==========================================="
echo ""

if ! command -v node &> /dev/null; then
  echo "⚠️  Node.js not found."
  echo "Please install Node.js v18+ from https://nodejs.org/en/download/"
  exit 1
else
  echo "✅ Node.js detected: $(node -v)"
fi

if ! command -v git &> /dev/null; then
  echo "⚠️  Git not found."
  echo "Please install Git (macOS: brew install git, Ubuntu/Debian: sudo apt install git -y)"
  exit 1
else
  echo "✅ Git detected: $(git --version)"
fi

echo ""
echo "Installing dependencies..."
npm install
if [ $? -ne 0 ]; then
  echo "❌ npm install failed. Check your internet connection and try again."
  exit 1
fi

echo ""
echo "✅ Setup complete!"
echo "Starting COCO Ship Log development server..."
npm run dev &

sleep 3
if command -v open &> /dev/null; then
  open "http://localhost:5173"
elif command -v xdg-open &> /dev/null; then
  xdg-open "http://localhost:5173"
else
  echo "🌐 Please open your browser and go to: http://localhost:5173"
fi

echo ""
echo "Welcome aboard, Captain Brian!"
echo "Fair winds and following seas 🌊"
