<!DOCTYPE html>
<html lang="hu">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#2f6f5e">
<link rel="manifest" href="manifest.json">
<link rel="icon" href="icon-512.png">
<title>Vendégház – foglalások</title>
<style>
:root{--bg:#f6f4ef;--card:#fff;--text:#2a2a2a;--muted:#77736b;--accent:#2f6f5e;--busy:#c4553b;--free:#3d9970;--line:#e2ddd3;color-scheme:light}
@media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--bg:#1b1d1c;--card:#252827;--text:#eceae4;--muted:#9c978c;--accent:#5fb39a;--busy:#e07a5f;--free:#5fb39a;--line:#3a3d3b;color-scheme:dark}}
:root{box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
*{box-sizing:border-box}
html{scroll-padding-top:env(safe-area-inset-top,0px)}
body{margin:0;font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;background:var(--bg);color:var(--text);line-height:1.4}
.wrap{max-width:1000px;margin:0 auto;padding:16px}
h1{font-size:1.4rem;margin:0 0 4px}
h2{font-size:1.1rem;margin:24px 0 10px}
.muted{color:var(--muted);font-size:.9rem}
.card{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:14px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:10px}
.room{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:10px}
.room .n{font-weight:600;font-size:.95rem}
.room .s{font-size:.9rem;margin-top:4px;word-break:break-word}
.badge{display:inline-block;font-size:.72rem;padding:2px 8px;border-radius:999px;color:#fff;margin-top:6px}
.busy{background:var(--busy)} .free{background:var(--free)}
form{display:grid;grid-template-columns:1fr 1fr;gap:10px}
form .full{grid-column:1/-1}
label{display:flex;flex-direction:column;font-size:.85rem;color:var(--muted);gap:4px}
input[type=text],input[type=tel],input[type=date],input:not([type]),select{font:inherit;padding:9px 10px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--text);width:100%}
button{font:inherit;padding:10px 16px;border:0;border-radius:8px;background:var(--accent);color:#fff;cursor:pointer}
button:disabled{opacity:.6;cursor:default}
button.ghost{background:transparent;color:var(--accent);border:1px solid var(--line);padding:6px 10px;font-size:.85rem}
button.danger{background:var(--busy);color:#fff;border-color:var(--busy)}
button.nav{background:var(--card);color:var(--text);border:1px solid var(--line);padding:6px 12px}
.units{border:1px solid var(--line);border-radius:10px;padding:6px 12px;background:var(--bg)}
.urow{display:flex;justify-content:space-between;align-items:center;gap:8px;padding:7px 0;border-bottom:1px solid var(--line)}
.urow:last-child{border-bottom:0}
.uchk{display:flex;flex-direction:row;align-items:center;gap:8px;color:var(--text);font-size:.92rem}
.urow select{width:auto;min-width:150px}
.joinrow{display:none;flex-direction:row;align-items:center;gap:8px;color:var(--text);font-size:.92rem;margin-top:8px}
.formbtns{display:flex;gap:8px;flex-wrap:wrap}
.msg{font-size:.9rem;min-height:1.2em}
.err{color:var(--busy)}
.calhead{display:flex;justify-content:space-between;align-items:center;gap:8px;margin-bottom:10px}
.calwrap{overflow-x:auto;-webkit-overflow-scrolling:touch}
table.cal{border-collapse:collapse;font-size:.75rem;width:100%}
table.cal th,table.cal td{border:1px solid var(--line);text-align:center;padding:0;min-width:24px;height:28px}
table.cal th.ulabel{position:sticky;left:0;background:var(--card);text-align:left;padding:4px 8px;white-space:nowrap;font-weight:600;z-index:1}
table.cal th.dh{font-weight:500;color:var(--muted);height:auto;padding:4px 0}
table.cal td.hit{cursor:pointer}
table.cal .tod{color:var(--accent);font-weight:700}
table.cal td.wk{background:rgba(127,127,127,.06)}
.legend{display:flex;flex-wrap:wrap;gap:6px;margin-top:12px}
.chip{font-size:.8rem;padding:4px 10px;border-radius:999px;color:#fff;cursor:pointer;border:0}
.detail{display:none;margin-top:12px}
.booking{display:flex;justify-content:space-between;gap:12px;align-items:flex-start;padding:10px 0;border-bottom:1px solid var(--line)}
.booking:last-child{border-bottom:0}
.booking .name{font-weight:600}
.actions{display:flex;gap:6px;flex-wrap:wrap;margin-top:8px}
.editing{outline:2px solid var(--accent);outline-offset:4px}
.backup{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
@media (max-width:560px){form{grid-template-columns:1fr}.urow select{min-width:120px}}
</style>
</head>
<body>
<div class="wrap">
  <h1>Vendégház – foglalások</h1>
  <div class="muted" id="todayLabel"></div>
  <div class="msg" id="flash"></div>

  <h2>Egységek ma</h2>
  <div class="grid" id="todayGrid"></div>

  <h2>Havi naptár</h2>
  <div class="card">
    <div class="calhead">
      <button class="nav" id="prev">‹</button>
      <strong id="mlabel"></strong>
      <button class="nav" id="next">›</button>
    </div>
    <div class="calwrap"><table class="cal" id="cal"></table></div>
    <div class="legend" id="legend"></div>
    <div class="card detail" id="detail" style="margin-top:12px"></div>
  </div>

  <h2 id="formTitle">Új foglalás</h2>
  <div class="card" id="formCard">
    <form id="f">
      <label>Vendég neve<input name="name" type="text" required></label>
      <label>Telefonszám<input name="phone" type="tel" required></label>
      <label>Érkezés<input name="checkin" type="date" required></label>
      <label>Távozás<input name="checkout" type="date" required></label>
      <label class="full">Megjegyzés<input name="notes" type="text" placeholder="pl. reggeli, késői érkezés"></label>
      <div class="full">
        <div class="muted" style="margin-bottom:6px">Egységek (több is választható) és extra ágyak</div>
        <div class="units" id="units"></div>
        <label class="joinrow" id="joinWrap"><input type="checkbox" id="joined"> Összenyitva (a két apartman egy egységként)</label>
        <div class="muted" id="sum" style="margin-top:8px"></div>
      </div>
      <div class="full formbtns">
        <button type="submit" id="saveBtn">Mentés</button>
        <button type="button" class="ghost" id="cancelBtn" style="display:none">Mégse</button>
      </div>
      <div class="full msg" id="msg"></div>
    </form>
  </div>

  <h2>Közelgő foglalások</h2>
  <div class="card" id="list"></div>

  <h2>Mentés és visszaállítás</h2>
  <div class="card backup">
    <button id="exportBtn">Mentés fájlba</button>
    <button class="ghost" id="importBtn">Visszaállítás fájlból</button>
    <input type="file" id="importFile" accept="application/json,.json" hidden>
    <div class="muted" style="width:100%">Rendszeresen készíts mentést: az adatok a tableten vannak, és az app törlésekor elvesznek.</div>
  </div>
</div>

<script>
// ---- Inventory ----------------------------------------------------------
// R1–R10: két ágyas szobák, pótággyal 3 főre bővíthetők
// A1–A2: 4 fős apartmanok konyhával, egyenként 2 pótággyal 6 főre bővíthetők
const UNITS = [];
for (let i = 1; i <= 10; i++)
  UNITS.push({ id: "R" + i, short: i + ". szoba", long: i + ". szoba (2 ágyas)", base: 2, maxExtra: 1, extraLabel: "pótágy / gyerekágy" });
for (let i = 1; i <= 2; i++)
  UNITS.push({ id: "A" + i, short: i + ". apartman", long: i + ". apartman (4 fő, konyha)", base: 4, maxExtra: 2, extraLabel: "pótágy" });
const UNIT = Object.fromEntries(UNITS.map(u => [u.id, u]));
const MONTHS = ["január","február","március","április","május","június","július","augusztus","szeptember","október","november","december"];
const KEY = "vendeghaz-bookings-v1";

// ---- Helpers ------------------------------------------------------------
const pad = n => String(n).padStart(2, "0");
const iso = dt => `${dt.getFullYear()}-${pad(dt.getMonth() + 1)}-${pad(dt.getDate())}`;
const now = new Date();
const todayStr = iso(now);
const el = (tag, props = {}, ...kids) => {
  const e = document.createElement(tag);
  Object.assign(e, props);
  kids.filter(k => k != null && k !== false).forEach(k => e.append(k));
  return e;
};
const hue = id => { let h = 0; for (const c of String(id)) h = (h * 31 + c.charCodeAt(0)) % 360; return h; };
const colorOf = b => `hsl(${hue(b.id)} 55% 48%)`;
const covers = (b, ds) => b.checkin <= ds && ds < b.checkout;
const overlap = (a, b) => a.checkin < b.checkout && b.checkin < a.checkout;
const usesUnit = (b, u) => b.units.some(x => x.unit === u);
const nightsOf = b => Math.round((new Date(b.checkout) - new Date(b.checkin)) / 86400000);
const personsOf = units => units.reduce((s, u) => s + (UNIT[u.unit]?.base || 0) + (u.extra || 0), 0);
const newId = () => "b" + Date.now().toString(36) + Math.random().toString(36).slice(2, 7);

function norm(b) {
  const units = (b.units && b.units.length) ? b.units : [{ unit: "R" + b.room, extra: 0 }];
  return { ...b, units, joined: !!b.joined, persons: personsOf(units) };
}

// ---- Storage (localStorage, a tableten marad) ----------------------------
function loadBookings() {
  try {
    const raw = JSON.parse(localStorage.getItem(KEY) || "[]");
    return Array.isArray(raw) ? raw.map(norm) : [];
  } catch (_) { return []; }
}
function saveBookings() {
  try {
    localStorage.setItem(KEY, JSON.stringify(bookings));
    return true;
  } catch (_) {
    flash("Nem sikerült menteni a tárhelyre. Készíts mentést fájlba!", true);
    return false;
  }
}

// ---- State --------------------------------------------------------------
let bookings = [];
let view = { y: now.getFullYear(), m: now.getMonth(), sel: null };
let editingId = null;

// ---- Rendering ----------------------------------------------------------
function renderToday() {
  document.getElementById("todayLabel").textContent = "Mai nap: " + todayStr;
  const g = document.getElementById("todayGrid");
  g.textContent = "";
  for (const u of UNITS) {
    const cur = bookings.find(b => usesUnit(b, u.id) && covers(b, todayStr));
    g.append(el("div", { className: "room" },
      el("div", { className: "n", textContent: u.short }),
      el("div", { className: "s" + (cur ? "" : " muted"), textContent: cur ? cur.name : "—" }),
      el("span", { className: "badge " + (cur ? "busy" : "free"), textContent: cur ? "Foglalt" : "Szabad" })
    ));
  }
}

function renderCal() {
  const { y, m } = view;
  document.getElementById("mlabel").textContent = `${y}. ${MONTHS[m]}`;
  const days = new Date(y, m + 1, 0).getDate();
  const monthRange = { checkin: iso(new Date(y, m, 1)), checkout: iso(new Date(y, m + 1, 1)) };

  const t = document.getElementById("cal");
  t.textContent = "";
  const headRow = el("tr", {}, el("th", { className: "ulabel", textContent: "Egység" }));
  for (let d = 1; d <= days; d++) {
    const dt = new Date(y, m, d);
    headRow.append(el("th", {
      className: "dh" + (iso(dt) === todayStr ? " tod" : ""),
      textContent: String(d),
      title: ["V","H","K","Sze","Cs","P","Szo"][dt.getDay()]
    }));
  }
  const tbody = el("tbody", {});
  for (const u of UNITS) {
    const tr = el("tr", {}, el("th", { className: "ulabel", textContent: u.short }));
    for (let d = 1; d <= days; d++) {
      const dt = new Date(y, m, d);
      const ds = iso(dt);
      const b = bookings.find(x => usesUnit(x, u.id) && covers(x, ds));
      const td = el("td", { className: ds === todayStr ? "tod" : "" });
      if (b) {
        td.style.background = colorOf(b);
        td.className = "hit";
        td.title = b.name;
        td.onclick = () => { view.sel = b.id; renderDetail(); };
      } else if (dt.getDay() === 0 || dt.getDay() === 6) {
        td.className = "wk";
      }
      tr.append(td);
    }
    tbody.append(tr);
  }
  t.append(el("thead", {}, headRow), tbody);

  const lg = document.getElementById("legend");
  lg.textContent = "";
  bookings
    .filter(b => overlap(b, monthRange))
    .sort((a, b) => a.checkin.localeCompare(b.checkin))
    .forEach(b => lg.append(el("button", {
      className: "chip",
      style: `background:${colorOf(b)}`,
      textContent: `${b.name} · ${b.checkin.slice(8)}–${b.checkout.slice(8)}. · ${b.units.map(x => UNIT[x.unit]?.short).join(" + ")}`,
      onclick: () => { view.sel = b.id; renderDetail(); }
    })));
  if (!lg.childNodes.length) lg.append(el("div", { className: "muted", textContent: "Ebben a hónapban nincs foglalás." }));
}

// Kétlépcsős törlés: az első koppintás megerősítést kér (a böngésző confirm() ablakát nem használjuk)
function actionButtons(b) {
  const edit = el("button", { className: "ghost", textContent: "Szerkesztés" });
  edit.onclick = () => startEdit(b);
  const del = el("button", { className: "ghost", textContent: "Törlés" });
  let armed = false, timer = null;
  del.onclick = () => {
    if (!armed) {
      armed = true;
      del.textContent = "Biztosan törlöd?";
      del.classList.add("danger");
      timer = setTimeout(() => { armed = false; del.textContent = "Törlés"; del.classList.remove("danger"); }, 4000);
      return;
    }
    clearTimeout(timer);
    removeBooking(b);
  };
  return el("div", { className: "actions" }, edit, del);
}

function renderDetail() {
  const box = document.getElementById("detail");
  box.textContent = "";
  const b = bookings.find(x => x.id === view.sel);
  if (!b) { box.style.display = "none"; return; }
  box.style.display = "block";
  const unitsTxt = b.units.map(u => UNIT[u.unit]?.short + (u.extra ? ` (+${u.extra} pótágy)` : "")).join(", ");
  box.append(
    el("div", { className: "name", textContent: b.name }),
    el("div", { className: "muted", textContent: "📞 " + b.phone }),
    el("div", { className: "muted", textContent: `${b.checkin} → ${b.checkout} (${nightsOf(b)} éj)` }),
    el("div", { className: "muted", textContent: `${unitsTxt} · összesen ${b.persons} fő${b.joined ? " · összenyitva" : ""}` }),
    b.notes ? el("div", { className: "muted", textContent: b.notes }) : null,
    actionButtons(b)
  );
}

function renderList() {
  const list = document.getElementById("list");
  list.textContent = "";
  const upcoming = bookings
    .filter(b => b.checkout >= todayStr)
    .sort((a, b) => a.checkin.localeCompare(b.checkin));
  if (!upcoming.length) { list.append(el("div", { className: "muted", textContent: "Nincs aktuális vagy jövőbeli foglalás." })); return; }
  for (const b of upcoming) {
    list.append(el("div", { className: "booking" + (b.id === editingId ? " editing" : "") },
      el("div", {},
        el("div", { className: "name", textContent: b.name + " · " + b.persons + " fő" }),
        el("div", { className: "muted", textContent: "📞 " + b.phone }),
        el("div", { className: "muted", textContent: `${b.checkin} → ${b.checkout} (${nightsOf(b)} éj)` }),
        el("div", { className: "muted", textContent: b.units.map(u => UNIT[u.unit]?.short + (u.extra ? ` +${u.extra} pótágy` : "")).join(", ") + (b.joined ? " · összenyitva" : "") }),
        b.notes ? el("div", { className: "muted", textContent: b.notes }) : null
      ),
      actionButtons(b)
    ));
  }
}

function renderAll() { renderToday(); renderCal(); renderDetail(); renderList(); }

function flash(text, isErr) {
  const f = document.getElementById("flash");
  f.textContent = text;
  f.className = "msg" + (isErr ? " err" : "");
  if (!isErr) setTimeout(() => { if (f.textContent === text) f.textContent = ""; }, 3000);
}

// ---- Booking form -------------------------------------------------------
const form = document.getElementById("f");
const unitsBox = document.getElementById("units");
const joinWrap = document.getElementById("joinWrap");
const joinedBox = document.getElementById("joined");
const saveBtn = document.getElementById("saveBtn");
const cancelBtn = document.getElementById("cancelBtn");
const rows = [];

for (const u of UNITS) {
  const cb = el("input", { type: "checkbox" });
  const sel = el("select", { disabled: true });
  for (let e = 0; e <= u.maxExtra; e++)
    sel.append(el("option", { value: e, textContent: e === 0 ? "nincs extra ágy" : `+${e} ${u.extraLabel}` }));
  cb.onchange = () => { sel.disabled = !cb.checked; updateSummary(); };
  sel.onchange = updateSummary;
  rows.push({ u, cb, sel });
  unitsBox.append(el("div", { className: "urow" },
    el("label", { className: "uchk" }, cb, el("span", { textContent: u.long })),
    sel));
}

function picked() {
  return rows.filter(r => r.cb.checked).map(r => ({ unit: r.u.id, extra: Number(r.sel.value) }));
}

function updateSummary() {
  const p = picked();
  document.getElementById("sum").textContent = p.length
    ? `Kiválasztva: ${p.length} egység · összesen ${personsOf(p)} fő`
    : "Válassz legalább egy egységet.";
  const bothApt = p.some(x => x.unit === "A1") && p.some(x => x.unit === "A2");
  joinWrap.style.display = bothApt ? "flex" : "none";
  if (!bothApt) joinedBox.checked = false;
}

function setMsg(text, isErr) {
  const m = document.getElementById("msg");
  m.textContent = text;
  m.className = "msg" + (isErr ? " err" : "");
}

function findConflict(nb) {
  for (const u of nb.units) {
    const c = bookings.find(b => b.id !== nb.id && usesUnit(b, u.unit) && overlap(b, nb));
    if (c) return { unit: u.unit, booking: c };
  }
  return null;
}

function resetForm() {
  form.reset();
  rows.forEach(r => { r.cb.checked = false; r.sel.disabled = true; r.sel.value = "0"; });
  joinedBox.checked = false;
  updateSummary();
}

function startEdit(b) {
  editingId = b.id;
  view.sel = b.id;
  form.elements.name.value = b.name;
  form.elements.phone.value = b.phone;
  form.elements.checkin.value = b.checkin;
  form.elements.checkout.value = b.checkout;
  form.elements.notes.value = b.notes || "";
  rows.forEach(r => {
    const u = b.units.find(x => x.unit === r.u.id);
    r.cb.checked = !!u;
    r.sel.disabled = !u;
    r.sel.value = String(u ? (u.extra || 0) : 0);
  });
  updateSummary();
  joinedBox.checked = !!b.joined && joinWrap.style.display !== "none";
  document.getElementById("formTitle").textContent = "Foglalás szerkesztése";
  saveBtn.textContent = "Módosítások mentése";
  cancelBtn.style.display = "inline-block";
  setMsg("");
  renderList();
  renderDetail();
  document.getElementById("formCard").scrollIntoView({ behavior: "smooth", block: "start" });
}

function cancelEdit() {
  editingId = null;
  document.getElementById("formTitle").textContent = "Új foglalás";
  saveBtn.textContent = "Mentés";
  cancelBtn.style.display = "none";
  resetForm();
  setMsg("");
  renderList();
}

cancelBtn.onclick = cancelEdit;

form.addEventListener("submit", e => {
  e.preventDefault();
  const fd = new FormData(form);
  const name = fd.get("name").trim();
  const phone = fd.get("phone").trim();
  const checkin = fd.get("checkin");
  const checkout = fd.get("checkout");
  const units = picked();

  if (!units.length) return setMsg("Válassz legalább egy egységet.", true);
  if (!checkin || !checkout || checkout <= checkin) return setMsg("A távozás dátumának az érkezés után kell lennie.", true);

  const original = editingId ? bookings.find(b => b.id === editingId) : null;
  const joined = joinWrap.style.display !== "none" && joinedBox.checked;
  const id = editingId || newId();
  const data = {
    id, name, phone, checkin, checkout, units, joined,
    notes: (fd.get("notes") || "").trim(),
    created: original ? original.created : Date.now()
  };

  const conflict = findConflict(data);
  if (conflict) {
    return setMsg(`${UNIT[conflict.unit].short} már foglalt: ${conflict.booking.name} (${conflict.booking.checkin} → ${conflict.booking.checkout}).`, true);
  }

  const saved = norm(data);
  const previous = bookings;
  bookings = editingId
    ? bookings.map(b => b.id === editingId ? saved : b)
    : [...bookings, saved];

  if (!saveBookings()) { bookings = previous; return; }

  const wasEditing = !!editingId;
  view.y = Number(checkin.slice(0, 4));
  view.m = Number(checkin.slice(5, 7)) - 1;
  cancelEditState();
  resetForm();
  renderAll();
  flash(wasEditing ? "Módosítások mentve ✓" : "Foglalás mentve ✓");
});

function cancelEditState() {
  editingId = null;
  document.getElementById("formTitle").textContent = "Új foglalás";
  saveBtn.textContent = "Mentés";
  cancelBtn.style.display = "none";
}

// ---- Törlés -------------------------------------------------------------
function removeBooking(b) {
  const previous = bookings;
  bookings = bookings.filter(x => x.id !== b.id);
  if (!saveBookings()) { bookings = previous; renderAll(); return; }
  if (view.sel === b.id) view.sel = null;
  if (editingId === b.id) cancelEdit();
  renderAll();
  flash("Foglalás törölve.");
}

// ---- Mentés fájlba / visszaállítás --------------------------------------
document.getElementById("exportBtn").onclick = () => {
  const payload = { app: "vendeghaz", version: 1, exported: new Date().toISOString(), bookings };
  const blob = new Blob([JSON.stringify(payload, null, 2)], { type: "application/json" });
  const url = URL.createObjectURL(blob);
  const a = el("a", { href: url, download: `vendeghaz-mentes-${todayStr}.json` });
  document.body.append(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
  flash("Mentési fájl letöltve.");
};

document.getElementById("importBtn").onclick = () => document.getElementById("importFile").click();

document.getElementById("importFile").onchange = async e => {
  const file = e.target.files[0];
  e.target.value = "";
  if (!file) return;
  try {
    const data = JSON.parse(await file.text());
    const incoming = Array.isArray(data.bookings) ? data.bookings : null;
    if (!incoming) throw new Error("hibás fájl");
    // Összefésülés: csak az eddig nem létező foglalásokat adjuk hozzá, meglévőt nem írunk felül
    const existing = new Set(bookings.map(b => b.id));
    const added = incoming.filter(b => b.id && !existing.has(b.id)).map(norm);
    bookings = [...bookings, ...added];
    saveBookings();
    renderAll();
    flash(`Visszaállítva: ${added.length} új foglalás.`);
  } catch (_) {
    flash("A fájl nem olvasható vagy nem mentési fájl.", true);
  }
};

// ---- Hónap léptetés -----------------------------------------------------
document.getElementById("prev").onclick = () => { const d = new Date(view.y, view.m - 1, 1); view.y = d.getFullYear(); view.m = d.getMonth(); renderCal(); };
document.getElementById("next").onclick = () => { const d = new Date(view.y, view.m + 1, 1); view.y = d.getFullYear(); view.m = d.getMonth(); renderCal(); };

// ---- Offline támogatás --------------------------------------------------
if ("serviceWorker" in navigator) {
  window.addEventListener("load", () => navigator.serviceWorker.register("sw.js").catch(() => {}));
}

// ---- Indulás ------------------------------------------------------------
bookings = loadBookings();
renderAll();
</script>
</body>
</html>
