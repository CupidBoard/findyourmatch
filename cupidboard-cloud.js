id: `cloud_rep_${Date.now()}`,
    matchId: matchId || "",
    reason: String(reason || "Safety concern").slice(0, 160),
    sessionId: sessionId || "anon",
    createdAt: new Date().toISOString()
  };
  reports.unshift(entry);
  writeLocalMap("reports", reports// CupidBoard Cloud Bridge — Phase 2 Safety & Moderation Hardening
// Drop-in module imported by inde
  if (config.endpoint) {
    await postJson("/reports", entry);
  }

  return { ok: true, reportId: entry.id };
}x.html as ./cupidboard-cloud.js.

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
  apiKey: "",
  rateLimitWindowMs: 30000,
  maxCodeAttempts: 5
};

let config = { ...DEFAULT_CONFIG };
let onlineCount = 1;

function normalizeCode(code) {
  return String(code || "").trim().toUpperCase();
}

function pairKey(aHandle, bHandle) {
  return [String(aHandle || "").trim().toLowerCase(), String(bHandle || "").trim().toLowerCase()]
    .sort()
    .join("::");
}

function readLocalMap(key, fallback) {
  const fullKey = STORAGE_PREFIX + key;
  if (memoryStore.has(fullKey)) return memoryStore.get(fullKey);
  try {
    const raw = window.localStorage.getItem(fullKey);
    if (!raw) return fallback;
    const parsed = JSON.parse(raw);
    memoryStore.set(fullKey, parsed);
    return parsed;
  } catch (_) {
    return fallback;
  }
}

function writeLocalMap(key, value) {
  const fullKey = STORAGE_PREFIX + key;
  memoryStore.set(fullKey, value);
  try {
    window.localStorage.setItem(fullKey, JSON.stringify(value));
  } catch (_) {}
}

async function postJson(path, body) {
  const base = String(config.endpoint || "").replace(/\/+$/, "");
  const headers = { "Content-Type": "application/json" };
  if (config.apiKey) headers.Authorization = `Bearer ${config.apiKey}`;
  const res = await fetch(`${base}${path}`, {
    method: "POST",
    headers,
    body: JSON.stringify(body || {})
  });
  if (!res.ok) {
    throw new Error(`Cloud POST ${path} failed (${res.status})`);
  }
  const text = await res.text().catch(() => "");
  if (!text) return {};
  try {
    return JSON.parse(text);
  } catch (_) {
    return {};
  }
}

function notifyListeners(event) {
  for (const fn of listeners) {
    try {
      fn(event);
    } catch (_) {}
  }
}

export async function insertPoolProfileSupabase(handle, payload) {
  const cleanHandle = String(handle || "").trim();
  if (!cleanHandle) throw new Error("Handle is required");

  const res = await fetch(`${SUPABASE_CONFIG.restBase}/pool_profiles?on_conflict=handle`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "resolution=merge-duplicates,return=representation"
    },
    body: JSON.stringify({ handle: cleanHandle, payload: payload || {} })
  });

  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST pool_profiles failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }

  const text = await res.text().catch(() => "");
  if (!text) return [];
  try {
    return JSON.parse(text);
  } catch (_) {
    return [];
  }
}

export async function listPoolProfilesSupabase(limit = 50) {
  const safeLimit = Math.max(1, Math.min(200, Number(limit) || 50));
  const res = await fetch(
    `${SUPABASE_CONFIG.restBase}/pool_profiles?select=id,handle,payload,created_at&order=created_at.desc&limit=${safeLimit}`,
    {
      headers: {
        apikey: SUPABASE_CONFIG.publishableKey,
        Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`
      }
    }
  );
  if (!res.ok) {
    throw new Error(`Supabase REST GET pool_profiles failed (${res.status})`);
  }
  return res.json();
}

export async function upsertMatchSupabase(matchRecord) {
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/matches?on_conflict=match_code`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "resolution=merge-duplicates,return=representation"
    },
    body: JSON.stringify(matchRecord || {})
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST matches failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  const text = await res.text().catch(() => "");
  if (!text) return [];
  try {
    return JSON.parse(text);
  } catch (_) {
    return [];
  }
}

export async function sendMatchMessageSupabase({ matchId, senderHandle, body }) {
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/match_messages`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify({
      match_id: matchId,
      sender_handle: String(senderHandle || "Guest").trim(),
      body: String(body || "").trim()
    })
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST match_messages failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  const text = await res.text().catch(() => "");
  if (!text) return [];
  try {
    return JSON.parse(text);
  } catch (_) {
    return [];
  }
}

export async function listMatchMessagesSupabase(matchId, limit = 100) {
  if (!matchId) return [];
  const safeLimit = Math.max(1, Math.min(200, Number(limit) || 100));
  const res = await fetch(
    `${SUPABASE_CONFIG.restBase}/match_messages?match_id=eq.${encodeURIComponent(matchId)}&select=id,match_id,sender_handle,body,created_at&order=created_at.asc&limit=${safeLimit}`,
    {
      headers: {
        apikey: SUPABASE_CONFIG.publishableKey,
        Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`
      }
    }
  );
  if (!res.ok) {
    throw new Error(`Supabase REST GET match_messages failed (${res.status})`);
  }
  return res.json();
}

