#!sbrandy
PRINT "1..6"
ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
q$="abcdefghijkl":a$=q$:a$+=a$
IF a$=q$+"abcdefghijkl" THEN PRINT "ok 1" ELSE PRINT "not ok 1"
b$=STRING$(100,"b")
REM Each of these made 200,000 bytes of strings that were never freed
E%=END:FOR I%=1 TO 1000:a$=LEFT$(b$+b$,200):NEXT
IF END-E%<5000 AND a$=b$+b$ THEN PRINT "ok 2" ELSE PRINT "not ok 2"
E%=END:FOR I%=1 TO 1000:a$=RIGHT$(b$+b$,200):NEXT
IF END-E%<5000 AND a$=b$+b$ THEN PRINT "ok 3" ELSE PRINT "not ok 3"
E%=END:FOR I%=1 TO 1000:a$=MID$(b$+b$,1):NEXT
IF END-E%<5000 AND a$=b$+b$ THEN PRINT "ok 4" ELSE PRINT "not ok 4"
E%=END:FOR I%=1 TO 1000:a$=XLATE$(b$+b$,""):NEXT
IF END-E%<5000 AND a$=b$+b$ THEN PRINT "ok 5" ELSE PRINT "not ok 5"
a$="abc":IF LEFT$(a$,9)+RIGHT$(a$,9)+MID$(a$,1)="abcabcabc" AND a$="abc" THEN PRINT "ok 6" ELSE PRINT "not ok 6"
