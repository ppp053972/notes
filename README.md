# Návod na nasadenie a Git

## 1. Inicializácia projektu
Uistite sa, že máte v projekte nasledujúcu štruktúru:
- `/public/manifest.json`
- `middleware.ts`
- `next.config.mjs`
- `.gitignore`

## 2. Git príkazy
Ak chcete nahrať kód do repozitára, otvorte terminál v priečinku projektu a zadajte:

```bash
git init
git remote add origin https://github.com/ppp053972/notes.git
git add .
git commit -m "Kompletná štruktúra aplikácie PWA"
git branch -M main
git push -u origin main
```

## 3. Nasadenie na Vercel/Cloudflare
1. V platforme (Vercel/Cloudflare) vytvorte nový projekt z existujúceho repozitára.
2. V sekcii **Environment Variables** nastavte:
   - `NEXT_PUBLIC_SUPABASE_URL`: (Vložte z vášho Supabase projektu - Project Settings -> API)
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`: (Vložte z vášho Supabase projektu - Project Settings -> API)
3. Kliknite na **Deploy**.
