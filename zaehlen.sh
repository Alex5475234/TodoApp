#!/bin/sh
awk 'NF { gesamt++ } END { print "Gesamt:", gesamt + 0 }' todo.txt
