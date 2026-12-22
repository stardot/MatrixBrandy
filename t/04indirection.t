#!sbrandy
PRINT "1..7"
ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
DIM m% 15
?m%=65:m%?1=2
A%=3 AND ?m%
IF A%=1 THEN PRINT "ok 1" ELSE PRINT "not ok 1"
A%=2 OR ?m%
IF A%=67 THEN PRINT "ok 2" ELSE PRINT "not ok 2"
A%=(255 AND ?m%)
IF A%=65 THEN PRINT "ok 3" ELSE PRINT "not ok 3"
READ ?m%
DATA 5
IF ?m%=5 THEN PRINT "ok 4" ELSE PRINT "not ok 4"
READ ?(m%+8)
DATA 9
IF m%?8=9 THEN PRINT "ok 5" ELSE PRINT "not ok 5"
READ !m%
DATA 1000
IF !m%=1000 THEN PRINT "ok 6" ELSE PRINT "not ok 6"
?m%=1:m%?1=2
SWAP ?m%, ?(m%+1)
IF ?m%=2 AND m%?1=1 THEN PRINT "ok 7" ELSE PRINT "not ok 7"
