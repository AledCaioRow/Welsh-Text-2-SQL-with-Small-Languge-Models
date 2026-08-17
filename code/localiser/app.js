/* Welsh localiser — see brief/BRIEF.md. No suggestions, no apply-to-all, no colour.
   The only output is EXPORT. localStorage is a crash net, not the deliverable. */
"use strict";

const app = document.getElementById("app");

/* ---------------- state ---------------- */
const S = {
  db: null, pkg: null, manifest: null,
  tab: "database", curTable: null,
  edits: { q: {}, s: {}, c: {} },      // overrides: q[i], s[i], c["t␟rid␟col"]
  ticks: {}, inputs: {}, applied: {},  // per word, keyed by occKey
  keep: {},
  adhoc: {},                            // word -> occurrence list, built on first click
  checked: {},                          // lowercased word -> display form, marked reviewed
  checkedRows: {},                      // "q:i" / "s:i" / "r:table␟rid" -> true (row reviewed)
  highlights: [],                       // marker-pen: {tab, table, i, rid, col, side, s, e, txt}
  schemaEdits: {},                      // "t␟col" or "t␟" -> {before, after}
  renameLog: [],                        // [{from, to}] — links between old and new words
  colW: {},                             // column widths from drag-resize (session only)
  word: null,
  dirty: false,
  find: { text: "", only: false, hits: [], cur: -1 },
  fromOcc: null,                        // occKey highlighted after a jump
};
let qIndex = new Map();                 // i -> question object
let rowIndex = {};                      // table -> { colIdx: {col:n}, ridIdx: Map }
let leftSet = new Set();                // unresolved work words (display forms)
let layerIndex = new Map();             // lowercased token -> Set of layers it lives in
let panelMsg = "";                      // one-shot message shown in the panel card
let editorOpen = false;

const CK = (t, rid, col) => t + "␟" + rid + "␟" + col;
const occKey = o =>
  o.layer === "question" ? "q:" + o.id :
  o.layer === "sql"      ? "s:" + o.id :
  o.layer === "cell"     ? "c:" + o.table + "|" + o.column + "|" + o.rowids.join(",") :
                           "k:" + o.table + "|" + (o.column || "");

