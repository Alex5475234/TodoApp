# TodoApp für APZ – Aufgaben mit Prioritäten

UE Software Engineering WS 2026/27 · Übung 4 · Gruppe P-05

Die [TodoApp](https://github.com/Alex5475234/TodoApp) besteht aus einer Aufgabenliste und zwei kleinen Shellskripten zum Filtern und Zählen. Die Aufgaben in [todo.txt](todo.txt) beziehen sich auf das Projekt APZ (Aufgabenplanung und Zeiterfassung).

## 1. Ein neues Projekt erstellen

`git init -b main` legte im Ordner `TodoApp` das Repository an. In `todo.txt` standen anfangs drei Aufgaben zu den Anforderungen, zur Wochenplanung und zur Zeiterfassung.

Zunächst lagen `README.md` und `todo.txt` nur im **Arbeitsverzeichnis** (Working Directory). Dort werden die Dateien bearbeitet. `git status` zeigte beide unter „Untracked files“ an.

Mit `git add README.md todo.txt` kam der Inhalt beider Dateien in die **Staging Area** (Index). Daraus erstellt Git den nächsten Commit. Eine später ergänzte Zeile kommt erst nach erneutem `git add` dazu.

Im **Repository** bleibt der Projektstand über den Commit abrufbar. Ein Commit enthält außerdem Autor, Committer, Zeitangaben, eine Nachricht und Verweise auf seine Vorgänger. Der erste Commit (`91deaa5`) hat noch keinen Vorgänger.

## 2. Änderungen nachvollziehen

Als Nächstes kamen „Zeitbuchung korrigieren“ und „Arbeitspaket Freigabe anlegen“ dazu. Zuerst zeigte `git diff` beide Zeilen mit einem Pluszeichen an. Nach `git add todo.txt` blieb `git diff` leer, weil der Inhalt der Datei jetzt mit dem Index übereinstimmte.

| Befehl | Vergleich | Vor `git add todo.txt` | Danach |
| --- | --- | --- | --- |
| `git diff` | Arbeitsverzeichnis und Index | Zwei neue Zeilen | Keine Ausgabe |
| `git diff --staged` | Index und letzter Commit | Keine Ausgabe | Zwei neue Zeilen |

In `git log --oneline` lässt sich der Commit `852553c` am Text „Zeitkorrektur und Arbeitspaket zur Liste hinzufügen“ erkennen. Bei „Update“ müsste man erst die Änderungen öffnen.

## 3. Einen Fehler rückgängig machen

Beim ersten Versuch wurden die Zeilen 2 bis 4 gelöscht. Im Index standen noch alle fünf Aufgaben. `git restore todo.txt` holte diesen Stand zurück und verwarf damit alle noch nicht vorgemerkten Änderungen an der Datei.

Beim zweiten Versuch sollte der Zusatz „für Aufgabe Q“ in der Datei bleiben, aber vorerst nicht in den nächsten Commit kommen.

    $ git add todo.txt
    $ git status --short
    M  todo.txt
    $ git restore --staged todo.txt
    $ git status --short
     M todo.txt

Das `M` wechselte von der ersten Spalte (Index) in die zweite (Arbeitsverzeichnis). Git setzte nur den Index zurück. In der Datei blieb der Zusatz bis zum nächsten Commit (`bed0eed`) erhalten.

## 4. Prioritäten auf einem eigenen Branch ergänzen

Ein Branch ist ein beweglicher Verweis auf einen Commit. Direkt nach `git branch feature-priorities` zeigten beide Branches auf `bed0eed`. Nach dem Wechsel mit `git switch feature-priorities` rückte bei jedem Commit nur der neue Branch vor.

Zuerst erhielten zwei Aufgaben die Priorität `[hoch]` (`3e53cbd`). Im zweiten Commit (`63b51cf`) bekamen die Wochenplanung und das Arbeitspaket die Priorität `[mittel]`, die Dokumentation erhielt `[niedrig]`.

Nach `git switch main` waren in `todo.txt` wieder die fünf Aufgaben ohne Prioritäten zu sehen. Beim Wechsel passt Git die verfolgten Dateien und den Index an den Zielbranch an. Lokale Änderungen können erhalten bleiben. Würde Git sie überschreiben, bricht es den Wechsel normalerweise ab.

Auf dem eigenen Branch ließ sich die Funktion in zwei Schritten entwickeln. Vor der Übernahme konnte man mit `git diff main feature-priorities` alle fünf Zuordnungen zusammen prüfen. Die ursprüngliche Liste auf `main` blieb bis dahin unverändert.

## 5. Die Prioritäten in main übernehmen

Ein Merge übernimmt die Änderungen eines anderen Branches in den aktuellen Branch. Hier war `main` ausgecheckt. Die Option `--ff-only` ließ nur einen Fast-Forward zu.

    $ git merge --ff-only feature-priorities
    Updating bed0eed..63b51cf
    Fast-forward
     todo.txt | 10 +++++-----
     1 file changed, 5 insertions(+), 5 deletions(-)

Auf `main` war seit der Abzweigung kein weiterer Commit entstanden. Git konnte den Verweis daher von `bed0eed` auf `63b51cf` verschieben. Das ist ein **Fast-Forward**. Ein eigener Merge-Commit war dafür nicht nötig.

Die Liste enthielt weiterhin fünf Aufgaben. Die zehn Änderungen in der Ausgabe ergeben sich daraus, dass Git für jede Zeile die alte Fassung entfernt und die neue einfügt. Beide Commits waren nun über `main` erreichbar. Mit `git branch -d feature-priorities` ließ sich der Branch löschen, ohne die Änderungen zu verlieren.

## 6. Einen Merge-Konflikt lösen

Diesmal änderte sich auf beiden Branches dieselbe Zeile in `README.md`. Bei `git merge feature-layout` konnte Git nicht entscheiden, welche Überschrift gelten sollte. `git status` meldete „both modified“. Git markierte die beiden Varianten direkt in der Datei.

    <<<<<<< HEAD
    # TodoApp für APZ
    =======
    # TodoApp – Aufgaben mit Prioritäten
    >>>>>>> feature-layout

Oberhalb der Trennlinie stand die Fassung von `main`, darunter jene von `feature-layout`. Die gemeinsame Überschrift „TodoApp für APZ – Aufgaben mit Prioritäten“ enthält beide Zusätze. Nach dem Entfernen der Markierungen wurde die Datei mit `git add README.md` vorgemerkt und der Merge mit `git commit` abgeschlossen.

Der Merge-Commit `136643d` hat zwei Vorgänger. Mit `git show --cc 136643d` lässt sich die gemeinsame Überschrift mit beiden ursprünglichen Fassungen vergleichen.

## 7. Einen bereits gespeicherten Fehler korrigieren

Im Commit `09f533b` enthielt die Priorität der Wochenplanung absichtlich einen Tippfehler. `git revert HEAD` kehrte die Änderung um. Der Ausschnitt aus `git show ce5d2c5` zeigt die Korrektur.

    -[mittell] Wochenplanung testen
    +[mittel] Wochenplanung testen

Durch den neuen Commit bleiben Fehler und Korrektur nachvollziehbar. Wer die fehlerhafte Version bereits übernommen hat, kann die Korrektur wie jede andere Änderung mit `git pull` nachholen.

`git reset <Commit>` verschiebt den aktuellen Branch auf den gewählten Stand. Mit `--soft` bleiben Index und Arbeitsverzeichnis erhalten. Standardmäßig setzt Git auch den Index zurück. Mit `--hard` werden zusätzlich die von Git verwalteten Dateien im Arbeitsverzeichnis zurückgesetzt.

## 8. Änderungen zwischenspeichern

Ein Stash ist praktisch, wenn man mitten in der Arbeit den Branch wechseln muss. Vor dem Wechsel zu `feature-layout` sicherte `git stash` die Zeile „Hilfetext zur Wochenplanung ergänzen“ ohne Zwischencommit. `git status` zeigte ein sauberes Arbeitsverzeichnis, `git stash list` einen Eintrag.

Zurück auf `main` stellte `git stash pop` die Zeile wieder her und entfernte den Eintrag. Bei einem Konflikt wäre er erhalten geblieben. `git stash apply` behält den Eintrag auch bei erfolgreicher Übernahme. Die sechste Aufgabe ist im Commit `a8ff7c3` enthalten.

## 9. Mit einem Remote-Repository arbeiten

Im lokalen Repository kann man auch offline committen. Das private Repository auf GitHub dient dem Austausch und ist lokal unter dem Namen `origin` eingebunden.

Im GitHub-Webeditor kam die Aufgabe „Löschsperre bei gebuchter Zeit testen“ hinzu (`3537ebc`). `git fetch origin` aktualisierte `origin/main` und ließ den lokalen Branch `main` unverändert. Damit enthielt `origin/main` bereits sieben Aufgaben, die lokale Datei aber noch sechs. Der Unterschied war mit `git diff main origin/main` sichtbar.

`git pull` holt Änderungen und integriert sie in den aktuellen Branch. Danach waren auch lokal sieben Aufgaben vorhanden. Die achte Aufgabe „Fortschritt des Arbeitspakets prüfen“ entstand lokal (`d303966`). `git push` übertrug die fehlenden Git-Objekte und aktualisierte `main` auf GitHub.

## 10. Zusammenarbeit über Pull Requests

Für die Simulation kamen zwei GitHub-Konten mit je einer lokalen Kopie zum Einsatz. Beide Branches gingen von `d303966` aus. So ließen sich Filter und Zählfunktion unabhängig entwickeln und nach jeweils zwei Commits auf GitHub übertragen.

| Pull Request | Aufruf | Ergebnis der Prüfung |
| --- | --- | --- |
| [#1](https://github.com/Alex5475234/TodoApp/pull/1) · Alex5475234 | `sh filtern.sh hoch` | Drei Treffer. Bei `dringend` erscheint ein Aufrufhinweis. |
| [#2](https://github.com/Alex5475234/TodoApp/pull/2) · lapwing934 | `sh zaehlen.sh` | 3 hoch, 3 mittel, 2 niedrig. Leerzeilen zählen nicht mit. |

Im Pull Request lassen sich die Änderungen mit dem Zielbranch vergleichen und Rückmeldungen vor dem Merge festhalten. Die Prüfung erfolgte jeweils über das andere Konto. Ein stabiler Hauptbranch ist wichtig, weil neue Branches Fehler aus diesem Stand übernehmen würden.

Nach den beiden Merges (`5082517` und `2a72332`) wurden beide lokalen Kopien mit `git pull --ff-only` auf denselben Stand gebracht.
