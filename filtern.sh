#!/bin/sh
awk -v prioritaet="[$1]" '$1 == prioritaet' todo.txt
