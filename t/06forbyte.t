#!sbrandy
PRINT "1..5"
ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
DIM b&(7)
b&()=9
FOR b&(1)=1 TO 3:NEXT
IF b&(0)=9 AND b&(2)=9 AND b&(3)=9 AND b&(4)=9 THEN PRINT "ok 1" ELSE PRINT "not ok 1"
N%=0:FOR a&=250 TO 255:N%+=1:NEXT
IF N%=6 THEN PRINT "ok 2" ELSE PRINT "not ok 2"
N%=0:FOR a&=5 TO 0 STEP -1:N%+=1:NEXT
IF N%=6 THEN PRINT "ok 3" ELSE PRINT "not ok 3"
N%=0:FOR a&=0 TO 255 STEP 100:N%+=1:NEXT
IF N%=3 THEN PRINT "ok 4" ELSE PRINT "not ok 4"
S%=0:FOR a&=1 TO 3:S%+=a&:NEXT a&
IF S%=6 THEN PRINT "ok 5" ELSE PRINT "not ok 5"
