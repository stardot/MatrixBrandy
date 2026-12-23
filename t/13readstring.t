#!sbrandy
10 PRINT "1..5"
20 ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
30 N$="/tmp/brandystr.dat":L$=STRING$(65536,"x")
40 F%=OPENOUT(N$):PRINT#F%,L$,"abc":BPUT#F%,1:BPUT#F%,0:BPUT#F%,0:BPUT#F%,16:BPUT#F%,0:BPUT#F%,"yyyy";
50 BPUT#F%,1:BPUT#F%,255:BPUT#F%,255:BPUT#F%,255:BPUT#F%,255:CLOSE#F%
60 F%=OPENIN(N$):INPUT#F%,a$,b$
70 IF a$=L$ AND b$="abc" THEN PRINT "ok 1" ELSE PRINT "not ok 1"
80 a$="The string that a$ had before":E%=0:ON ERROR E%=ERR:GOTO 100
90 INPUT#F%,a$
100 IF E%=19 THEN PRINT "ok 2" ELSE PRINT "not ok 2"
110 E%=0:ON ERROR E%=ERR:GOTO 130
120 PTR#F%=EXT#F%-5:INPUT#F%,a$
130 IF E%=19 THEN PRINT "ok 3" ELSE PRINT "not ok 3"
140 E%=0:ON ERROR E%=ERR:GOTO 160
150 PTR#F%=EXT#F%:INPUT#F%,a$
160 IF E%<>0 THEN PRINT "ok 4" ELSE PRINT "not ok 4"
170 CLOSE#F%:c$="another string of that length"
180 IF a$="The string that a$ had before" THEN PRINT "ok 5" ELSE PRINT "not ok 5"
190 ON ERROR OFF
