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

## Neu in dieser Version
- **Minibilder:** Beim Anlegen oder Bearbeiten eines Gerichts gibt es 50 Bilder zur Auswahl. "Auto" wählt weiterhin passend zum Namen.
- **Einkaufswagen:** Jede Zutat hat die Buttons "Im Wagen" (gelb) und "Schon da" (grün), rot heißt "fehlt noch". "Einkauf abschließen" verschiebt alles aus dem Wagen nach "Schon da". Der Wagen wird mit synchronisiert.
- **40 Standardgerichte** aus rezepte_claude_code.md (Kategorien Frühstück, Mittag/Abendessen, Meal Prep). Sie werden einmalig ergänzt, bestehende Rezepte bleiben unverändert. Gelöschte Gerichte kommen nicht zurück.
- Neue Felder pro Rezept: Kategorie, Dauer, Tags. In der Rezeptliste gibt es einen Kategorie-Filter.
- Nährwerte aus der Datei sind unverändert übernommen (pro Portion × Portionenzahl). Fehlt ein Wert, bleibt er leer und kann mit "Nährwerte schätzen" berechnet werden.
- Zutaten wie "2–3 EL", "Sauce: 4 Knoblauchzehen" oder "(ca. 35 g)" werden für die Einkaufsliste besser erkannt. Zeilen mit "optional" kommen nicht auf die Liste.

Zum Aktualisieren: nur die index.html und die sw.js ersetzen (beim Hochladen auf deinen Hoster). Die Datenbank bleibt unverändert, die SQL-Datei muss nicht erneut ausgeführt werden.

## Korrekturen
- Der Filter "Meal Prep" zeigt nur noch Gerichte der Kategorie Meal Prep (17), ebenso die anderen Filter.
- "Nährwerte schätzen" steht jetzt direkt unter den Nährwert-Feldern im Bearbeiten-Formular und zusätzlich in der Detailansicht eines Gerichts ("Fehlende Nährwerte schätzen", wenn Werte fehlen). Dort wird das Ergebnis sofort gespeichert.

## Drei neue Basisrezepte und Links
- Neu bei den Standardgerichten: DailyBallaststoffe (Meal Prep), Zucchini-Ei-Omelett mit Käse und Buchweizen-Crepe mit Ei+Käse (beide Frühstück). Sie werden einmalig ergänzt, auch bei bestehenden Daten.
- Jedes Rezept hat jetzt ein Feld "Link zum Original" (Bearbeiten-Formular). In der Detailansicht erscheint ein Button, der den Link in einem neuen Tab bzw. in der Instagram-App öffnet. Auf der Rezeptkarte steht bei Instagram-Links ein Chip "📷 Insta".
- Hinterlegt sind bisher: Reel zu H004 (aus der Markdown-Datei) sowie Instagram-Profile bei drei Rezepten (One-Pot, Pizza, Börek) und bei DailyBallaststoffe. Die Profile habe ich aus deinen Screenshots abgelesen, bitte prüfen und bei Bedarf durch den genauen Reel-Link ersetzen.
