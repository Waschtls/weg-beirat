# WEG Beirat – Vorgänge-Board

Kanban-Board des Verwaltungsbeirats der WEG Friedrich-Ebert-Str. 13–15a, Augsburg.
Läuft als Web-App auf GitHub Pages und lässt sich auf dem iPhone über Safari mit „Teilen → Zum Home-Bildschirm“ als App ablegen.

## Funktionen
- Vorgänge als Karten in Spalten (Offen, In Arbeit, Entschieden, Beobachten, Erledigt), per Ziehen verschiebbar; am iPhone Karte kurz halten, dann ziehen
- Board- und Listenansicht (Liste sortierbar nach Nr, Thema, Status, Frist)
- Größer/kleiner zoomen (−/+, Zwei-Finger-Zoom am iPhone, Strg/⌘ + Mausrad), kompakte Karten bei kleinem Zoom
- Spracheingabe: „Einsprechen“ legt einen neuen Vorgang per Diktat an, Mikrofon-Knopf in jedem Textfeld (Web Speech API, Deutsch); ohne Browser-Unterstützung Diktat über die iPhone-Tastatur
- Aufgeräumtes Layout: schmale Kopfzeile, Bereiche als Leiste unten (iPhone) bzw. oben (Rechner), Filter/Größe/Teilen unter „Ansicht“, Knöpfe für Neu und Einsprechen unten rechts
- Design Automatisch / Hell / Dunkel (Knopf oben rechts)
- Bereiche Board, Liste, Beschlüsse, Versammlung, Auswertung
- Beschluss-Tracker: Beschlüsse mit Jahr, TOP, Wortlaut, Umsetzungsstand, Frist, verknüpftem Vorgang, Fotos/PDFs; neuer Beschluss direkt aus Foto oder Datei; Bericht teilen
- Versammlung: Vorgänge vormerken, Beschlussvorschläge, Antragsliste samt Bericht zu offenen Beschlüssen teilen
- Auswertung: Antwortzeiten der Verwaltung, unbeantwortete Anfragen, überschrittene Fristen, Verlauf je Monat
- Je Vorgang: Angebotsvergleich (günstigstes markiert, Empfehlung des Beirats) und Fotos/PDFs (Supabase Storage, Bucket `anhaenge`)
- Zusammenführen: im Vorgang „Zusammenführen …“ oder in der Liste „Auswählen“; Verlauf, Tags, Angebote, Anhänge, Beschlüsse wandern in den bleibenden Vorgang, der andere wird ausgeblendet (`merged_into`), 15 s rückgängig; Hinweis auf mögliche Duplikate
- Glocke oben rechts mit Zahl: Vorgänge, die der Abendcheck neu angelegt oder ergänzt hat; Antippen springt zum Vorgang
- Tags je Vorgang, Filterleiste mit allen Tags
- Responsiv im Hoch- und Querformat
- Eigene Spalten anlegen, umbenennen, einfärben, verschieben, löschen (nur leere)
- Frist, Zuständigkeit, Stand, Quelle und Verlauf je Vorgang; überfällige Fristen rot
- Teilen einzelner Vorgänge oder der (gefilterten) Übersicht: iPhone-Teilen-Menü, Text kopieren, WhatsApp, E-Mail
- Live-Aktualisierung über Supabase Realtime, offline-fähige App-Hülle (Service Worker)

## Technik
- `index.html` – die komplette App (ohne Build-Schritt)
- `config.js` – Supabase-URL und publishable Key
- `vendor/supabase.js` – Supabase-JS-Client
- `sw.js`, `manifest.webmanifest`, `icons/` – PWA
- Datenbank: Supabase-Projekt `weg-beirat` (eu-central-1), Tabellen `vorgaenge` (inkl. `tags text[]`) und `board_config`, Schema in `supabase/schema.sql`

## Pflege durch Claude
Die geplante Aufgabe „WEG Abendcheck“ wertet jeden Abend das Beirats-Postfach aus und schreibt neuen Stand direkt in die Tabelle `vorgaenge`.

## Sicherheit
Die App läuft bewusst **ohne Login**: Wer die Adresse kennt, kann alle Vorgänge lesen und bearbeiten.
Die Seite ist für Suchmaschinen gesperrt (`noindex`), das ist aber kein Schutz.
Soll das enger werden, lässt sich ein Login per E-Mail-Link (Supabase Auth) mit freigegebenen Adressen nachrüsten.