export async function insertSuggestionSupabase({ author, category, title, details, votes = 1 }) {
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/suggestions`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify({
      author: String(author || "Anonymous").trim() || "Anonymous",
      category: String(category || "Segment Format").trim(),
      title: String(title || "").trim(),
      details: String(details || "").trim(),
      votes: Number(votes) || 1
    })
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST suggestions failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  return res.json();
}

export async function insertShoutoutSupabase({ name, tierLabel, amount, refCode, message }) {
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/shoutouts`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify({
      name: String(name || "Anonymous").trim(),
      tier_label: String(tierLabel || "🥐 Pastry + Latte").trim(),
      amount: amount ? Number(amount) : null,
      ref_code: String(refCode || "").trim(),
      message: String(message || "").trim(),
      status: "pending"
    })
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST shoutouts failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  return res.json();
}

export async function submitSpotlightRequestSupabase(requestPayload) {
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/spotlight_requests`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "return=representation"
    },
    body: JSON.stringify(requestPayload || {})
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST spotlight_requests failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  const text = await res.text().catch(() => "");
  if (!text) return [];
  try {
    return JSON.parse(text);
  } catch (_) {
    return [];
  }
}

export async function recordBlockedPairSupabase(aHandle, bHandle) {
  const key = pairKey(aHandle, bHandle);
  if (!key || key === "::") throw new Error("Both handles are required to block a pair");
  const res = await fetch(`${SUPABASE_CONFIG.restBase}/blocked_pairs?on_conflict=pair_key`, {
    method: "POST",
    headers: {
      apikey: SUPABASE_CONFIG.publishableKey,
      Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`,
      "Content-Type": "application/json",
      Prefer: "resolution=merge-duplicates,return=representation"
    },
    body: JSON.stringify({ pair_key: key })
  });
  if (!res.ok) {
    const detail = await res.text().catch(() => "");
    throw new Error(`Supabase REST POST blocked_pairs failed (${res.status})${detail ? `: ${detail}` : ""}`);
  }
  return { ok: true, pairKey: key };
}

export async function fetchPublicSegmentSnapshot() {
  const headers = {
    apikey: SUPABASE_CONFIG.publishableKey,
    Authorization: `Bearer ${SUPABASE_CONFIG.publishableKey}`
  };

  const safeGet = async (path) => {
    try {
      const res = await fetch(`${SUPABASE_CONFIG.restBase}/${path}`, { headers });
      if (!res.ok) return null;
      return await res.json();
    } catch (_) {
      return null;
    }
  };

  const [matches, suggestions, shoutouts, blockedPairs] = await Promise.all([
    safeGet("matches?select=id,a_handle,b_handle,match_code,score,payload,created_at&order=created_at.desc&limit=100"),
    safeGet("suggestions?select=id,author,category,title,details,votes,created_at&order=created_at.desc&limit=100"),
    safeGet("shoutouts?select=id,name,tier_label,amount,ref_code,message,status,duration_hours,expires_at,created_at&status=eq.approved&order=created_at.desc&limit=50"),
    safeGet("blocked_pairs?select=pair_key&limit=500")
  ]);

  return { matches, suggestions, shoutouts, blockedPairs };
}

