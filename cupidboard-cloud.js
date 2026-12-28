// CupidBoard Supabase browser starter.
// Include this after loading Supabase JS v2 from its official CDN.
// This is a module: <script type="module" src="./cupidboard-cloud.js"></script>
// Set your project URL and publishable key below. Never put a service_role key here.

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const SUPABASE_URL = "https://vrrubvmaduzapxkiihoh.supabase.co";
const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_VrTb8O3eRIFn9WT4PBcWGQ_CYNt7PtA";

export const supabase = createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);

export async function ensureGuestSession() {
  const { data: { session } } = await supabase.auth.getSession();
  if (session) return session;
  const { data, error } = await supabase.auth.signInAnonymously();
  if (error) throw error;
  return data.session;
}

export async function savePublicProfile(profile) {
  const session = await ensureGuestSession();
  const row = {
    id: String(profile.id),
    owner_id: session.user.id,
    handle: String(profile.handle || "Guest"),
    avatar: String(profile.avatar || "💘"),
    vibe: String(profile.vibe || ""),
    bio: String(profile.bio || ""),
    ideal_date: String(profile.idealDate || profile.ideal_date || "")
  };
  const { data, error } = await supabase
    .from("cupid_profiles")
    .upsert(row, { onConflict: "id" })
    .select()
    .single();
  if (error) throw error;
  return data;
}

export async function savePrivateProfileDetails(profileId, details) {
  const session = await ensureGuestSession();
  const { error } = await supabase.from("cupid_profile_private").upsert({
    profile_id: String(profileId),
    owner_id: session.user.id,
    details
  }, { onConflict: "profile_id" });
  if (error) throw error;
}

export async function loadPool() {
  await ensureGuestSession();
  const { data, error } = await supabase
    .from("cupid_profiles")
    .select("id,handle,avatar,vibe,bio,ideal_date,created_at")
    .order("created_at", { ascending: false });
  if (error) throw error;
  return data || [];
}

export async function loadMatchHistory() {
  await ensureGuestSession();
  const { data, error } = await supabase
    .from("cupid_matches")
    .select("*")
    .order("matched_at", { ascending: false });
  if (error) throw error;
  return data || [];
}

// Call this from trusted host-only match-making code.
// RLS rejects this insert for ordinary guest accounts.
export async function saveMatch(match) {
  const session = await ensureGuestSession();
  const { data, error } = await supabase.from("cupid_matches").insert({
    id: String(match.id || crypto.randomUUID()),
    user_profile_id: match.userProfileId || null,
    partner_profile_id: match.partnerProfileId || null,
    user_handle: String(match.userHandle || "Guest"),
    user_avatar: String(match.userAvatar || "💘"),
    partner_handle: String(match.partnerHandle || "Match"),
    partner_avatar: String(match.partnerAvatar || "💘"),
    reason: String(match.reason || ""),
    partner_date: String(match.partnerDate || ""),
    score: Number(match.score || 0),
    created_by: session.user.id
  }).select().single();
  if (error) throw error;
  return data;
}

export function subscribeToCommunity(onChange) {
  const channel = supabase.channel("cupidboard-community")
    .on("postgres_changes", { event: "*", schema: "public", table: "cupid_profiles" }, onChange)
    .on("postgres_changes", { event: "*", schema: "public", table: "cupid_matches" }, onChange)
    .on("postgres_changes", { event: "*", schema: "public", table: "cupid_suggestions" }, onChange)
    .subscribe();
  return () => supabase.removeChannel(channel);
}
