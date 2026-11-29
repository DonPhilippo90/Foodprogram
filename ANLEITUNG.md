# Kochbuch-App selbst hosten (mit Cloud-Sync)

Ablauf: Datenbank einrichten (10 Min.), Dateien ins Netz stellen (5 Min.), Haushalts-Code festlegen.
Ich konnte weder Supabase noch das Hosting mit deinen Zugangsdaten testen. Die Sync-Logik habe ich mit einer simulierten Datenbank geprüft.

## 1. Datenbank bei Supabase (kostenloser Tarif)
1. Auf supabase.com ein Konto anlegen und ein neues Projekt erstellen (Region z. B. Frankfurt).
2. Links "SQL Editor" öffnen, den Inhalt von `supabase-setup.sql` einfügen und auf "Run" klicken.
3. Zwei Werte kopieren: die "Project URL" und den "Publishable key" (beginnt mit `sb_publishable_`; ältere Projekte haben stattdessen den "anon"-Key). Beides findest du über den Button "Connect" oben im Projekt oder unter Project Settings → API Keys (die URL steht unter Project Settings → Data API).
4. Beide Werte oben in `index.html` eintragen (ganz am Anfang des Skripts):
   `const SUPA_URL='https://DEIN-PROJEKT.supabase.co',SUPA_KEY='sb_publishable_...';`
   Dann müssen Partner und Freunde später nur noch ihren Haushalts-Code eingeben.
   Der Publishable-/anon-Key ist öffentlich gedacht. Den "secret"-Key darfst du hier niemals eintragen. Die Daten sind durch die SQL-Funktionen und den Haushalts-Code geschützt, nicht durch den Key.
   Alternativ lässt du beide Felder leer und trägst die Werte pro Gerät unter ⚙ ein.

## 2. Hosting (eine Variante wählen)
Alle sechs Dateien aus dem Ordner zusammen hochladen: index.html, sw.js, manifest.webmanifest, icon-192.png, icon-512.png.
- GitHub Pages: neues Repository, Dateien hochladen, unter Settings → Pages die Veröffentlichung aktivieren.
- Netlify oder Cloudflare Pages: jeweils Ordner hochladen bzw. Repository verbinden. Beide haben kostenlose Tarife.
Die Seite muss über https laufen (das ist bei allen drei der Fall).

## 3. Einrichten auf den Handys
1. Link im Browser öffnen, oben auf ⚙ tippen, "Code erzeugen", "Speichern & synchronisieren".
2. Den Code sicher notieren und dem Partner schicken. Auf dem zweiten Handy denselben Code eingeben.
3. Freunde bekommen denselben Link, erzeugen aber ihren eigenen Code. Ihre Daten sind dadurch getrennt von deinen.
4. Browser-Menü → "Zur Startseite hinzufügen" bzw. "App installieren".

## Hinweise
- Wer den Code kennt, kann die Daten dieses Haushalts lesen und ändern. Kein Konto, kein Passwort-Reset: Code gut aufbewahren.
- Kostenlose Supabase-Projekte werden nach längerer Inaktivität laut Anbieter pausiert. Dann in Supabase auf "Restore" klicken.
- Wenn du ein Rezept löschst oder abhakst, kommt das bei den anderen beim nächsten Sync an (beim Start, nach Änderungen und über den Sync-Button).
- "Nährwerte schätzen" nutzt eingebaute Durchschnittswerte, bei unbekannten Zutaten die Datenbank Open Food Facts. Das sind Schätzungen. Bitte prüfen.
- Datei-Sicherung (Teilen/Einlesen) funktioniert weiterhin als zusätzliche Sicherung, z. B. in Google Drive.
