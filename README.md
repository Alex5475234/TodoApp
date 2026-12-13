# TodoApp für APZ – Aufgaben mit Prioritäten

UE Software Engineering · WS 2026/27 · Übung 4 · Gruppe P-05

In [todo.txt](todo.txt) steht pro Zeile eine Aufgabe aus dem APZ-Projekt
(Aufgabenplanung und Zeiterfassung).
Die Priorität steht am Zeilenanfang in eckigen Klammern. Es gibt acht Aufgaben,
davon drei mit hoher, drei mit mittlerer und zwei mit niedriger Priorität.

| Aufruf im Projektordner | Ergebnis |
| --- | --- |
| `sh filtern.sh hoch` | Zeigt die drei Aufgaben mit hoher Priorität. Auch `mittel` und `niedrig` sind möglich. |
| `sh zaehlen.sh` | Zählt die Aufgaben je Priorität und gibt die Gesamtsumme aus. |

Die Skripte benötigen eine Shell und `awk`. Mit `git log --oneline --graph --all`
lässt sich der Ablauf der Übung nachvollziehen.

## 1. Ein neues Projekt erstellen

**Was unterscheidet Working Directory, Staging Area und Repository?**\
Im Arbeitsverzeichnis bearbeite ich die Dateien. Die Staging Area (der Index)
enthält den für den nächsten Commit vorgemerkten Stand. Im Repository speichert
Git die Commits und ihre Verknüpfungen.

**Warum braucht man `git add`?**\
Ein normaler Commit übernimmt den Inhalt des Index. Mit `git add README.md todo.txt`
wurden genau diese beiden Dateien für den ersten Commit ausgewählt. Spätere
Änderungen an ihnen muss man erneut vormerken.

**Welche Informationen enthält ein Commit?**\
Er verweist auf den Projektstand und seine Vorgänger. Außerdem enthält er
Autor, Committer, Zeitangaben und Nachricht. Der erste Commit `91deaa5` hat
keinen Vorgänger.

## 2. Änderungen nachvollziehen

**Was zeigt `git diff` an?**\
Ohne weitere Argumente vergleicht es die verfolgten Dateien im Arbeitsverzeichnis
mit dem Index. In `todo.txt` waren die zwei neuen Aufgaben mit `+` markiert.

**Wie unterscheidet sich `git diff --staged` davon?**\
Es vergleicht den Index mit dem letzten Commit. Nach `git add todo.txt` zeigte
nur noch `git diff --staged` die beiden neuen Zeilen.

**Warum sind aussagekräftige Commit-Nachrichten wichtig?**\
Schon im kurzen Log erkennt man, welcher Commit eine bestimmte Änderung enthält.
So findet man etwa die Zeitkorrektur und das Arbeitspaket in `852553c`.

## 3. Einen Fehler rückgängig machen

**Was unterscheidet `git restore` und `git restore --staged`?**\
`git restore todo.txt` holt den Stand aus dem Index ins Arbeitsverzeichnis.
`git restore --staged todo.txt` setzt den Index auf den letzten Commit zurück.
Die bearbeitete Datei bleibt dabei erhalten.

**Welche Änderungen gehen beim Wiederherstellen verloren?**\
Beim ersten Befehl gehen die noch nicht vorgemerkten Änderungen der Datei
verloren. So kamen die drei versehentlich gelöschten Zeilen zurück. Beim
anschließenden Entfernen aus dem Index blieb der Zusatz „für Aufgabe Q“
in der Datei stehen. Er wurde danach erneut vorgemerkt und in `bed0eed` gespeichert.

## 4. Ein Feature auf einem Branch entwickeln

**Warum verwendet man Branches?**\
Ein Branch ist ein beweglicher Verweis auf einen Commit. Auf `feature-priorities`
konnten die Prioritäten in zwei Schritten ergänzt werden, während `main`
weiter auf die Liste ohne Prioritäten zeigte.

**Was passiert beim Branchwechsel mit den Dateien?**\
`git switch` passt Index und verfolgte Dateien an den Zielbranch an. Lokale
Änderungen können mitkommen. Würden sie überschrieben, bricht Git den Wechsel
normalerweise ab.

**Was bringt ein eigener Feature-Branch?**\
Die Änderungen lassen sich vor der Übernahme getrennt prüfen und testen.
`git diff bed0eed 63b51cf -- todo.txt` zeigt alle fünf neu vergebenen Prioritäten.

## 5. Das Feature integrieren

**Was passiert bei einem Merge?**\
Git integriert die Änderungen des angegebenen Branches in den aktuellen Branch.
Haben sich beide Seiten weiterentwickelt, führt Git ihre Änderungen anhand des
gemeinsamen Ausgangspunkts zusammen und erstellt üblicherweise einen Merge-Commit.

**Was ist ein Fast-Forward-Merge?**\
Seit der Abzweigung hatte es auf `main` keine weiteren Commits gegeben.
Darum konnte Git `main` von `bed0eed` auf `63b51cf` vorrücken. Ein eigener
Merge-Commit war dafür nicht nötig.

**Warum kann der Feature-Branch danach gelöscht werden?**\
Beide Commits sind über `main` erreichbar. `git branch -d feature-priorities`
entfernte nur den Branch-Namen.

