#!/bin/sh
set -e
cd "$(dirname "$0")"

awk '
    NF { anzahl[$1]++; gesamt++ }
    END {
        print "Hoch:", anzahl["[hoch]"] + 0
        print "Mittel:", anzahl["[mittel]"] + 0
        print "Niedrig:", anzahl["[niedrig]"] + 0
        print "Gesamt:", gesamt + 0
    }
' todo.txt
