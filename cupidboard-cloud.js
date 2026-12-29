// CupidBoard Cloud Bridge — Supabase REST + Realtime helper with in-memory fallback
const STORAGE_PREFIX = "cupidboard_cloud_v1_";
const memoryStore = new Map();
const listeners = new Set();

export const SUPABASE_CONFIG = Object.freeze({
  url: "https://vrrubvmaduzapxkiihoh.supabase.co",
  publishableKey: "sb_publishable_VrTb8O3eRIFn9WT4PBcWGQ_CYNt7PtA",
  restBase: "https://vrrubvmaduzapxkiihoh.supabase.co/rest/v1",
  functionsBase: "https://vrrubvmaduzapxkiihoh.supabase.co/functions/v1"
});

const DEFAULT_CONFIG = {
  endpoint: "",
  apiKey: SUPABASE_CONFIG.publishableKey,
  rateLimitWindowMs: 30000,
  maxCodeAttempts: 5
};

let config = { ...DEFAULT_CONFIG };
let onlineCount = 1;

function notifyListeners(event) {
  for (const fn of listeners) {
    try {
      fn(event);
    } catch (_) {}
  }
}

export function normalizeUsername(raw) {
  const cleaned = String(raw || "")
    .trim()
    .toLowerCase()
    .replace(/[^a-z0-9_@.-]/g, "");
  if (!cleaned) return "";
  return cleaned.startsWith("@") ? cleaned : `@${cleaned}`;
}

export function normalizeMatchCode(raw) {
  return String(raw || "").trim().toUpperCase().replace(/[^A-Z0-9-]/g, "");
}

export function pairKey(aHandle, bHandle) {
  return [normalizeUsername(aHandle || "a"), normalizeUsername(bHandle || "b")]
    .sort()
    .join("::");
}

function readLocalMap(key, fallback) {
  const fullKey = STORAGE_PREFIX + key;
  return memoryStore.has(fullKey) ? memoryStore.get(fullKey) : fallback;
}

function writeLocalMap(key, value) {
  memoryStore.set(STORAGE_PREFIX + key, value);
}

async function supabaseRest(table, method = "GET", body = null, query = "") {
  const key = config.apiKey || SUPABASE_CONFIG.publishableKey;
  const headers = {
    apikey: key,
    Authorization: `Bearer ${key}`,
    "Content-Type": "application/json",
    Prefer: "return=representation"
  };
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/${table}${query}`, {
    method,
    headers,
    body: body ? JSON.stringify(body) : undefined
  });
  if (!res.ok) {
    throw new Error(`Supabase REST ${method} ${table} failed (${res.status})`);
  }
  return res.json();
}

export const ready = true;

export function configureCloud(nextConfig = {}) {
  config = { ...DEFAULT_CONFIG, ...nextConfig };
}

export function isEnabled() {
  return Boolean(SUPABASE_CONFIG.url && (config.apiKey || SUPABASE_CONFIG.publishableKey));
}

export function subscribeEvents(fn) {
  listeners.add(fn);
  return () => listeners.delete(fn);
}

export async function heartbeatPresence(sessionId) {
  const now = Date.now();
  const presence = { ...readLocalMap("presence", {}) };
  presence[sessionId] = now;
  for (const [id, ts] of Object.entries(presence)) {
    if (now - Number(ts || 0) > 15000) delete presence[id];
  }
  writeLocalMap("presence", presence);
  onlineCount = Math.max(1, Object.keys(presence).length);
  notifyListeners({ type: "presence", onlineCount });
  return onlineCount;
}

export function subscribeOnlineCount(callback) {
  callback(onlineCount);
  const handler = (event) => {
    if (event?.type === "presence") callback(event.onlineCount);
  };
  listeners.add(handler);
  return () => listeners.delete(handler);
}

export async function syncStoreKey(key, value) {
  writeLocalMap(`store:${key}`, value);
  notifyListeners({ type: "sync", key, value });
  return true;
}

export async function insertPoolProfileSupabase(handle, payload) {
  const cleanHandle = normalizeUsername(handle) || String(handle || "").trim();
  const rows = await supabaseRest("pool_profiles", "POST", {
    handle: cleanHandle,
    payload: payload || {}
  });
  return Array.isArray(rows) ? rows[0] : rows;
}

export async function listPoolProfilesSupabase(limit = 100) {
  return supabaseRest(
    "pool_profiles",
    "GET",
    null,
    `?order=created_at.desc&limit=${Number(limit) || 100}`
  );
}

export async function upsertMatchSupabase({ aHandle, bHandle, matchCode, score = 70, payload = {} }) {
  const rows = await supabaseRest("matches", "POST", {
    a_handle: normalizeUsername(aHandle),
    b_handle: normalizeUsername(bHandle),
    match_code: normalizeMatchCode(matchCode),
    score: Number(score) || 70,
    payload
  });
  return Array.isArray(rows) ? rows[0] : rows;
}

export async function sendMatchMessageSupabase({ matchId, senderHandle, body }) {
  const rows = await supabaseRest("match_messages", "POST", {
    match_id: matchId,
    sender_handle: normalizeUsername(senderHandle) || "guest",
    body: String(body || "").slice(0, 500)
  });
  return Array.isArray(rows) ? rows[0] : rows;
}

export async function submitSpotlightRequestSupabase(req) {
  const rows = await supabaseRest("spotlight_requests", "POST", {
    handle: normalizeUsername(req.handle) || String(req.handle || ""),
    amount: Number(req.amount) || 50,
    hours: Number(req.hours) || 1,
    ref_code: String(req.refCode || "").trim(),
    status: req.status || "pending",
    expires_at: req.expiresAt ? new Date(req.expiresAt).toISOString() : null,
    payload: req
  });
  return Array.isArray(rows) ? rows[0] : rows;
}

export async function submitSafetyReportRemote({ matchId, reason, note = "", sessionId = "anon" }) {
  const reports = [...readLocalMap("reports", [])];
  const entry = {
    id: `cloud_rep_${Date.now()}`,
    matchId: matchId || null,
    reason: String(reason || "Safety concern").slice(0, 160),
    note: String(note || "").slice(0, 300),
    sessionId,
    createdAt: new Date().toISOString()
  };
  reports.unshift(entry);
  writeLocalMap("reports", reports.slice(0, 200));

  try {
    await supabaseRest("safety_reports", "POST", {
      match_id: null,
      reason: entry.reason,
      note: entry.note
    });
  } catch (_) {}
  return entry;
}

export async function recordBlockedPairSupabase(aHandle, bHandle) {
  const key = pairKey(aHandle, bHandle);
  const rows = await supabaseRest("blocked_pairs", "POST", { pair_key: key });
  return Array.isArray(rows) ? rows[0] : rows;
}