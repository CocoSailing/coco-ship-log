import React, { useEffect, useMemo, useState } from "react";

type Voyage = {
  date: string;
  departure: string;
  arrival: string;
  crew?: number | string;
  distance?: string;
  lat?: number | string;
  lon?: number | string;
  notes?: string;
};

type Draft = {
  date?: string;
  departure?: string;
  arrival?: string;
  crew?: string;
  distance?: string;
  lat?: string;
  lon?: string;
  notes?: string;
};

const sortByDateAsc = (arr: Voyage[]) =>
  [...arr].sort((a, b) => new Date(a.date).getTime() - new Date(b.date).getTime());

const validateVoyage = (v: Partial<Voyage> | Partial<Draft>) => {
  const errors: Record<string, string> = {};
  if (!v.date) errors.date = "Date is required";
  if (!v.departure?.trim()) errors.departure = "Departure is required";
  if (!v.arrival?.trim()) errors.arrival = "Arrival is required";
  return errors;
};

const initialDraft: Draft = { date: "", departure: "", arrival: "", crew: "", distance: "", lat: "", lon: "", notes: "" };

export default function App() {
  const [theme, setTheme] = useState<string>(() => localStorage.getItem("theme") || "dark");
  useEffect(() => {
    const html = document.documentElement;
    if (theme === "dark") html.classList.add("dark"); else html.classList.remove("dark");
    localStorage.setItem("theme", theme);
  }, [theme]);

  const [voyages, setVoyages] = useState<Voyage[]>([]);
  const [draft, setDraft] = useState<Draft>(initialDraft);
  const [errors, setErrors] = useState<Record<string, string>>({});
  const sorted = useMemo(() => sortByDateAsc(voyages), [voyages]);

  function handleChange(e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) {
    const { name, value } = e.target;
    setDraft((d) => ({ ...d, [name]: value }));
    if (errors[name]) setErrors((prev) => ({ ...prev, [name]: "" }));
  }

  function playAudio(urls: string[]) {
    const url = urls.shift();
    if (!url) return;
    const a = new Audio(url);
    a.volume = 0.25;
    a.play().catch(() => playAudio(urls));
  }

  function toggleTheme() {
    const newTheme = theme === "dark" ? "light" : "dark";
    setTheme(newTheme);
    playAudio(newTheme === "light" ? ["/sounds/toggle-on.mp3", "/sounds/toggle-on.wav"]
                                   : ["/sounds/toggle-off.mp3", "/sounds/toggle-off.wav"]);
  }

  function addVoyage(e: React.FormEvent) {
    e.preventDefault();
    const errs = validateVoyage(draft);
    if (Object.keys(errs).length) { setErrors(errs); return; }
    playAudio(["/sounds/log-success.mp3", "/sounds/log-success.wav"]);
    setVoyages((prev) => sortByDateAsc([...prev, {
      date: draft.date || "", departure: draft.departure || "", arrival: draft.arrival || "",
      crew: draft.crew || "", distance: draft.distance || "", lat: draft.lat || "", lon: draft.lon || "", notes: draft.notes || ""
    }]));
    setDraft(initialDraft); setErrors({});
  }

  function exportCSV() {
    const startDate = sorted[0]?.date || "start";
    const endDate = sorted[sorted.length - 1]?.date || "end";
    const filename = `Ship_Log_COCO_${startDate}_to_${endDate}.csv`;
    const headers = ["Date,Departure,Arrival,Crew,Distance,Latitude,Longitude,Notes"];
    const rows = sorted.map(v => `${v.date},${v.departure},${v.arrival},${v.crew ?? ""},${v.distance ?? ""},${v.lat ?? ""},${v.lon ?? ""},${(v.notes ?? "").replace(/\n/g, " ")}`);
    const csv = headers.concat(rows).join("\n");
    const blob = new Blob([csv], { type: "text/csv" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url; a.download = filename; a.click(); URL.revokeObjectURL(url);
  }

  function exportPDF() { window.print(); }

  return (
    <div className="min-h-screen bg-[#0a1628] text-slate-100">
      <header className="sticky top-0 z-10 border-b border-slate-800 bg-[#13213d]/90 backdrop-blur">
        <div className="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between gap-6">
          <div>
            <h1 className="text-xl md:text-2xl font-semibold tracking-tight">COCO • Ship Log (Helm Edition)</h1>
            <p className="text-sm text-slate-400">Skipper: Brian Autry</p>
          </div>
          <div className="flex items-center gap-2">
            <button onClick={() => (document.getElementById('update-modal') as HTMLDialogElement).showModal()} className="border border-slate-700 rounded-md px-3 py-2 hover:bg-slate-800">⚙️ Check for Updates</button>
            <button onClick={exportCSV} className="border border-slate-700 rounded-md px-3 py-2 hover:bg-slate-800">⬇️ CSV</button>
            <button onClick={exportPDF} className="border border-slate-700 rounded-md px-3 py-2 hover:bg-slate-800">⬇️ PDF</button>
          </div>
        </div>
      </header>

      <main className="max-w-7xl mx-auto px-6 py-6 space-y-8">
        <section className="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <form onSubmit={addVoyage} className="col-span-1 border border-slate-800 rounded-2xl shadow p-4 bg-[#111e35]">
            <h2 className="text-lg font-semibold mb-4">New Voyage</h2>
            <div className="space-y-3">
              <div>
                <input name="date" value={draft.date} onChange={handleChange} type="date" placeholder="Date" className={"w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2 " + (errors.date ? "border-red-500" : "")} />
                {errors.date && <p className="text-red-400 text-sm mt-1">{errors.date}</p>}
              </div>
              <div>
                <input name="departure" value={draft.departure} onChange={handleChange} placeholder="Departure Port" className={"w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2 " + (errors.departure ? "border-red-500" : "")} />
                {errors.departure && <p className="text-red-400 text-sm mt-1">{errors.departure}</p>}
              </div>
              <div>
                <input name="arrival" value={draft.arrival} onChange={handleChange} placeholder="Arrival Port" className={"w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2 " + (errors.arrival ? "border-red-500" : "")} />
                {errors.arrival && <p className="text-red-400 text-sm mt-1">{errors.arrival}</p>}
              </div>
              <div className="grid grid-cols-2 gap-3">
                <input name="crew" value={draft.crew} onChange={handleChange} placeholder="Crew" className="w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2" />
                <input name="distance" value={draft.distance} onChange={handleChange} placeholder="Distance (NM)" type="number" className="w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2" />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <input name="lat" value={draft.lat} onChange={handleChange} placeholder="Latitude" className="w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2" />
                <input name="lon" value={draft.lon} onChange={handleChange} placeholder="Longitude" className="w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2" />
              </div>
              <textarea name="notes" value={draft.notes} onChange={handleChange} placeholder="Notes" className="w-full bg-[#0f1a30] border border-slate-700 rounded-md px-3 py-2 h-20" />
              <button type="submit" className="w-full mt-2 bg-blue-600 hover:bg-blue-500 text-white rounded-md px-4 py-2">➕ Add Log</button>
            </div>
          </form>

          <div className="lg:col-span-2 border border-slate-800 rounded-2xl shadow p-4 bg-[#111e35]">
            <h2 className="text-lg font-semibold mb-3">Voyage Logbook</h2>
            <div className="overflow-x-auto">
              <table className="w-full border-collapse">
                <thead>
                  <tr className="bg-[#0f1a30]">
                    <th className="border border-slate-800 px-2 py-2">Date</th>
                    <th className="border border-slate-800 px-2 py-2">Departure</th>
                    <th className="border border-slate-800 px-2 py-2">Arrival</th>
                    <th className="border border-slate-800 px-2 py-2">Crew</th>
                    <th className="border border-slate-800 px-2 py-2">Distance</th>
                  </tr>
                </thead>
                <tbody>
                  {sorted.map((v, i) => (
                    <tr key={i} className="odd:bg-[#0f1a30]">
                      <td className="border border-slate-800 px-2 py-2">{v.date}</td>
                      <td className="border border-slate-800 px-2 py-2">{v.departure}</td>
                      <td className="border border-slate-800 px-2 py-2">{v.arrival}</td>
                      <td className="border border-slate-800 px-2 py-2">{String(v.crew ?? "")}</td>
                      <td className="border border-slate-800 px-2 py-2">{v.distance}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </section>
      </main>

      <footer className="fixed bottom-2 right-3 text-xs text-slate-400 pointer-events-none">
        © COCO — Skipper Brian Autry • v1.0.1 — COCO Helm Edition — Built Oct 2025
      </footer>

      <button onClick={toggleTheme} className="fixed bottom-5 right-5 z-50 p-3 rounded-full shadow-[0_0_12px_#38bdf8] bg-blue-600 text-white hover:shadow-[0_0_20px_#38bdf8] dark:bg-blue-400 dark:hover:bg-blue-300 transition-all" title={theme === 'dark' ? 'Switch to Day Mode' : 'Switch to Night Mode'}>
        {theme === 'dark' ? '☀️' : '🌙'}
      </button>

      <dialog id="update-modal" className="backdrop:bg-black/50 rounded-lg p-0">
        <UpdateModal />
      </dialog>
    </div>
  );
}

function UpdateModal() {
  const [status, setStatus] = useState<"idle" | "ok" | "new" | "offline">("idle");
  const [latestTag, setLatestTag] = useState<string>("");
  const localVersion = "1.0.1";

  useEffect(() => {
    (async () => {
      try {
        const ctrl = new AbortController();
        const to = setTimeout(() => ctrl.abort(), 6000);
        const res = await fetch("https://api.github.com/repos/CocoSailing/coco-ship-log/releases/latest", { signal: ctrl.signal });
        clearTimeout(to);
        if (!res.ok) throw new Error("bad status");
        const data = await res.json();
        const tag = String(data.tag_name || "").replace(/^v/, "");
        setLatestTag(tag);
        if (!tag || tag === localVersion) setStatus("ok");
        else setStatus("new");
      } catch {
        setStatus("offline");
      }
    })();
  }, []);

  return (
    <form method="dialog" className="min-w-[320px] max-w-[520px] bg-[#111e35] text-slate-100 border border-slate-800 rounded-lg overflow-hidden">
      <div className="p-4 border-b border-slate-800 bg-[#13213d]">
        <h3 className="font-semibold">Check for Updates</h3>
      </div>
      <div className="p-4 space-y-2">
        {status === "idle" && <p>Checking GitHub releases…</p>}
        {status === "ok" && <p>✅ COCO Ship Log v{localVersion} is current.</p>}
        {status === "new" && (
          <div>
            <p>⚓ A new version is available: v{latestTag}</p>
            <p className="text-slate-400 text-sm mt-1">Visit GitHub to download the latest release.</p>
          </div>
        )}
        {status === "offline" && <p>⚠️ Could not reach update server. You appear to be offline.</p>}
      </div>
      <div className="p-3 border-t border-slate-800 flex items-center justify-end gap-2">
        {status === "new" && (
          <a href="https://github.com/CocoSailing/coco-ship-log/releases/latest" target="_blank" className="px-3 py-2 rounded-md bg-blue-600 hover:bg-blue-500 text-white">
            Open GitHub
          </a>
        )}
        <button className="px-3 py-2 rounded-md border border-slate-700 hover:bg-slate-800">Close</button>
      </div>
    </form>
  );
}