/* ---------------- text helpers ---------------- */
const esc = s => String(s).replace(/[&<>"']/g, c =>
  ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const escRe = s => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
/* words with an underscore are full identifiers — underscore then counts as a word
   character, so `stamp_dyddiad` matches whole and `stamp` alone does not match it */
const wordRe = w => w.includes("_")
  ? new RegExp("(?<![\\p{L}\\p{N}_])" + escRe(w) + "(?![\\p{L}\\p{N}_])", "giu")
  : new RegExp("(?<![\\p{L}\\p{N}])" + escRe(w) + "(?![\\p{L}\\p{N}])", "giu");

const idRe = name =>
  new RegExp("(?<![\\p{L}\\p{N}_])" + escRe(name) + "(?![\\p{L}\\p{N}_])", "giu");

function qText(i)  { return S.edits.q[i] !== undefined ? S.edits.q[i] : qIndex.get(i).cy; }
function sText(i)  { return S.edits.s[i] !== undefined ? S.edits.s[i] : qIndex.get(i).sql; }
function dispCol(t, c)  { const e = S.schemaEdits[t + "␟" + c]; return e ? e.after : c; }
function dispTable(t)   { const e = S.schemaEdits[t + "␟"]; return e ? e.after : t; }
function cellOrig(t, rid, col) {
  const r = S.pkg.rows[t], x = rowIndex[t];
  return r.data[x.ridIdx.get(rid)][x.colIdx[col]];
}
function cellVal(t, rid, col) {
  const k = CK(t, rid, col);
  return S.edits.c[k] !== undefined ? S.edits.c[k] : cellOrig(t, rid, col);
}

function presentInCy(w) {
  const re = wordRe(w);
  const has = s => typeof s === "string" && (re.lastIndex = 0, re.test(s));
  for (const q of S.pkg.questions) if (has(qText(q.i)) || has(sText(q.i))) return true;
  for (const [t, info] of Object.entries(S.pkg.tables)) {
    if (has(dispTable(t))) return true;
    for (const c of info.cols) if (has(dispCol(t, c))) return true;
  }
  for (const [t, r] of Object.entries(S.pkg.rows)) {
    const cols = r.cols.slice(1);
    for (const row of r.data) {
      const rid = row[0];
      for (const c of cols) if (has(cellVal(t, rid, c))) return true;
    }
  }
  return false;
}
function computeLeft() {
  leftSet = new Set();
  for (const wk of S.pkg.work) if (!S.keep[wk.w] && presentInCy(wk.w)) leftSet.add(wk.w);
}
function editCount() {
  let n = 0;
  for (const i of Object.keys(S.edits.q)) if (S.edits.q[i] !== qIndex.get(+i).cy) n++;
  for (const i of Object.keys(S.edits.s)) if (S.edits.s[i] !== qIndex.get(+i).sql) n++;
  for (const k of Object.keys(S.edits.c)) {
    const [t, rid, col] = k.split("␟");
    if (S.edits.c[k] !== cellOrig(t, +rid, col)) n++;
  }
  return n;
}

/* underline + invert rendering.
   black dotted = work list · grey dotted = lives in 2+ layers · grey wash = checked. */
const TOK_RE = /[\p{L}\p{N}]+/gu;
const COMPOUND_RE = /[\p{L}\p{N}]+(?:_[\p{L}\p{N}]+)+/gu;
let compoundIndex = new Map();          // lowercased part -> Set of full identifiers
function buildMarkRe() { /* kept for call-site compatibility; marking is per-token now */ }
function buildLayerIndex() {
  layerIndex = new Map();
  compoundIndex = new Map();
  const feed = (s, layer) => {
    if (typeof s !== "string") return;
    TOK_RE.lastIndex = 0;
    let m;
    while ((m = TOK_RE.exec(s)) !== null) {
      const w = m[0];
      if (w.length < 2 || /^\d+$/.test(w)) continue;
      const low = w.toLowerCase();
      let set = layerIndex.get(low);
      if (!set) layerIndex.set(low, set = new Set());
      set.add(layer);
    }
    COMPOUND_RE.lastIndex = 0;
    while ((m = COMPOUND_RE.exec(s)) !== null) {
      for (const part of m[0].split("_")) {
        if (part.length < 2 || /^\d+$/.test(part)) continue;
        const low = part.toLowerCase();
        let set = compoundIndex.get(low);
        if (!set) compoundIndex.set(low, set = new Set());
        set.add(m[0]);
      }
    }
  };
  for (const q of S.pkg.questions) {
    feed(q.en, "question"); feed(q.cy, "question");
    feed(q.sql_en, "sql"); feed(q.sql, "sql");
  }
  for (const r of Object.values(S.pkg.rows))
    for (const rows of [r.data, r.en_data])
      for (const row of rows)
        for (let i = 1; i < row.length; i++) feed(row[i], "cell");
  for (const [t, info] of Object.entries(S.pkg.tables)) {
    feed(t, "schema"); feed(info.en_name, "schema");
    for (const c of info.cols) feed(c, "schema");
    for (const c of info.en_cols) feed(c, "schema");
  }
}
const SQL_KW = new Set(("select from where join on as group by order having limit and or not " +
  "in like distinct count sum avg max min intersect union except desc asc between exists " +
  "null is inner outer left right t1 t2 t3 t4 t5").split(" "));
function markText(text, opts) {
  if (text === null) return '<span class="null">null</span>';
  if (typeof text === "number") return '<span class="num">' + text + "</span>";
  if (text === "") return '<span class="empty">&quot;&quot;</span>';
  text = String(text);
  const sel = S.word ? S.word.toLowerCase() : null;
  const sqlGrey = opts && opts.sql;
  /* a selected full identifier (contains _) inverts as a whole, before tokenising */
  if (sel && sel.includes("_")) {
    const re = wordRe(S.word); re.lastIndex = 0;
    let out = "", last = 0, m;
    while ((m = re.exec(text)) !== null) {
      out += markTokens(text.slice(last, m.index), null, sqlGrey) +
        `<span class="inv" data-w="${esc(S.word)}">${esc(m[0])}</span>`;
      last = m.index + m[0].length;
    }
    return out + markTokens(text.slice(last), null, sqlGrey);
  }
  return markTokens(text, sel, sqlGrey);
}
function markTokens(text, sel, sqlGrey) {
  TOK_RE.lastIndex = 0;
  let out = "", last = 0, m;
  while ((m = TOK_RE.exec(text)) !== null) {
    const w = m[0], low = w.toLowerCase();
    if (w.length < 2 || /^\d+$/.test(w)) continue;
    const canon = canonWord(w);
    const isSel = sel && low === sel;
    const cls =
      (canon && leftSet.has(canon) ? "ww " : layerIndex.get(low)?.size >= 2 ? "lx " : "") +
      (S.checked[low] ? "chk " : "") +
      (sqlGrey && SQL_KW.has(low) && !isSel ? "kw " : "") +
      (isSel ? "inv" : "");
    if (!cls.trim()) continue;
    out += esc(text.slice(last, m.index)) +
      `<span class="${cls.trim()}" data-w="${esc(canon || w)}">${esc(w)}</span>`;
    last = m.index + w.length;
  }
  return out + esc(text.slice(last));
}
let canonMap = null;
function canonWord(surface) {
  if (!canonMap) {
    canonMap = new Map();
    for (const wk of S.pkg.work) canonMap.set(wk.w.toLowerCase(), wk.w);
  }
  return canonMap.get(surface.toLowerCase()) || null;
}

/* Any word can be looked up, not only the work list. Ad-hoc occurrence lists are
   built once (against original AND current text, so renamed-in words are found)
   and then kept stable — an edit does not make its links disappear. */
function getWorkEntry(w) {
  const wk = S.pkg.work.find(x => x.w === w);
  if (wk) return { ...wk, adhoc: false };
  const lower = w.toLowerCase();
  const key = Object.keys(S.adhoc).find(k => k.toLowerCase() === lower);
  if (key) return { w: key, occurrences: S.adhoc[key], adhoc: true };
  const occ = buildAdhocOccurrences(w);
  if (!occ.length) return null;
  S.adhoc[w] = occ; save();
  return { w, occurrences: occ, adhoc: true };
}
function buildAdhocOccurrences(w) {
  const re = wordRe(w);
  const has = s => typeof s === "string" && (re.lastIndex = 0, re.test(s));
  const occ = [];
  for (const q of S.pkg.questions)
    if (has(q.en) || has(q.cy) || has(qText(q.i))) occ.push({ layer: "question", id: q.i });
  for (const q of S.pkg.questions)
    if (has(q.sql_en) || has(q.sql) || has(sText(q.i))) occ.push({ layer: "sql", id: q.i });
  for (const [t, r] of Object.entries(S.pkg.rows)) {
    const cols = r.cols.slice(1);
    const groups = new Map();                    // col ␟ cyValue -> rowids
    for (let n = 0; n < r.data.length; n++) {
      const rid = r.data[n][0], enRow = r.en_data[n];
      for (let ci = 0; ci < cols.length; ci++) {
        const c = cols[ci], cyv = r.data[n][1 + ci], env = enRow[1 + ci];
        if (has(cyv) || has(env) || has(cellVal(t, rid, c))) {
          const gk = c + "␟" + (typeof cyv === "string" ? cyv : "");
          if (!groups.has(gk)) groups.set(gk, []);
          groups.get(gk).push(rid);
        }
      }
    }
    for (const [gk, rids] of groups) {
      const [c, v] = gk.split("␟");
      occ.push({ layer: "cell", table: t, column: c, rowids: rids, value: v });
    }
  }
  for (const [t, info] of Object.entries(S.pkg.tables)) {
    if (has(t) || has(dispTable(t))) occ.push({ layer: "schema", table: t, column: null });
    for (const c of info.cols)
      if (has(c) || has(dispCol(t, c))) occ.push({ layer: "schema", table: t, column: c });
  }
  return occ;
}
function renameLinks(w) {
  const out = new Set();
  for (const r of S.renameLog) {
    if (r.from.toLowerCase() === w.toLowerCase()) out.add(r.to);
    if (r.to.toLowerCase() === w.toLowerCase()) out.add(r.from);
  }
  out.delete(w);
  return [...out];
}
function logRename(from, to) {
  if (!from || !to || from === to) return;
  if (!S.renameLog.some(r => r.from === from && r.to === to))
    S.renameLog.push({ from, to });
}

function snippet(text, w, width = 46) {
  const re = wordRe(w); re.lastIndex = 0;
  const m = re.exec(text);
  if (!m) return text.length > width ? text.slice(0, width - 1) + "…" : text;
  const s = Math.max(0, m.index - 18), e = Math.min(text.length, m.index + m[0].length + 24);
  return (s > 0 ? "…" : "") + text.slice(s, e) + (e < text.length ? "…" : "");
}
function quoteContext(text, w) {
  const re = wordRe(w); re.lastIndex = 0;
  const m = re.exec(text);
  if (!m) return null;
  let q = null, start = -1;
  for (let i = 0; i < m.index; i++) {
    const ch = text[i];
    if (q) { if (ch === q) { q = null; start = -1; } }
    else if (ch === "'" || ch === '"') { q = ch; start = i; }
  }
  if (!q) return null;
  const end = text.indexOf(q, m.index);
  return text.slice(start + 1, end === -1 ? undefined : end);
}

/* ---------------- persistence ---------------- */
function save() {
  if (!S.db) return;
  localStorage.setItem("wl:" + S.db, JSON.stringify({
    edits: S.edits, ticks: S.ticks, inputs: S.inputs,
    applied: S.applied, keep: S.keep, adhoc: S.adhoc, checked: S.checked,
    checkedRows: S.checkedRows, highlights: S.highlights, schemaEdits: S.schemaEdits,
    renameLog: S.renameLog, dirty: S.dirty, savedAt: new Date().toISOString(),
  }));
}
function restore() {
  try {
    const raw = localStorage.getItem("wl:" + S.db);
    if (!raw) return;
    const d = JSON.parse(raw);
    S.edits = d.edits || { q: {}, s: {}, c: {} };
    S.ticks = d.ticks || {}; S.inputs = d.inputs || {};
    S.applied = d.applied || {}; S.keep = d.keep || {};
    S.adhoc = d.adhoc || {}; S.checked = d.checked || {};
    S.checkedRows = d.checkedRows || {};
    S.highlights = d.highlights || [];
    S.schemaEdits = d.schemaEdits || {};
    S.renameLog = d.renameLog || [];
    S.dirty = !!d.dirty;
  } catch (e) { console.error("localStorage restore failed", e); }
}
window.addEventListener("beforeunload", e => {
  if (S.dirty) { e.preventDefault(); e.returnValue = ""; }
});

/* ---------------- boot / opening screen ---------------- */
async function boot() {
  try {
    const r = await fetch("packages/manifest.json?v=" + Date.now());
    if (!r.ok) throw new Error(r.status + " " + r.statusText);
    S.manifest = await r.json();
  } catch (e) {
    app.innerHTML = `<div class="err"><b>Could not load packages/manifest.json</b> (${esc(e.message)}).<br><br>
      Serve this folder over http — e.g. <span class="mono">python -m http.server 8123</span> in
      <span class="mono">welsh localiser/</span>, then open <span class="mono">http://localhost:8123/</span>.<br>
      If the manifest is missing, run <span class="mono">python wl_extract.py</span> first.</div>`;
    return;
  }
  renderOpen();
}

function renderOpen() {
  document.title = "Welsh localiser";
  const dbs = S.manifest.databases, off = S.manifest.not_built || {};
  const boxes = [];
  for (const [db, m] of Object.entries(dbs).sort()) {
    const saved = localStorage.getItem("wl:" + db);
    let savedNote = "";
    if (saved) { try { savedNote = JSON.parse(saved).dirty ? " · unexported edits" : ""; } catch (e) {} }
    boxes.push(`<div class="db-box" data-db="${esc(db)}">
      <div class="db-cy">${esc(db)}</div><div class="db-en">${esc(m.db_en)}</div>
      <div class="db-stats">${m.tables} tables · ${m.questions} questions · ${m.words} words${esc(savedNote)}</div></div>`);
  }
  for (const [db, m] of Object.entries(off).sort()) {
    boxes.push(`<div class="db-box off"><div class="db-cy">${esc(db)}</div>
      <div class="db-en">${esc(m.db_en)}</div><div class="db-stats">package not built</div></div>`);
  }
  app.innerHTML = `
    <div class="open-head"><b>WELSH LOCALISER</b>
      <span class="right"><button class="black" id="exportall">EXPORT ALL</button></span></div>
    <div class="db-grid" style="margin-top:12px">${boxes.join("")}</div>`;
  app.querySelectorAll(".db-box[data-db]").forEach(b =>
    b.addEventListener("click", () => loadDb(b.dataset.db)));
  document.getElementById("exportall").onclick = exportAll;
}

/* every database with unexported work, one combined file */
async function exportAll() {
  const outs = [], cleared = [];
  for (const db of Object.keys(S.manifest.databases)) {
    const raw = localStorage.getItem("wl:" + db);
    if (!raw) continue;
    let st;
    try { st = JSON.parse(raw); } catch (e) { continue; }
    const e = st.edits || {};
    const meaningful =
      Object.keys(e.q || {}).length || Object.keys(e.s || {}).length ||
      Object.keys(e.c || {}).length || Object.keys(st.applied || {}).length ||
      Object.keys(st.keep || {}).length || Object.keys(st.schemaEdits || {}).length;
    if (!meaningful) continue;
    const pkg = await (await fetch("packages/" + db + ".json?v=" + Date.now())).json();
    outs.push(buildExportData(pkg, st));
    cleared.push(db);
  }
  if (!outs.length) { flashStatus("no unexported work in any database"); return; }
  const blob = new Blob([JSON.stringify({
    exported_at: new Date().toISOString().replace(/\.\d{3}Z$/, "Z"),
    exports: outs,
  }, null, 1)], { type: "application/json" });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = "all.exports.json";
  a.click();
  URL.revokeObjectURL(a.href);
  for (const db of cleared) {
    try {
      const st = JSON.parse(localStorage.getItem("wl:" + db));
      st.dirty = false;
      localStorage.setItem("wl:" + db, JSON.stringify(st));
    } catch (e) {}
  }
  flashStatus(cleared.length + " database" + (cleared.length > 1 ? "s" : "") + " exported: " + cleared.join(", "));
  renderOpen();
}

async function loadDb(db) {
  app.innerHTML = '<div class="boot">loading ' + esc(db) + "…</div>";
  const r = await fetch("packages/" + db + ".json?v=" + Date.now());
  S.pkg = await r.json();
  S.db = db;
  document.title = db + " — Welsh localiser";
  qIndex = new Map(S.pkg.questions.map(q => [q.i, q]));
  rowIndex = {};
  for (const [t, rws] of Object.entries(S.pkg.rows)) {
    const colIdx = {}; rws.cols.forEach((c, n) => colIdx[c] = n);
    rowIndex[t] = { colIdx, ridIdx: new Map(rws.data.map((row, n) => [row[0], n])) };
  }
  canonMap = null;
  S.edits = { q: {}, s: {}, c: {} }; S.ticks = {}; S.inputs = {}; S.applied = {};
  S.keep = {}; S.adhoc = {}; S.checked = {}; S.checkedRows = {}; S.highlights = [];
  S.schemaEdits = {}; S.renameLog = []; S.colW = {};
  S.word = null; S.dirty = false; S.fromOcc = null;
  S.find = { text: "", only: false, hits: [], cur: -1 };
  S.tab = "database";
  S.curTable = Object.keys(S.pkg.rows)[0] || null;
  buildLayerIndex();
  restore();
  render();
}

function backToOpen() {
  /* no confirm() dialog — some embedded browsers silently refuse them.
     first click arms the button, second click within 4s actually leaves. */
  const b = document.getElementById("back");
  if (S.dirty && b && !b.dataset.armed) {
    b.dataset.armed = "1";
    b.textContent = "unexported edits — click again to leave";
    b.style.fontWeight = "700";
    flashStatus("Edits stay in this browser's localStorage, but EXPORT is the only way work leaves the tool.");
    setTimeout(() => { if (b.isConnected) { delete b.dataset.armed; b.textContent = "◂ databases"; b.style.fontWeight = ""; } }, 4000);
    return;
  }
  S.db = null; S.pkg = null; S.word = null;
  renderOpen();
}

/* ---------------- occurrence status ---------------- */
function occStatus(w, o) {
  if (o.layer === "schema") {
    const name = o.column ? dispCol(o.table, o.column) : dispTable(o.table);
    return { ref: o.table + (o.column ? "." + o.column : ""), cur: name, present: false,
             kind: o.column ? "column name" : "table name", where: "SCHEMA", schema: true };
  }
  const re = wordRe(w);
  const has = s => (re.lastIndex = 0, typeof s === "string" && re.test(s));
  if (o.layer === "question") {
    const cur = qText(o.id), present = has(cur);
    let kind = "already Welsh";
    if (present) {
      const qc = quoteContext(cur, w);
      kind = qc !== null ? "quoted literal" : "bare word, unquoted";
    }
    return { ref: "#" + o.id, cur, present, kind, where: "QUESTION" };
  }
  if (o.layer === "sql") {
    const cur = sText(o.id), present = has(cur);
    let kind = "already Welsh";
    if (present) {
      const qc = quoteContext(cur, w);
      if (qc !== null) kind = qc.includes("%") ? "LIKE pattern" : "quoted literal";
      else {
        re.lastIndex = 0; const m = re.exec(cur);
        const before = cur[m.index - 1], after = cur[m.index + m[0].length];
        kind = (before === "_" || after === "_") ? "identifier" : "bare keyword";
      }
    }
    return { ref: "#" + o.id, cur, present, kind, where: "GOLD SQL" };
  }
  const cur = cellVal(o.table, o.rowids[0], o.column);
  return { ref: o.table + "." + o.column, cur, present: has(cur),
           kind: o.rowids.length + " row" + (o.rowids.length > 1 ? "s" : ""), where: "DATABASE" };
}

/* ---------------- render ---------------- */
function render() {
  if (!S.pkg) { renderOpen(); return; }
  editorOpen = false;
  computeLeft(); buildMarkRe();
  const wk = S.word ? getWorkEntry(S.word) : null;
  app.innerHTML =
    stripHTML() + panelHTML(wk) + findHTML() +
    (S.tab === "database" ? dbTabHTML() : S.tab === "questions" ? qsTabHTML("q") : qsTabHTML("s"));
  wire();
  updateFind();
  applyHighlights();
}

function stripHTML() {
  const t = (id, label) =>
    `<button class="tab${S.tab === id ? " on" : ""}" data-tab="${id}">${label}</button>`;
  const sub = S.tab === "questions" ? " · " + S.pkg.questions.length + " questions" :
              S.tab === "sql" ? " · " + S.pkg.questions.length + " gold queries" :
              " ⟷ " + S.pkg.db_en;
  return `<div class="strip">${t("database", "DATABASE")}${t("questions", "QUESTIONS")}${t("sql", "GOLD SQL")}
    <span class="dbname mono">${esc(S.pkg.db_cy)}${esc(sub)}</span><span class="spacer"></span>
    <span class="counts">${leftSet.size} words left · ${editCount()} edits</span>
    <button class="exp" id="savebtn">SAVE</button>
    <button class="exp black" id="export">EXPORT</button>
    <button class="back" id="back">◂ databases</button></div>`;
}

function panelHTML(wk) {
  const kept = Object.keys(S.keep).filter(w => S.keep[w]);
  if (!wk) {
    const keptLine = kept.length
      ? `<span class="kept-line">kept as English: ${kept.map(w =>
          `<span class="kw" data-w="${esc(w)}">${esc(w)}</span>`).join("")}</span>` : "";
    return `<div class="panel-label">SELECTED WORD<span class="hint">click any word below — dotted underline marks the work list</span></div>
      <div class="panel empty">no word selected — the panel lists every place a word lives, one row each. ${keptLine}</div>`;
  }
  const w = wk.w, ticks = S.ticks[w] || {}, inputs = S.inputs[w] || {}, applied = S.applied[w] || {};
  const rows = wk.occurrences.map(o => {
    const st = occStatus(w, o), k = occKey(o);
    const isApplied = !!applied[k];
    const tick = st.schema ? "" :
      `<input type="checkbox" data-k="${esc(k)}" ${ticks[k] ? "checked" : ""}>`;
    const nowOpts = st.where === "GOLD SQL" ? { sql: true } : null;
    const now = `<span>${o.layer === "cell" || st.schema
      ? markText(st.cur, nowOpts) : markText(snippet(st.cur, w), nowOpts)}</span>`;
    const rep = st.schema
      ? `<input type="text" class="colname" data-k="${esc(k)}" value="${esc(inputs[k] || st.cur)}" spellcheck="false">
         <button class="rn" data-k="${esc(k)}">RENAME…</button>`
      : st.present
        ? `<input type="text" data-k="${esc(k)}" value="${esc(inputs[k] || "")}" spellcheck="false">`
        : '<span class="off">— already correct</span>';
    return `<tr data-k="${esc(k)}" class="${S.fromOcc === k ? "from-here" : ""}">
      <td class="tick">${tick}</td><td class="where">${st.where}</td>
      <td><span class="ref mono" data-k="${esc(k)}">${esc(st.ref)}</span></td>
      <td class="now mono">${now}</td><td class="rep">${rep}</td>
      <td class="kind">${esc(st.kind)}${isApplied ? " · applied" : ""}</td></tr>`;
  }).join("");
  const nTick = Object.values(ticks).filter(Boolean).length;
  const nApplied = Object.keys(applied).length;
  const isKept = !!S.keep[w];
  const isChecked = !!S.checked[w.toLowerCase()];
  const nLive = wk.occurrences.filter(o => o.layer !== "schema" && occStatus(w, o).present).length;
  const buttons = isKept
    ? `<button id="undokeep">UNDO KEEP ENGLISH</button>`
    : `<button class="black" id="apply" ${nTick ? "" : "disabled"}>APPLY ${nTick} TICKED</button>
       <button id="keepall">KEEP ENGLISH · ALL ${wk.occurrences.length}</button>`;
  const checkBtn = `<button id="markchecked">${isChecked ? "UNCHECK ✓" : "MARK CHECKED ✓"}</button>`;
  const fillRow = (isKept || !nLive) ? "" :
    `<div class="fillrow">
       <input type="text" id="fillall" placeholder="same Welsh for every place" spellcheck="false">
       <button id="fillboxes">FILL ALL ${nLive} BOXES</button>
       <button class="black" id="changeall">CHANGE ALL ${nLive} NOW</button>
     </div>`;
  const msg = panelMsg ? `<div class="pmsg">${esc(panelMsg)}</div>` : "";
  const links = renameLinks(w);
  const linksLine = links.length
    ? `<div class="links">linked by rename: ${links.map(x =>
        `<span class="lk" data-w="${esc(x)}">${esc(x)}</span>`).join("")}</div>` : "";
  const compRel = w.includes("_")
    ? { label: "identifier parts", words: [...new Set(w.split("_"))].filter(p => p.length >= 2 && !/^\d+$/.test(p)) }
    : { label: "in identifiers", words: [...(compoundIndex.get(w.toLowerCase()) || [])].slice(0, 6) };
  const compLine = compRel.words.length
    ? `<div class="links">${compRel.label}: ${compRel.words.map(x =>
        `<span class="lk" data-w="${esc(x)}">${esc(x)}</span>`).join("")}</div>` : "";
  const adhocNote = wk.adhoc
    ? '<div class="adhoc">not on the work list — every place it lives, looked up on demand</div>' : "";
  return `<div class="panel-label">SELECTED WORD<span class="hint">esc to clear</span></div>
    <div class="panel">
      <div class="panel-card"><div class="word-big">${esc(w)}</div>
        <div class="st">${wk.occurrences.length} places · <span id="ntick">${nTick}</span> ticked · ${nApplied} applied${isKept ? " · KEPT" : ""}</div>
        ${adhocNote}${linksLine}${compLine}
        <div class="no-def">per-place boxes stay in charge.</div>
        <div class="why">tick and type each form — or fill every box at once below, then untick the ones that differ</div>
        ${buttons}${checkBtn}${fillRow}${msg}</div>
      <div class="occ-wrap"><table class="occ"><thead><tr>
        <th>✓</th><th>WHERE</th><th>REFERENCE — hover to see it, click to go and edit it</th>
        <th>WHAT IS THERE NOW</th><th>REPLACE THIS ONE WITH</th><th>WHAT KIND OF PLACE</th>
      </tr></thead><tbody>${rows}</tbody></table></div></div>`;
}

function findHTML() {
  return `<div class="findbar"><span class="lbl">FIND</span>
    <input type="text" id="find" value="${esc(S.find.text)}" spellcheck="false">
    <span class="hits" id="hits"></span>
    <button class="step" id="prev">‹</button><button class="step" id="next">›</button>
    <label><input type="checkbox" id="onlyhits" ${S.find.only ? "checked" : ""}> only rows with a hit</label></div>`;
}

/* ---------------- database tab ---------------- */
function dbTabHTML() {
  const tables = Object.keys(S.pkg.rows);
  if (!S.curTable || !S.pkg.rows[S.curTable]) S.curTable = tables[0];
  const strip = tables.map(t =>
    `<button data-t="${esc(t)}" class="${t === S.curTable ? "on" : ""}">
      <span class="mono">${markText(dispTable(t))}</span><span class="n">${S.pkg.rows[t].data.length}</span></button>`).join("");
  const r = S.pkg.rows[S.curTable], info = S.pkg.tables[S.curTable];
  const cols = r.cols.slice(1), enCols = r.en_cols.slice(1);
  const colTh = (side, name, shown) => {
    const wk = side + "␟" + name;
    const wpx = S.colW[wk] ? `style="min-width:${S.colW[wk]}px"` : "";
    return `<th class="mono" ${wpx}>${markText(shown)}<span class="rs" data-rk="${esc(wk)}"></span></th>`;
  };
  const head =
    `<tr><th class="side" colspan="${cols.length + 1}">ENGLISH <span class="mono">${esc(info.en_name)}</span><span class="ro">read only</span></th>
     <th class="gap"></th>
     <th class="side" colspan="${cols.length + 1}">WELSH <span class="mono">${markText(dispTable(S.curTable))}</span><span class="ro">editable — double-click, or click then edit</span></th></tr>
     <tr class="cols"><th>#</th>${enCols.map(c => colTh("en", c, c)).join("")}
     <th class="gap"></th><th>#</th>${cols.map(c => colTh("cy", c, dispCol(S.curTable, c))).join("")}</tr>`;
  const body = r.data.map((row, n) => {
    const rid = row[0], enRow = r.en_data[n];
    const en = enRow.slice(1).map((v, ci) =>
      `<td class="data en-side mono" data-side="en" data-rid="${rid}" data-col="${esc(cols[ci])}">${markText(v)}</td>`).join("");
    const cy = cols.map(c => {
      const v = cellVal(S.curTable, rid, c);
      const edited = S.edits.c[CK(S.curTable, rid, c)] !== undefined &&
                     S.edits.c[CK(S.curTable, rid, c)] !== cellOrig(S.curTable, rid, c);
      return `<td class="data mono cy${edited ? " edited" : ""}" data-side="cy" data-rid="${rid}" data-col="${esc(c)}">${markText(v)}</td>`;
    }).join("");
    const rk = "r:" + S.curTable + "␟" + rid;
    const rchk = S.checkedRows[rk];
    return `<tr data-rid="${rid}" class="${rchk ? "checkedrow" : ""}"><td class="rid">${rid}</td>${en}<td class="gap"></td>
      <td class="rid"><button class="rowchk${rchk ? " on" : ""}" data-rk="${esc(rk)}" title="mark this row checked">✓</button>${rid}</td>${cy}</tr>`;
  }).join("");
  return `<div class="tstrip">${strip}</div>
    <div class="grid-wrap"><table class="grid"><thead>${head}</thead><tbody>${body}</tbody></table></div>`;
}

/* ---------------- questions / sql tabs ---------------- */
function qsTabHTML(kind) {
  const isQ = kind === "q";
  const head = `<tr><th style="width:52px">ID</th>
    <th>ENGLISH${isQ ? "" : " GOLD"} <span class="ro">read only</span></th>
    <th>WELSH${isQ ? "" : " GOLD"} <span class="ro">editable — double-click, or press edit</span></th></tr>`;
  const opts = isQ ? null : { sql: true };
  const rows = S.pkg.questions.map(q => {
    const cur = isQ ? qText(q.i) : sText(q.i);
    const orig = isQ ? q.cy : q.sql;
    const en = isQ ? q.en : q.sql_en;
    const edited = cur !== orig;
    const rk = (isQ ? "q:" : "s:") + q.i;
    const rchk = S.checkedRows[rk];
    return `<tr data-i="${q.i}" class="${rchk ? "checkedrow" : ""}"><td class="qid">
        <button class="rowchk${rchk ? " on" : ""}" data-rk="${rk}" title="mark this row checked">✓</button>${q.i}</td>
      <td class="data en-side mono" data-side="en" data-i="${q.i}">${markText(en, opts)}</td>
      <td class="data mono cy${edited ? " edited" : ""}" data-side="cy" data-i="${q.i}">
        <button class="editchip" data-i="${q.i}">edit</button>${markText(cur, opts)}</td></tr>`;
  }).join("");
  return `<div class="qs-wrap"><table class="qs"><thead>${head}</thead><tbody>${rows}</tbody></table></div>`;
}

/* ---------------- events ---------------- */
function wire() {
  document.getElementById("back").onclick = backToOpen;
  document.getElementById("export").onclick = doExport;
  document.getElementById("savebtn").onclick = () => {
    save();
    flashStatus("saved " + new Date().toLocaleTimeString());
  };
  app.querySelectorAll(".strip .tab").forEach(b => b.onclick = () => {
    if (editorOpen && !confirm("An editor is open — leave without saving it?")) return;
    S.tab = b.dataset.tab; S.fromOcc = null; render();
  });

  /* find bar */
  const find = document.getElementById("find");
  find.oninput = () => { S.find.text = find.value; S.find.cur = -1; updateFind(); if (S.find.only) renderKeepingFind(); };
  document.getElementById("onlyhits").onchange = e => { S.find.only = e.target.checked; renderKeepingFind(); };
  document.getElementById("prev").onclick = () => stepFind(-1);
  document.getElementById("next").onclick = () => stepFind(1);

  /* word clicks (delegated) + panel */
  app.onclick = e => {
    const ww = e.target.closest(".ww, .lx, .kw, .lk");
    if (ww && ww.dataset.w) { selectWord(ww.dataset.w); e.stopPropagation(); return; }
    const ref = e.target.closest(".ref");
    if (ref) { jumpTo(ref.dataset.k); return; }
    const chip = e.target.closest(".editchip");
    if (chip) { openQsEditor(+chip.dataset.i); e.stopPropagation(); return; }
    const rc = e.target.closest(".rowchk");
    if (rc) {
      const rk = rc.dataset.rk;
      if (S.checkedRows[rk]) delete S.checkedRows[rk]; else S.checkedRows[rk] = true;
      save();
      const tr = rc.closest("tr");
      tr.classList.toggle("checkedrow", !!S.checkedRows[rk]);
      rc.classList.toggle("on", !!S.checkedRows[rk]);
      e.stopPropagation(); return;
    }
    /* any word anywhere in the data is a link — not only the work list */
    if (!e.target.closest(".edbox, input, button, .hover-box")) {
      const zone = e.target.closest("td.data, table.qs td, table.grid th.mono, .tstrip .mono, table.occ td.now, .hover-body");
      if (zone) {
        const w = tokenAtPoint(e.clientX, e.clientY);
        if (w) { selectWord(w); e.stopPropagation(); return; }
      }
    }
    const cell = e.target.closest("td.cy[data-rid]");
    if (cell && !e.target.closest(".edbox")) selectCell(cell);
  };
  app.ondblclick = e => {
    const cell = e.target.closest("td.cy[data-rid]");
    if (cell && !e.target.closest(".edbox")) { openCellEditor(cell); return; }
    const qcell = e.target.closest("td.cy[data-i]");
    if (qcell && !e.target.closest(".edbox")) openQsEditor(+qcell.dataset.i);
  };

  /* db table strip */
  app.querySelectorAll(".tstrip button").forEach(b => b.onclick = e => {
    if (e.target.closest(".ww")) return;
    S.curTable = b.dataset.t; renderKeepingFind();
  });

  /* panel controls */
  const wk = S.word ? getWorkEntry(S.word) : null;
  if (wk) {
    app.querySelectorAll("table.occ .rn").forEach(b => b.onclick = e => {
      e.stopPropagation(); schemaRename(b.dataset.k);
    });
    app.querySelectorAll("table.occ input.colname").forEach(inp => inp.oninput = () => {
      (S.inputs[S.word] = S.inputs[S.word] || {})[inp.dataset.k] = inp.value;
    });
    app.querySelectorAll("table.occ input[type=checkbox]").forEach(cb => cb.onchange = () => {
      (S.ticks[S.word] = S.ticks[S.word] || {})[cb.dataset.k] = cb.checked;
      save(); refreshTickUI();
    });
    app.querySelectorAll("table.occ input[type=text]").forEach(inp => inp.oninput = () => {
      (S.inputs[S.word] = S.inputs[S.word] || {})[inp.dataset.k] = inp.value;
      save();
    });
    const ap = document.getElementById("apply");
    if (ap) ap.onclick = () => applyTicked();
    const ka = document.getElementById("keepall");
    if (ka) ka.onclick = () => { S.keep[S.word] = true; S.dirty = true; save(); render(); };
    const uk = document.getElementById("undokeep");
    if (uk) uk.onclick = () => { delete S.keep[S.word]; S.dirty = true; save(); render(); };
    const mc = document.getElementById("markchecked");
    if (mc) mc.onclick = () => {
      const low = S.word.toLowerCase();
      if (S.checked[low]) delete S.checked[low]; else S.checked[low] = S.word;
      save(); renderKeepingFind();
    };
    const fillEveryBox = () => {
      const v = document.getElementById("fillall").value;
      if (!v) { panelMsg = "type the Welsh in the box first"; renderKeepingFind(); return 0; }
      let n = 0;
      for (const o of wk.occurrences) {
        if (o.layer === "schema") continue;
        if (!occStatus(S.word, o).present) continue;
        const k = occKey(o);
        (S.inputs[S.word] = S.inputs[S.word] || {})[k] = v;
        (S.ticks[S.word] = S.ticks[S.word] || {})[k] = true;
        n++;
      }
      save();
      return n;
    };
    const fb = document.getElementById("fillboxes");
    if (fb) fb.onclick = () => {
      const n = fillEveryBox();
      if (n) { panelMsg = n + " boxes filled and ticked — review, untick any that differ, then APPLY"; renderKeepingFind(); }
    };
    const ca = document.getElementById("changeall");
    if (ca) ca.onclick = () => { if (fillEveryBox()) applyTicked(); };
  }

  /* hover previews */
  app.querySelectorAll(".ref").forEach(ref => {
    ref.addEventListener("mouseenter", () => showHover(ref));
    ref.addEventListener("mouseleave", scheduleHideHover);
  });

  document.onkeydown = e => {
    if (e.key === "Escape" && !editorOpen && S.word) { S.word = null; S.fromOcc = null; render(); }
  };

  /* marker-pen: chip appears when a text selection is made in a data cell */
  document.onmouseup = e => {
    if (e.target.closest(".hlchip")) return;
    setTimeout(onTextSelected, 0);
  };

  /* drag the right edge of a column header to widen it */
  app.querySelectorAll("table.grid .rs").forEach(rs => rs.onmousedown = e => {
    e.preventDefault(); e.stopPropagation();
    const th = rs.parentElement, key = rs.dataset.rk, x0 = e.clientX, w0 = th.offsetWidth;
    document.body.classList.add("resizing");
    const move = ev => { S.colW[key] = Math.max(40, w0 + ev.clientX - x0); th.style.minWidth = S.colW[key] + "px"; };
    const up = () => { document.body.classList.remove("resizing");
      document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", up); };
    document.addEventListener("mousemove", move); document.addEventListener("mouseup", up);
  });
}

function refreshTickUI() {
  const ticks = S.ticks[S.word] || {};
  const n = Object.values(ticks).filter(Boolean).length;
  const el = document.getElementById("ntick"); if (el) el.textContent = n;
  const ap = document.getElementById("apply");
  if (ap) { ap.disabled = !n; ap.textContent = "APPLY " + n + " TICKED"; }
}

function selectWord(w) {
  if (!w || w.length < 2 || /^\d+$/.test(w)) return;
  const canon = canonWord(w) || w;
  const wk = getWorkEntry(canon);
  if (!wk) return;
  S.word = wk.w; S.fromOcc = null;
  renderKeepingFind();
  document.querySelector(".panel-label").scrollIntoView({ block: "nearest" });
}

/* the word under a click, straight from the text node — no extra DOM needed.
   clicking a letter gives the sub-word; clicking an underscore gives the whole
   identifier (the panel offers chips to hop between the two). */
function tokenAtPoint(x, y) {
  const range = document.caretRangeFromPoint ? document.caretRangeFromPoint(x, y) : null;
  if (!range || range.startContainer.nodeType !== Node.TEXT_NODE) return null;
  const text = range.startContainer.data, off = range.startOffset;
  const isWordCh = ch => ch !== undefined && /[\p{L}\p{N}]/u.test(ch);
  const isIdCh = ch => ch !== undefined && /[\p{L}\p{N}_]/u.test(ch);
  const onUnderscore = text[off] === "_" || text[off - 1] === "_";
  if (!isIdCh(text[off]) && !isIdCh(text[off - 1])) return null;
  const wide = isIdCh;
  const narrow = isWordCh;
  const pick = onUnderscore ? wide : narrow;
  let s = off, e = off;
  while (s > 0 && pick(text[s - 1])) s--;
  while (e < text.length && pick(text[e])) e++;
  const w = text.slice(s, e).replace(/^_+|_+$/g, "");
  return (w.length >= 2 && !/^\d+$/.test(w)) ? w : null;
}

/* explicit, gated rename of a Welsh column or table name */
function schemaRename(k) {
  const f = findOcc(k);
  if (!f) return;
  const o = f.o;
  const inp = app.querySelector(`table.occ input.colname[data-k="${CSS.escape(k)}"]`);
  const cur = o.column ? dispCol(o.table, o.column) : dispTable(o.table);
  const next = (inp ? inp.value : "").trim();
  const btn = app.querySelector(`table.occ .rn[data-k="${CSS.escape(k)}"]`);
  if (!next || next === cur) { flashStatus("Type the new name in the box first."); return; }
  if (!/^[\p{L}\p{N}_]+$/u.test(next)) { flashStatus("Identifier characters only (letters, digits, _)."); return; }
  const re = idRe(cur);
  const hitIds = S.pkg.questions.filter(q => (re.lastIndex = 0, re.test(sText(q.i)))).map(q => q.i);
  /* warn if another table shares the column name — the textual rewrite cannot tell them apart */
  let shared = [];
  if (o.column)
    shared = Object.entries(S.pkg.tables)
      .filter(([t, info]) => t !== o.table && info.cols.some(c => dispCol(t, c) === cur))
      .map(([t]) => t);
  /* no confirm() dialog — arm the button, second click executes */
  if (btn && !btn.dataset.armed) {
    btn.dataset.armed = "1";
    btn.classList.add("arm");
    btn.textContent = `CONFIRM — rewrites ${hitIds.length} quer${hitIds.length === 1 ? "y" : "ies"}`;
    panelMsg = `RENAME ${o.column ? "COLUMN" : "TABLE"} ${cur} → ${next}: rewrites ` +
      `${hitIds.length} Welsh gold quer${hitIds.length === 1 ? "y" : "ies"} (each a normal, reviewable ` +
      `edit); at apply time ALTER TABLE + patched tables entry. ` +
      (shared.length ? `⚠ ${cur} also exists in: ${shared.join(", ")} — shared queries get rewritten ` +
        `too; wl_verify.py is the gate. ` : "") +
      `Every result measured on the current bundle stops being comparable. Click CONFIRM to proceed.`;
    const p = document.querySelector(".panel-card");
    if (p) {
      let d = p.querySelector(".pmsg");
      if (!d) { d = document.createElement("div"); d.className = "pmsg"; p.appendChild(d); }
      d.textContent = panelMsg;
    }
    panelMsg = "";
    setTimeout(() => {
      if (btn.isConnected && btn.dataset.armed) {
        delete btn.dataset.armed; btn.classList.remove("arm"); btn.textContent = "RENAME…";
      }
    }, 8000);
    return;
  }
  for (const i of hitIds)
    S.edits.s[i] = sText(i).replace(idRe(cur), next);
  const sk = o.table + "␟" + (o.column || "");
  const before = S.schemaEdits[sk] ? S.schemaEdits[sk].before : (o.column || o.table);
  if (next === before) delete S.schemaEdits[sk];
  else S.schemaEdits[sk] = { before, after: next };
  logRename(cur, next);
  (S.applied[S.word] = S.applied[S.word] || {})[k] = { cy: next };
  S.dirty = true; save();
  panelMsg = `renamed ${cur} → ${next} · ${hitIds.length} gold quer${hitIds.length === 1 ? "y" : "ies"} rewritten (see GOLD SQL tab)`;
  renderKeepingFind();
  panelMsg = "";
}

function renderKeepingFind() {
  const f = { ...S.find }; render(); S.find = f;
  const el = document.getElementById("find");
  if (el) el.value = f.text;
  const oh = document.getElementById("onlyhits");
  if (oh) oh.checked = f.only;
  updateFind(); applyOnlyHits();
}

/* ---------------- apply / keep ---------------- */
function applyTicked() {
  const w = S.word, wk = getWorkEntry(w);
  const ticks = S.ticks[w] || {}, inputs = S.inputs[w] || {};
  let applied = 0, skipped = [];
  for (const o of wk.occurrences) {
    const k = occKey(o);
    if (!ticks[k]) continue;
    const rep = (inputs[k] || "");
    if (!rep) { skipped.push(k + " (empty box)"); continue; }
    const re = wordRe(w);
    if (o.layer === "question") {
      const cur = qText(o.id); re.lastIndex = 0;
      if (!re.test(cur)) { skipped.push("#" + o.id + " (word no longer there)"); continue; }
      S.edits.q[o.id] = cur.replace(wordRe(w), rep);
    } else if (o.layer === "sql") {
      const cur = sText(o.id); re.lastIndex = 0;
      if (!re.test(cur)) { skipped.push("#" + o.id + " (word no longer there)"); continue; }
      S.edits.s[o.id] = cur.replace(wordRe(w), rep);
    } else if (o.layer === "cell") {
      let touched = 0;
      for (const rid of o.rowids) {
        const cur = cellVal(o.table, rid, o.column);
        if (typeof cur !== "string") continue;
        const r2 = wordRe(w);
        if (!r2.test(cur)) continue;
        S.edits.c[CK(o.table, rid, o.column)] = cur.replace(wordRe(w), rep);
        touched++;
      }
      if (!touched) { skipped.push(o.table + "." + o.column + " (word no longer there)"); continue; }
    } else continue;                       /* schema rows are never applied */
    (S.applied[w] = S.applied[w] || {})[k] = { cy: rep };
    logRename(w, rep.replace(/%/g, "").trim() || rep);
    ticks[k] = false;
    applied++;
  }
  S.dirty = true; save();
  panelMsg = "applied " + applied +
    (skipped.length ? " · skipped " + skipped.length + ": " + skipped.join("; ") : "");
  render();
  panelMsg = "";
}

/* ---------------- marker-pen highlights ----------------
   select any text in a data cell, press the chip that appears. Stored as offsets
   into the cell's text (buttons excluded), re-anchored by substring if the text moved. */
function hlTextNodes(td) {
  const out = [];
  (function walk(n) {
    for (const c of n.childNodes) {
      if (c.nodeType === Node.TEXT_NODE) out.push(c);
      else if (c.nodeType === Node.ELEMENT_NODE && c.tagName !== "BUTTON") walk(c);
    }
  })(td);
  return out;
}
function hlDescriptor(td) {
  const side = td.dataset.side;
  if (!side) return null;
  if (td.dataset.i !== undefined)
    return { tab: S.tab, i: +td.dataset.i, side };
  if (td.dataset.rid !== undefined)
    return { tab: "database", table: S.curTable, rid: +td.dataset.rid, col: td.dataset.col, side };
  return null;
}
function hlFindTd(h) {
  if (h.tab === "database")
    return app.querySelector(`td.data[data-side="${h.side}"][data-rid="${h.rid}"][data-col="${CSS.escape(h.col)}"]`);
  return app.querySelector(`td.data[data-side="${h.side}"][data-i="${h.i}"]`);
}
function hlMatchesView(h) {
  if (h.tab !== S.tab) return false;
  if (h.tab === "database" && h.table !== S.curTable) return false;
  return true;
}
function applyHighlights() {
  if (!("highlights" in CSS)) return;
  const hl = new Highlight();
  for (const h of S.highlights) {
    if (!hlMatchesView(h)) continue;
    const td = hlFindTd(h);
    if (!td) continue;
    const nodes = hlTextNodes(td);
    const full = nodes.map(n => n.data).join("");
    let s = h.s, e = h.e;
    if (full.slice(s, e) !== h.txt) {
      const idx = full.indexOf(h.txt);
      if (idx === -1) continue;               /* text edited away — highlight lapses */
      s = idx; e = idx + h.txt.length;
    }
    const range = new Range();
    let off = 0, started = false;
    for (const n of nodes) {
      const end = off + n.data.length;
      if (!started && s < end) { range.setStart(n, s - off); started = true; }
      if (started && e <= end) { range.setEnd(n, e - off); break; }
      off = end;
    }
    if (started) hl.add(range);
  }
  CSS.highlights.set("wlhl", hl);
}
let hlChip = null;
function removeHlChip() { if (hlChip) { hlChip.remove(); hlChip = null; } }
function onTextSelected() {
  removeHlChip();
  const sel = window.getSelection();
  if (!sel || sel.isCollapsed || editorOpen) return;
  const td = sel.anchorNode?.parentElement?.closest("td.data");
  if (!td || !td.dataset.side) return;
  if (!td.contains(sel.focusNode)) return;
  const nodes = hlTextNodes(td);
  const range = sel.getRangeAt(0);
  let s = -1, e = -1, off = 0;
  for (const n of nodes) {
    if (n === range.startContainer) s = off + range.startOffset;
    if (n === range.endContainer) e = off + range.endOffset;
    off += n.data.length;
  }
  if (s === -1 || e === -1 || e <= s) return;
  const d = hlDescriptor(td);
  if (!d) return;
  const full = nodes.map(n => n.data).join("");
  const mine = S.highlights.filter(h => hlMatchesView(h) && hlFindTd(h) === td && h.s < e && h.e > s);
  hlChip = document.createElement("button");
  hlChip.className = "hlchip";
  hlChip.textContent = mine.length ? "UNHIGHLIGHT" : "HIGHLIGHT";
  const rc = range.getBoundingClientRect();
  hlChip.style.left = Math.min(rc.left, innerWidth - 130) + "px";
  hlChip.style.top = (rc.bottom + 4) + "px";
  hlChip.onmousedown = ev => ev.preventDefault();    /* keep the selection alive */
  hlChip.onclick = () => {
    if (mine.length) S.highlights = S.highlights.filter(h => !mine.includes(h));
    else S.highlights.push({ ...d, s, e, txt: full.slice(s, e) });
    save(); removeHlChip();
    window.getSelection()?.removeAllRanges();
    applyHighlights();
  };
  document.body.appendChild(hlChip);
}

function flashStatus(text) {
  document.querySelectorAll(".statusflash").forEach(x => x.remove());
  const d = document.createElement("div");
  d.className = "statusflash"; d.textContent = text;
  document.body.appendChild(d);
  setTimeout(() => d.remove(), 2600);
}

/* ---------------- jump + editors ---------------- */
function findOcc(k) {
  /* refs only exist in the panel, so resolve within the selected word —
     the same key (e.g. "s:1462") can belong to several words */
  const wk = S.word ? getWorkEntry(S.word) : null;
  if (!wk) return null;
  for (const o of wk.occurrences) if (occKey(o) === k) return { wk, o };
  return null;
}
function jumpTo(k) {
  hideHover();
  const f = findOcc(k); if (!f) return;
  const { o } = f;
  S.fromOcc = k;
  if (o.layer === "question") { S.tab = "questions"; renderKeepingFind(); gotoRow(o.id, () => openQsEditor(o.id, k)); }
  else if (o.layer === "sql") { S.tab = "sql"; renderKeepingFind(); gotoRow(o.id, () => openQsEditor(o.id, k)); }
  else if (o.layer === "cell") {
    S.tab = "database"; S.curTable = o.table; renderKeepingFind();
    const rid = o.rowids[0];
    const row = app.querySelector(`table.grid tr[data-rid="${rid}"]`);
    if (row) {
      row.scrollIntoView({ block: "center" });
      const cell = row.querySelector(`td.cy[data-col="${CSS.escape(o.column)}"]`);
      if (cell) openCellEditor(cell, k);
    }
  } else {                                  /* schema — show the column in its table */
    S.tab = "database"; S.curTable = o.table; renderKeepingFind();
    const want = o.column ? dispCol(o.table, o.column) : dispTable(o.table);
    const th = [...app.querySelectorAll("table.grid tr.cols th")]
      .find(x => x.textContent.trim() === want);
    if (th) { th.scrollIntoView({ block: "center", inline: "center" }); th.classList.add("inv"); }
  }
}
function gotoRow(i, then) {
  const row = app.querySelector(`tr[data-i="${i}"]`);
  if (row) { row.scrollIntoView({ block: "center" }); row.classList.add("rowsel"); then && then(); }
}

function openQsEditor(i, fromK) {
  if (editorOpen) return;
  const isQ = S.tab === "questions";
  const td = app.querySelector(`td.cy[data-i="${i}"]`);
  if (!td) return;
  editorOpen = true;
  const before = isQ ? qText(i) : sText(i);
  td.dataset.prev = td.innerHTML;
  td.innerHTML = `<div class="edbox"><textarea spellcheck="false"></textarea>
    <div class="edrow"><span class="edhint">editing · esc to cancel · tab or done to save</span>
    <button class="done">done</button></div></div>`;
  const ta = td.querySelector("textarea");
  ta.value = before;
  ta.style.minHeight = Math.max(72, Math.min(300, before.length / 1.2)) + "px";
  const closeSave = () => {
    const after = ta.value;
    editorOpen = false;
    if (after !== before) {
      if (isQ) S.edits.q[i] = after; else S.edits.s[i] = after;
      S.dirty = true;
      if (S.word && fromK) (S.applied[S.word] = S.applied[S.word] || {})[fromK] = { cy: "" };
      save();
    }
    renderKeepingFind();
    focusPanelRow(fromK);
  };
  const closeCancel = () => { editorOpen = false; renderKeepingFind(); focusPanelRow(fromK); };
  td.querySelector(".done").onclick = closeSave;
  ta.onkeydown = e => {
    if (e.key === "Tab") { e.preventDefault(); closeSave(); }
    else if (e.key === "Escape") { e.preventDefault(); closeCancel(); }
  };
  ta.focus();
  if (S.word) {
    const re = wordRe(S.word); re.lastIndex = 0;
    const m = re.exec(ta.value);
    if (m) ta.setSelectionRange(m.index, m.index + m[0].length);
  }
}

function selectCell(td) {
  app.querySelectorAll("td.cellsel").forEach(x => x.classList.remove("cellsel"));
  app.querySelectorAll("td .editchip").forEach(x => x.remove());
  td.classList.add("cellsel");
  const chip = document.createElement("button");
  chip.className = "editchip"; chip.textContent = "edit";
  chip.onclick = e => { e.stopPropagation(); openCellEditor(td); };
  td.prepend(chip);
}

function openCellEditor(td, fromK) {
  if (editorOpen) return;
  const rid = +td.dataset.rid, col = td.dataset.col, t = S.curTable;
  const before = cellVal(t, rid, col);
  if (before === null || typeof before === "number") {
    flashStatus("This cell is " + (before === null ? "null" : "a number") + " — not a translatable string.");
    return;
  }
  editorOpen = true;
  td.innerHTML = `<div class="edbox"><input type="text" spellcheck="false">
    <div class="edrow"><span class="edhint">rowid ${rid} only · esc cancel · enter/tab save</span>
    <button class="done">done</button></div></div>`;
  const inp = td.querySelector("input");
  inp.value = before;
  const closeSave = () => {
    const after = inp.value;
    editorOpen = false;
    if (after !== before) {
      S.edits.c[CK(t, rid, col)] = after;
      S.dirty = true;
      if (S.word && fromK) (S.applied[S.word] = S.applied[S.word] || {})[fromK] = { cy: "" };
      save();
    }
    renderKeepingFind();
    focusPanelRow(fromK);
  };
  const closeCancel = () => { editorOpen = false; renderKeepingFind(); focusPanelRow(fromK); };
  td.querySelector(".done").onclick = closeSave;
  inp.onkeydown = e => {
    if (e.key === "Enter" || e.key === "Tab") { e.preventDefault(); closeSave(); }
    else if (e.key === "Escape") { e.preventDefault(); closeCancel(); }
  };
  inp.focus();
  if (S.word) {
    const re = wordRe(S.word); re.lastIndex = 0;
    const m = re.exec(inp.value);
    if (m) inp.setSelectionRange(m.index, m.index + m[0].length);
  }
}

function focusPanelRow(k) {
  if (!k) return;
  const row = app.querySelector(`table.occ tr[data-k="${CSS.escape(k)}"]`);
  if (row) { row.classList.add("from-here"); row.scrollIntoView({ block: "nearest" }); }
}

/* ---------------- hover preview ---------------- */
let hoverEl = null, hoverTimer = null;
function scheduleHideHover() { hoverTimer = setTimeout(hideHover, 120); }
function hideHover() { if (hoverEl) { hoverEl.remove(); hoverEl = null; } }
function showHover(ref) {
  clearTimeout(hoverTimer); hideHover();
  const f = findOcc(ref.dataset.k); if (!f) return;
  const { wk, o } = f, w = wk.w;
  let head = "", body = "";
  const line = (lg, tx) => `<div class="lang"><span class="lg">${lg}</span><span class="tx">${markTextWith(tx, w)}</span></div>`;
  if (o.layer === "question") {
    head = "QUESTION #" + o.id;
    body = line("EN", qIndex.get(o.id).en) + line("CY", qText(o.id));
  } else if (o.layer === "sql") {
    head = "GOLD SQL #" + o.id;
    const sline = (lg, tx) => `<div class="lang"><span class="lg">${lg}</span><span class="tx">${markText(tx, { sql: true })}</span></div>`;
    body = sline("EN", qIndex.get(o.id).sql_en) + sline("CY", sText(o.id));
  } else if (o.layer === "cell") {
    head = "DATABASE " + o.table + "." + o.column;
    const r = S.pkg.rows[o.table], cols = r.cols.slice(1);
    const shown = o.rowids.slice(0, 5);
    const trs = shown.map(rid => {
      const cells = cols.map(c => {
        const v = cellVal(o.table, rid, c);
        return `<td class="mono">${c === o.column ? markTextWith(v, w) : esc(v === null ? "null" : String(v))}</td>`;
      }).join("");
      return `<tr><td class="mono">${rid}</td>${cells}</tr>`;
    }).join("");
    body = `<table><tr><th>#</th>${cols.map(c => `<th class="mono">${esc(c)}</th>`).join("")}</tr>${trs}</table>` +
      (o.rowids.length > 5 ? `<div class="more">… ${o.rowids.length - 5} more</div>` : "");
  } else {
    head = "COLUMN NAME " + o.table + (o.column ? "." + o.column : "");
    body = `<div class="note">This word sits inside a ${o.column ? "column" : "table"} name.
      Renaming rewrites CREATE TABLE, every query naming it, and tables.json —
      a separate, gated pass. Not done in this tool. KEEP ENGLISH clears it from the list.</div>
      <div class="mono" style="margin-top:8px">${markTextWith(o.column || o.table, w)}</div>`;
  }
  const go = o.layer === "schema" ? "click to see it in its table →" : "click to open it and edit it →";
  hoverEl = document.createElement("div");
  hoverEl.className = "hover-box";
  hoverEl.innerHTML = `<div class="hover-head">${esc(head)}<span class="go">${go}</span></div>
    <div class="hover-body mono">${body}</div>`;
  document.body.appendChild(hoverEl);
  const rc = ref.getBoundingClientRect();
  let left = rc.left, top = rc.bottom + 4;
  const bw = hoverEl.offsetWidth, bh = hoverEl.offsetHeight;
  if (left + bw > innerWidth - 12) left = Math.max(12, innerWidth - bw - 12);
  if (top + bh > innerHeight - 12) top = Math.max(12, rc.top - bh - 4);
  hoverEl.style.left = left + "px"; hoverEl.style.top = top + "px";
  hoverEl.addEventListener("mouseenter", () => clearTimeout(hoverTimer));
  hoverEl.addEventListener("mouseleave", scheduleHideHover);
}
function markTextWith(text, w) {
  if (text === null) return '<span class="null">null</span>';
  text = String(text);
  const re = wordRe(w); re.lastIndex = 0;
  let out = "", last = 0, m;
  while ((m = re.exec(text)) !== null) {
    out += esc(text.slice(last, m.index)) + `<span class="inv">${esc(m[0])}</span>`;
    last = m.index + m[0].length;
  }
  return out + esc(text.slice(last));
}

/* ---------------- find ---------------- */
function computeHits() {
  const t = S.find.text.trim().toLowerCase();
  S.find.hits = [];
  if (!t) return;
  if (S.tab === "database") {
    for (const [tb, r] of Object.entries(S.pkg.rows)) {
      const cols = r.cols.slice(1);
      for (let n = 0; n < r.data.length; n++) {
        const rid = r.data[n][0];
        const hay = cols.map(c => cellVal(tb, rid, c)).concat(r.en_data[n].slice(1));
        if (hay.some(v => typeof v === "string" && v.toLowerCase().includes(t)))
          S.find.hits.push({ table: tb, rid });
      }
    }
  } else {
    const isQ = S.tab === "questions";
    for (const q of S.pkg.questions) {
      const a = isQ ? q.en : q.sql_en;
      const b = isQ ? qText(q.i) : sText(q.i);
      if (a.toLowerCase().includes(t) || b.toLowerCase().includes(t))
        S.find.hits.push({ i: q.i });
    }
  }
}
function updateFind() {
  computeHits();
  const el = document.getElementById("hits");
  if (!el) return;
  const h = S.find.hits;
  if (!S.find.text.trim()) { el.textContent = ""; applyOnlyHits(); return; }
  const label = S.tab === "database"
    ? h.slice(0, 6).map(x => x.table + "." + x.rid).join("  ")
    : h.slice(0, 10).map(x => "#" + x.i).join(" ");
  el.textContent = h.length + " hit" + (h.length === 1 ? "" : "s") +
    (h.length ? " · " + label + (h.length > (S.tab === "database" ? 6 : 10) ? " …" : "") : "");
  applyOnlyHits();
}
function applyOnlyHits() {
  const t = S.find.text.trim();
  if (S.tab === "database") {
    const hitRids = new Set(S.find.hits.filter(h => h.table === S.curTable).map(h => h.rid));
    app.querySelectorAll("table.grid tbody tr").forEach(tr => {
      tr.style.display = (S.find.only && t && !hitRids.has(+tr.dataset.rid)) ? "none" : "";
    });
  } else {
    const hitIs = new Set(S.find.hits.map(h => h.i));
    app.querySelectorAll("table.qs tbody tr").forEach(tr => {
      tr.style.display = (S.find.only && t && !hitIs.has(+tr.dataset.i)) ? "none" : "";
    });
  }
}
function stepFind(d) {
  const h = S.find.hits;
  if (!h.length) return;
  S.find.cur = ((S.find.cur + d) % h.length + h.length) % h.length;
  const hit = h[S.find.cur];
  if (S.tab === "database") {
    if (hit.table !== S.curTable) { S.curTable = hit.table; renderKeepingFind(); }
    const row = app.querySelector(`table.grid tr[data-rid="${hit.rid}"]`);
    if (row) { row.scrollIntoView({ block: "center" }); flash(row); }
  } else {
    const row = app.querySelector(`tr[data-i="${hit.i}"]`);
    if (row) { row.scrollIntoView({ block: "center" }); flash(row); }
  }
}
function flash(row) {
  row.classList.add("flash");
  setTimeout(() => row.classList.remove("flash"), 900);
}

/* ---------------- export ---------------- */
/* pure: package + saved state -> the §6 export object. Used by the in-database
   EXPORT and by EXPORT ALL on the opening screen. */
function buildExportData(pkg, st) {
  const edits = st.edits || { q: {}, s: {}, c: {} };
  const applied0 = st.applied || {}, inputs0 = st.inputs || {};
  const keep = st.keep || {}, checked = st.checked || {}, adhoc = st.adhoc || {};
  const schemaEdits = st.schemaEdits || {};
  const qi = new Map(pkg.questions.map(q => [q.i, q]));
  const rowIdx = {};
  for (const [t, r] of Object.entries(pkg.rows)) {
    const colIdx = {}; r.cols.forEach((c, n) => colIdx[c] = n);
    rowIdx[t] = { colIdx, ridIdx: new Map(r.data.map((row, n) => [row[0], n])) };
  }
  const orig = (t, rid, col) => pkg.rows[t].data[rowIdx[t].ridIdx.get(rid)][rowIdx[t].colIdx[col]];

  const adhocEntries = Object.keys(adhoc)
    .filter(w => applied0[w] || keep[w] || checked[w.toLowerCase()])
    .map(w => ({ w, occurrences: adhoc[w], adhoc: true }));
  const decisions = [...pkg.work, ...adhocEntries].map(wk => {
    const w = wk.w, applied = applied0[w] || {}, inputs = inputs0[w] || {};
    return {
      word: w,
      ...(wk.adhoc ? { adhoc: true } : {}),
      keep: !!keep[w],
      checked: !!checked[w.toLowerCase()],
      occurrences: wk.occurrences.map(o => {
        const k = occKey(o);
        const base = { layer: o.layer };
        if (o.layer === "question" || o.layer === "sql") base.id = o.id;
        else { base.table = o.table; base.column = o.column; if (o.rowids) base.rowids = o.rowids; }
        base.applied = !!applied[k];
        base.cy = applied[k] ? (applied[k].cy || "") : (inputs[k] || "");
        return base;
      }),
    };
  });
  const cell_edits = [];
  for (const k of Object.keys(edits.c || {})) {
    const [t, rid, col] = k.split("␟");
    const before = orig(t, +rid, col), after = edits.c[k];
    if (after !== before) cell_edits.push({ table: t, rowid: +rid, column: col, before, after });
  }
  const question_edits = [], sql_edits = [];
  for (const i of Object.keys(edits.q || {})) {
    const q = qi.get(+i);
    if (q && edits.q[i] !== q.cy) question_edits.push({ i: +i, before: q.cy, after: edits.q[i] });
  }
  for (const i of Object.keys(edits.s || {})) {
    const q = qi.get(+i);
    if (q && edits.s[i] !== q.sql) sql_edits.push({ i: +i, before: q.sql, after: edits.s[i] });
  }
  const schema_edits = Object.entries(schemaEdits).map(([k, e]) => {
    const [table, column] = k.split("␟");
    return { table, column: column || null, before: e.before, after: e.after };
  });
  return {
    db_cy: pkg.db_cy, db_en: pkg.db_en,
    exported_at: new Date().toISOString().replace(/\.\d{3}Z$/, "Z"),
    decisions, cell_edits, question_edits, sql_edits,
    schema_edits, rename_log: st.renameLog || [], checked_rows: st.checkedRows || {},
    highlights: st.highlights || [],
  };
}

function doExport() {
  const out = buildExportData(S.pkg, {
    edits: S.edits, applied: S.applied, inputs: S.inputs, keep: S.keep,
    checked: S.checked, adhoc: S.adhoc, schemaEdits: S.schemaEdits,
    renameLog: S.renameLog, checkedRows: S.checkedRows, highlights: S.highlights,
  });
  const blob = new Blob([JSON.stringify(out, null, 1)], { type: "application/json" });
  const a = document.createElement("a");
  a.href = URL.createObjectURL(blob);
  a.download = S.pkg.db_cy + ".export.json";
  a.click();
  URL.revokeObjectURL(a.href);
  S.dirty = false; save();
  const c = document.querySelector(".strip .counts");
  if (c) c.textContent = leftSet.size + " words left · " + editCount() + " edits · exported";
}

boot();
