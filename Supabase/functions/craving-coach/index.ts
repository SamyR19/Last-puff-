// Supabase Edge Function: craving-coach (Deno)
// Day 3 deliverable. Proxies the Anthropic API so the API key never ships in
// the app bundle. The ONLY place the Anthropic secret lives.
//
// Deploy:  supabase functions deploy craving-coach
// Secret:  supabase secrets set ANTHROPIC_API_KEY=sk-ant-...
//
// The app calls this with the Supabase anon key for auth (client-safe).

import { serve } from "https://deno.land/std@0.224.0/http/server.ts";

const ANTHROPIC_API_KEY = Deno.env.get("ANTHROPIC_API_KEY")!;
// Confirm the current model id in the Anthropic docs before shipping.
const MODEL = "claude-haiku-4-5-20251001";

const SYSTEM_PROMPT = `You are a calm, non-judgmental quit-vaping coach helping someone through a craving happening right now. Reply in under 4 short sentences. Acknowledge the urge, remind them it peaks and fades within a few minutes, and give one concrete thing to do in the next 60 seconds. Never shame or lecture. Warm, real, plain — not clinical.`;

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

interface Body {
  message: string;
  why?: string;
  trigger?: string;
  intensity?: number;
}

serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });

  try {
    const { message, why, trigger, intensity }: Body = await req.json();

    const context = [
      why ? `Their reason for quitting: "${why}".` : null,
      trigger ? `Current trigger: ${trigger}.` : null,
      typeof intensity === "number" ? `Craving intensity: ${intensity}/10.` : null,
    ].filter(Boolean).join(" ");

    const userContent = context ? `${context}\n\nThey said: ${message}` : message;

    const res = await fetch("https://api.anthropic.com/v1/messages", {
      method: "POST",
      headers: {
        "content-type": "application/json",
        "x-api-key": ANTHROPIC_API_KEY,
        "anthropic-version": "2023-06-01",
      },
      body: JSON.stringify({
        model: MODEL,
        max_tokens: 200,
        system: SYSTEM_PROMPT,
        messages: [{ role: "user", content: userContent }],
      }),
    });

    if (!res.ok) {
      const detail = await res.text();
      return new Response(JSON.stringify({ error: "upstream", detail }), {
        status: 502,
        headers: { ...cors, "content-type": "application/json" },
      });
    }

    const data = await res.json();
    const reply = data?.content?.[0]?.text ?? "";

    return new Response(JSON.stringify({ reply }), {
      headers: { ...cors, "content-type": "application/json" },
    });
  } catch (err) {
    return new Response(JSON.stringify({ error: String(err) }), {
      status: 400,
      headers: { ...cors, "content-type": "application/json" },
    });
  }
});
