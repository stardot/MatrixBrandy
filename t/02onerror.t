#!sbrandy
REM https://testanything.org/
PRINT "1..4"

ON ERROR PRINT "ok 4 "+REPORT$ : END

PRINT "ok 1"
PROCfoo
PROCblah
PRINT "not ok"

END

DEFPROCfoo
PRINT "ok 2"
ON ERROR LOCAL PRINT "ok 3 "+REPORT$ : ENDPROC
A% = blah%
PRINT "not ok"
ENDPROC