## 6. Einen Merge-Konflikt lösen

**Wann entsteht ein Merge-Konflikt?**\
Ein Konflikt entsteht, wenn Git Änderungen nicht eindeutig zusammenführen kann. Hier änderten
`main` und `feature-layout` unabhängig voneinander die erste Zeile der README.

**Wie kennzeichnet Git die widersprüchlichen Änderungen?**\
`git status` meldete `both modified`. In der Datei stand zwischen
`<<<<<<< HEAD` und `=======` der Titel „TodoApp für APZ“. Darunter folgte
„TodoApp – Aufgaben mit Prioritäten“ bis zur Markierung `>>>>>>> feature-layout`.

**Wie wurde der Konflikt gelöst?**\
Beide Titel wurden zur heutigen Überschrift kombiniert und die Markierungen
entfernt. Nach `git add README.md` schloss `git commit` den Merge ab.
`git show --cc 136643d` zeigt die Lösung im Vergleich zu beiden Vorgängern.

## 7. Einen Commit korrigieren

**Wie funktioniert `git revert`?**\
Git wendet die Gegenänderung zu einem Commit an. In `09f533b` war „mittel“
absichtlich als „mittell“ geschrieben. `git revert HEAD` stellte „mittel“ wieder her.

**Warum entsteht dabei ein neuer Commit?**\
Fehler und Korrektur bleiben getrennt nachvollziehbar. Andere können die
Korrektur `ce5d2c5` wie jede andere Änderung übernehmen.

**Was unterscheidet `revert` und `reset`?**\
`revert` ergänzt die Historie. `git reset <Commit>` verschiebt den aktuellen
Branch auf den gewählten Stand und setzt den Index zurück. Mit `--soft` bleibt
der Index erhalten, mit `--hard` wird auch das Arbeitsverzeichnis zurückgesetzt.
Für bereits geteilte Commits ist
`revert` meist die einfachere Wahl.

## 8. Änderungen zwischenspeichern

**Wozu dient `git stash`?**\
`git stash` legt lokale Änderungen an verfolgten Dateien vorübergehend beiseite und
stellt den Stand des letzten Commits wieder her. Neue, noch nicht verfolgte
Dateien nimmt `git stash -u` ebenfalls mit.

**Wann ist das sinnvoll?**\
Vor einem kurzfristigen Branchwechsel, wenn die Arbeit noch unfertig ist.
Die Aufgabe zum Hilfetext lag während des Wechsels zu `feature-layout` im Stash.
Zurück auf `main` wurde sie wiederhergestellt und in `a8ff7c3` gespeichert.

**Was unterscheidet `git stash apply` und `git stash pop`?**\
`apply` behält den Eintrag. `pop` entfernt ihn nach erfolgreicher Anwendung.
Bei einem Konflikt bleibt der Eintrag auch bei `pop` erhalten.

## 9. Mit einem Remote-Repository arbeiten

**Was unterscheidet ein lokales und ein Remote-Repository?**\
Das lokale Repository liegt auf dem eigenen Rechner und erlaubt Commits
auch offline. Das gemeinsame Repository auf GitHub ist hier unter dem Namen
`origin` eingebunden.

**Wie unterscheiden sich `git fetch` und `git pull`?**\
`fetch` aktualisiert unter anderem `origin/main`. Der lokale Branch `main`
bleibt dabei unverändert. `pull` holt die Änderungen und integriert sie
anschließend. So kam der im Webeditor erstellte Test der Löschsperre
(`3537ebc`) mit `git pull --ff-only` in die lokale Liste.

**Was passiert bei `git push`?**\
Git überträgt die fehlenden Objekte und fordert den Server auf, den Zielbranch
zu aktualisieren. So gelangte die lokal ergänzte Prüfung des Paketfortschritts
(`d303966`) auf GitHub.

## 10. Im Team arbeiten

**Wie können mehrere Entwickler gleichzeitig arbeiten?**\
Jeder arbeitet in einer eigenen Kopie auf einem eigenen Branch. Hier starteten
beide Branches bei `d303966`. Nach je zwei Commits und dem Push wurden beide
Änderungen in `main` integriert. Danach wurden beide lokalen Kopien mit
`git pull --ff-only` abgeglichen.

**Wozu dienen Pull Requests bzw. Merge Requests?**\
Sie zeigen die Unterschiede zum Zielbranch und bündeln die Rückmeldungen vor
dem Merge. Bei [#1](https://github.com/Alex5475234/TodoApp/pull/1) wurde der
Filter auch mit einer ungültigen Priorität geprüft. Bei
[#2](https://github.com/Alex5475234/TodoApp/pull/2) ging es unter anderem
darum, ob Leerzeilen das Ergebnis verfälschen.

**Warum sollte `main` stabil bleiben?**\
Alle starten ihre nächste Änderung von diesem Stand aus. Ein Fehler dort
würde auch die Arbeit auf neuen Branches und die Vorführung betreffen.

*Codex führte die Git-Befehle aus und verfasste die Antworten. In Szenario 10
simulierte Codex die Zusammenarbeit mit zwei GitHub-Konten. Die Commits zum
Filter stammen von `Alex5475234`, die zur Zählung von `lapwing934`.*
