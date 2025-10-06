# 🪟 COCO Ship Log — Windows Guide

## 🚀 Getting Started
1. Ensure **Node.js v18+** is installed  
   👉 [Download from nodejs.org](https://nodejs.org/en/download/)
2. Extract the ZIP.
3. Double-click **start-shiplog.bat** to launch the live development server.  
   Your browser will open automatically to <http://localhost:5173>.

---

## 🏗️ Building for Deployment
To create a production build:
1. Double-click **build-shiplog.bat**
2. The optimized site will appear in the `/dist` folder.
3. You can upload `/dist` to:
   - GitHub Pages
   - Netlify
   - Vercel
   - or serve locally from any web server

---

## 🌐 Offline Preview
After building, you can double-click **dist-local-preview.bat**  
to view your `/dist` build offline at <http://localhost:4173>.

---

## ⚙️ Notes
- The app automatically saves all logs, odometer readings, and drafts to `localStorage`.
- “💾 Saving…” appears briefly whenever data is autosaved.
- If you close or refresh, your progress is preserved automatically.
- To reset everything, use **Clear Log** inside the app (you’ll be prompted first).

Happy sailing, Captain Brian! ⚓️
