# CupidBoard — Deployment Checklist

## Repo Root Layout
```text
cupidboard-repo/
├── index.html
├── Donations_2.jpg
├── cupidboard-cloud.js
└── supabase/
    └── schema.sql
```

## Steps
1. Keep `Donations_2.jpg` right next to `index.html` so the Support QR and fullscreen QR modal load directly.
2. Run `supabase/schema.sql` in the **Supabase SQL Editor** for project `vrrubvmaduzapxkiihoh`.
3. Add your Row Level Security (RLS) policies on all 10 tables before allowing public writes.
4. Push to GitHub and connect **Cloudflare Pages**, **Vercel**, or **Netlify** with `index.html` as the root entry point.