export function startOnlineSync({ sessionId, onSnapshot, intervalMs = 8000 } = {}) {
  let stopped = false;

  const tick = async () => {
    if (stopped) return;
    if (sessionId) {
      await heartbeatPresence(sessionId).catch(() => {});
    }
    if (typeof onSnapshot === "function") {
      const snap = await fetchPublicSegmentSnapshot();
      if (!stopped && snap) onSnapshot(snap);
    }
  };

  tick();
  const timer = setInterval(tick, Math.max(3000, Number(intervalMs) || 8000));

  return () => {
    stopped = true;
    clearInterval(timer);
  };
}

export const ready = true;

export function configureCloud(nextConfig = {}) {
  config = { ...DEFAULT_CONFIG, ...nextConfig };
}

export function isEnabled() {
  return Boolean(config.endpoint);
}

export function subscribeEvents(fn) {
  listeners.add(fn);
  return () => listeners.delete(fn);
}

export async function heartbeatPresence(sessionId) {
  const now = Date.now();
  const presence = { ...readLocalMap("presence", {}) };
  const key = String(sessionId || "anon").trim().toLowerCase();
  if (key.startsWith("acct:")) {
    const handle = key.slice(5);
    for (const existingKey of Object.keys(presence)) {
      if (
        existingKey.startsWith("sess_") ||
        existingKey.endsWith(`::${handle}`) ||
        existingKey === `guest:${handle}`
      ) {
        delete presence[existingKey];
      }
    }
  }
  presence[key] = now;
  for (const [id, ts] of Object.entries(presence)) {
    if (now - Number(ts || 0) > 15000) delete presence[id];
  }
  writeLocalMap("presence", presence);
  onlineCount = Math.max(1, Object.keys(presence).length);

  if (config.endpoint) {
    try {
      const data = await postJson("/presence", { sessionId: key, ts: now });
      if (typeof data?.onlineCount === "number") {
        onlineCount = Math.max(1, data.onlineCount);
      }
    } catch (_) {}
  }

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
  if (config.endpoint) {
    await postJson("/sync", { key, value, ts: Date.now() });
  }
  notifyListeners({ type: "sync", key, value });
  return true;
}

export async function verifyMatchCodeRemote({ matchId, code, sessionId }) {
  const normalized = normalizeCode(code);
  const now = Date.now();
  const attemptsMap = { ...readLocalMap("code_attempts", {}) };
  const record = attemptsMap[sessionId] || { count: 0, lockedUntil: 0 };

  if (record.lockedUntil > now) {
    return {
      ok: false,
      rateLimited: true,
      retryAfterSeconds: Math.ceil((record.lockedUntil - now) / 1000),
      reason: "Too many attempts. Please wait before retrying."
    };
  }

  if (config.endpoint) {
    return postJson("/verify-code", { matchId, code: normalized, sessionId });
  }

  const matches = readLocalMap("store:cupid_live_matches", []);
  const target = Array.isArray(matches)
    ? matches.find((m) => (!matchId || m.id === matchId) && normalizeCode(m.matchCode) === normalized)
    : null;

  if (!target) {
    record.count += 1;
    if (record.count >= config.maxCodeAttempts) {
      record.lockedUntil = now + config.rateLimitWindowMs;
      record.count = 0;
    }
    attemptsMap[sessionId] = record;
    writeLocalMap("code_attempts", attemptsMap);
    return { ok: false, reason: "Invalid match code." };
  }

  delete attemptsMap[sessionId];
  writeLocalMap("code_attempts", attemptsMap);
  return { ok: true, matchId: target.id };
}

export async function blockAndUnmatchRemote({ aHandle, bHandle, matchId, sessionId }) {
  const key = pairKey(aHandle, bHandle);
  const blocked = new Set(readLocalMap("blocked_pairs", []));
  blocked.add(key);
  writeLocalMap("blocked_pairs", Array.from(blocked));

  if (config.endpoint) {
    await postJson("/block-unmatch", { pairKey: key, matchId, sessionId, ts: Date.now() });
  }

  notifyListeners({ type: "blocked", pairKey: key, matchId });
  return { ok: true, pairKey: key };
}

export async function submitSafetyReportRemote({ matchId, reason, sessionId }) {
  const reports = [...readLocalMap("reports", [])];
  const entry = {.slice(0, 200));
