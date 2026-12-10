# WEG Beirat – Vorgänge-Board

Kanban-Board des Verwaltungsbeirats der WEG Friedrich-Ebert-Str. 13–15a, Augsburg.
Läuft als Web-App auf GitHub Pages und lässt sich auf dem iPhone über Safari mit „Teilen → Zum Home-Bildschirm“ als App ablegen.

## Funktionen
- Vorgänge als Karten in Spalten (Offen, In Arbeit, Entschieden, Beobachten, Erledigt), per Ziehen verschiebbar; am iPhone Karte kurz halten, dann ziehen
- Eigene Spalten anlegen, umbenennen, einfärben, verschieben, löschen (nur leere)
- Frist, Zuständigkeit, Stand, Quelle und Verlauf je Vorgang; überfällige Fristen rot
- Teilen einzelner Vorgänge oder der (gefilterten) Übersicht: iPhone-Teilen-Menü, Text kopieren, WhatsApp, E-Mail
- Live-Aktualisierung über Supabase Realtime, offline-fähige App-Hülle (Service Worker)

## Technik
- `index.html` – die komplette App (ohne Build-Schritt)
- `config.js` – Supabase-URL und publishable Key
- `vendor/supabase.js` – Supabase-JS-Client
- `sw.js`, `manifest.webmanifest`, `icons/` – PWA
- Datenbank: Supabase-Projekt `weg-beirat` (eu-central-1), Tabellen `vorgaenge` und `board_config`, Schema in `supabase/schema.sql`

## Pflege durch Claude
Die geplante Aufgabe „WEG Abendcheck“ wertet jeden Abend das Beirats-Postfach aus und schreibt neuen Stand direkt in die Tabelle `vorgaenge`.

## Sicherheit
Die App läuft bewusst **ohne Login**: Wer die Adresse kennt, kann alle Vorgänge lesen und bearbeiten.
Die Seite ist für Suchmaschinen gesperrt (`noindex`), das ist aber kein Schutz.
Soll das enger werden, lässt sich ein Login per E-Mail-Link (Supabase Auth) mit freigegebenen Adressen nachrüsten.
