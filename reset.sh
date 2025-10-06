#!/usr/bin/env bash
echo "==========================================="
echo "  COCO Ship Log - Full Reset Utility"
echo "==========================================="
echo ""
echo "⚠️  WARNING: This will permanently delete:"
echo "  • Build folder (dist)"
echo "  • node_modules cache"
echo "  • (Browser localStorage must be cleared manually)"
echo ""

read -p "Type YES to confirm and reset: " CONFIRM
if [ "$CONFIRM" != "YES" ]; then
  echo "Reset cancelled."
  exit 0
fi

echo ""
echo "Clearing Vite build artifacts..."
rm -rf dist node_modules

echo ""
echo "Clear browser site data for localhost in your browser settings if needed."
echo "✅ COCO Ship Log environment reset complete."
