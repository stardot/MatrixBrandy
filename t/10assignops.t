#!sbrandy
PRINT "1..8"
ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
REM Statements are run twice as Brandy changes them the first time
FOR I%=1 TO 2:A%=13:A%+=9:A%-=3:A% AND=22:A% OR=5:A% EOR=3:A% DIV=3:A% MOD=4:A%^=3:R%=A%:NEXT
IF R%=8 THEN PRINT "ok 1" ELSE PRINT "not ok 1"
FOR I%=1 TO 2:a%=13:a%+=9:a%-=3:a% AND=22:a% OR=5:a% EOR=3:a% DIV=3:a% MOD=4:a%^=3:R%=a%:NEXT
IF R%=8 THEN PRINT "ok 2" ELSE PRINT "not ok 2"
FOR I%=1 TO 2:a&=13:a&+=9:a&-=3:a& AND=22:a& OR=5:a& EOR=3:a& DIV=3:a& MOD=4:a&^=3:R%=a&:NEXT
IF R%=8 THEN PRINT "ok 3" ELSE PRINT "not ok 3"
FOR I%=1 TO 2:a%%=13:a%%+=9:a%%-=3:a%% AND=22:a%% OR=5:a%% EOR=3:a%% DIV=3:a%% MOD=4:a%%^=3:R%=a%%:NEXT
IF R%=8 THEN PRINT "ok 4" ELSE PRINT "not ok 4"
FOR I%=1 TO 2:a=13:a+=9:a-=3:a AND=22:a OR=5:a EOR=3:a DIV=3:a MOD=4:a^=3:R%=a:NEXT
IF R%=8 THEN PRINT "ok 5" ELSE PRINT "not ok 5"
a%%=-3:a%%^=39:IF a%%=-4052555153018976267 THEN PRINT "ok 6" ELSE PRINT "not ok 6"
DIM a%%(1):a%%(1)=13:a%%(1)^=2:IF a%%(1)=169 THEN PRINT "ok 7" ELSE PRINT "not ok 7"
FOR I%=1 TO 2:a%=9:a%^=0.5:NEXT:IF a%=3 THEN PRINT "ok 8" ELSE PRINT "not ok 8"
