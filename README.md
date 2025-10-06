# COCO • Ship Log (Vite + React + TypeScript + Tailwind)

## Quick Start
```bash
npm install
npm run dev
```
Then open http://localhost:5173

## Features
- Autosave with localStorage (voyages, odometer, draft)
- Inline “💾 Saving…” → “⏰ Last saved …” indicator
- Draft restore notice
- Clear Log (with confirmation)
- CSV & Print-to-PDF export
- SVG route map preview

## Notes
- No external map or PDF libraries are required.
- Data is stored under `localStorage` key `shiplog_coco_v1`.
