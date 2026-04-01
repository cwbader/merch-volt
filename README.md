# Volt Merch-Umfrage 🎨

Eine anonyme Umfrage-App für Volt-Merchandise-Wünsche. Gebaut mit **Next.js 14**, **Supabase** und **Tailwind CSS**.

---

## Voraussetzungen

- Ein [Vercel](https://vercel.com)-Konto (kostenlos)
- Ein [Supabase](https://supabase.com)-Konto (kostenlos)
- [Node.js 18+](https://nodejs.org) (nur für lokale Entwicklung)

---

## Schritt 1: Supabase einrichten (5 Minuten)

1. Gehe auf [supabase.com](https://supabase.com) und erstelle ein neues Projekt.
2. Wähle als **Region** `eu-central-1` (Frankfurt) für DSGVO-Konformität.
3. Notiere dir das **Datenbank-Passwort**.
4. Sobald das Projekt erstellt ist, öffne den **SQL Editor** (linkes Menü).
5. Führe folgenden SQL-Befehl aus:

```sql
-- Tabelle erstellen
CREATE TABLE responses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  raw_input VARCHAR(120) NOT NULL,
  normalized VARCHAR(120) NOT NULL,
  category VARCHAR(80) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Index für schnelle Kategorie-Abfragen
CREATE INDEX idx_responses_category ON responses(category);

-- Row Level Security aktivieren
ALTER TABLE responses ENABLE ROW LEVEL SECURITY;

-- Jeder darf neue Einträge erstellen (anonym)
CREATE POLICY "Allow anonymous inserts"
  ON responses FOR INSERT
  WITH CHECK (true);

-- Jeder darf Ergebnisse lesen
CREATE POLICY "Allow public reads"
  ON responses FOR SELECT
  USING (true);
```

6. Gehe zu **Settings → API** und kopiere:
   - `Project URL` (z. B. `https://abc123.supabase.co`)
   - `anon public` Key

---

## Schritt 2: Auf Vercel deployen (3 Minuten)

### Option A: Über GitHub (empfohlen)

1. Lade diesen Ordner in ein **GitHub-Repository** hoch.
2. Gehe auf [vercel.com/new](https://vercel.com/new).
3. Verbinde dein GitHub-Repo.
4. Unter **Environment Variables** füge hinzu:

| Variable | Wert |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | Deine Supabase Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Dein Supabase anon Key |

5. Klicke **Deploy**. Fertig!

### Option B: Über Vercel CLI

```bash
# Vercel CLI installieren
npm i -g vercel

# Im Projektordner:
vercel

# Umgebungsvariablen setzen:
vercel env add NEXT_PUBLIC_SUPABASE_URL
vercel env add NEXT_PUBLIC_SUPABASE_ANON_KEY

# Erneut deployen:
vercel --prod
```

---

## Schritt 3: Lokale Entwicklung (optional)

```bash
# Dependencies installieren
npm install

# .env.local erstellen
cp .env.local.example .env.local
# → Supabase URL und Key eintragen

# Entwicklungsserver starten
npm run dev
```

Die App läuft dann auf `http://localhost:3000`.

---

## Projektstruktur

```
volt-merch-survey/
├── app/
│   ├── layout.js          # Root-Layout mit Metadata
│   ├── page.js            # Hauptseite (Client Component)
│   ├── globals.css         # Tailwind + Custom Styles
│   └── api/
│       ├── responses/
│       │   └── route.js   # POST: Antworten speichern
│       └── results/
│           └── route.js   # GET: Aggregierte Ergebnisse
├── components/
│   ├── Header.js          # Navigation mit Volt-Branding
│   ├── SurveyPage.js      # Eingabeseite
│   └── ResultsPage.js     # Ergebnisseite
├── lib/
│   ├── supabase.js        # Supabase Client
│   └── categorize.js      # Normalisierungs-Engine
├── tailwind.config.js     # Volt-Farben
├── package.json
└── README.md
```

---

## API-Endpunkte

### `POST /api/responses`
Neue Merch-Wünsche speichern.

```json
// Request
{ "items": ["Hoodie", "Trinkflasche", "tshirt"] }

// Response (201)
{ "success": true, "count": 3 }
```

### `GET /api/results`
Aggregierte Ergebnisse abrufen.

```json
// Response (200)
{
  "total_responses": 247,
  "total_categories": 12,
  "categories": [
    { "category": "T-Shirt", "count": 58, "raw_terms": ["tshirt", "T-Shirt", "shirts"] },
    { "category": "Hoodie", "count": 43, "raw_terms": ["Hoodie", "hoodies"] }
  ]
}
```

---

## Kosten

| Service | Free Tier |
|---|---|
| Vercel | 100 GB Bandwidth, Serverless Functions |
| Supabase | 500 MB Datenbank, 50.000 Rows, 2 GB Transfer |

Für eine Umfrage mit einigen tausend Antworten bleibt alles **kostenlos**.

---

## Lizenz

Erstellt für Volt. Frei verwendbar.
