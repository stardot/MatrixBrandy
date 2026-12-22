#!sbrandy
10 REM Whole-array arithmetic must give what the same sum gives for each element
20 PRINT "1..38"
30 ON ERROR PRINT "not ok, error ";ERR;" at line ";ERL:END
40 DIM l&(3),l%(3),l%%(3),l(3),r&(3),r%(3),r%%(3),r(3),c&(3),c%(3),c%%(3),c(3),s$(3),t$(3),m(4)
50 l&()=200,3,7,1:l%()=20,-7,300,4:l%%()=9,-70000000000,3,5:l()=2.5,-3.25,1000,8
60 r&()=3,2,5,7:r%()=3,2,-5,7:r%%()=3,2,-5,7:r()=3,2,-5,7
70 n&=3:n%=3:n%%=3:n=2.5:T%=0
80 FOR O%=1 TO 6:o$=MID$("+  -  *  /  DIVMOD",O%*3-2,3)
90 FOR A%=1 TO 4:a$=MID$("& % %%  ",A%*2-1,2):IF RIGHT$(a$)=" " THEN a$=LEFT$(a$):IF a$=" " THEN a$=""
100 F%=0
110 FOR B%=1 TO 4:b$=MID$("& % %%  ",B%*2-1,2):IF RIGHT$(b$)=" " THEN b$=LEFT$(b$):IF b$=" " THEN b$=""
120 c()=EVAL("l"+a$+"() "+o$+" r"+b$+"()")
130 FOR I%=0 TO 3:IF ABS(c(I%)-FNs(EVAL("l"+a$+"(I%)"),EVAL("r"+b$+"(I%)")))>1E-9*ABS(c(I%)) THEN F%+=1
140 NEXT
150 c()=EVAL("l"+a$+"() "+o$+" n"+b$)
160 FOR I%=0 TO 3:IF ABS(c(I%)-FNs(EVAL("l"+a$+"(I%)"),EVAL("n"+b$)))>1E-9*ABS(c(I%)) THEN F%+=1
170 NEXT
180 c()=EVAL("n"+a$+" "+o$+" r"+b$+"()")
190 FOR I%=0 TO 3:IF ABS(c(I%)-FNs(EVAL("n"+a$),EVAL("r"+b$+"(I%)")))>1E-9*ABS(c(I%)) THEN F%+=1
200 NEXT:NEXT
210 PROCt(F%=0):NEXT:NEXT
220 REM Results of one sum that are part of another, on either side
230 c%()=l%()+r%()+l%():PROCt(c%(0)=43 AND c%(1)=-12)
240 c()=l()+(r()*2):PROCt(c(0)=8.5 AND c(3)=22)
250 c()=l%%()+(l&()+(l%()+(l()+1))):PROCt(c(0)=232.5 AND c(3)=19)
260 REM Operators that assign
270 c()=l():c()^=2:PROCt(c(0)=6.25 AND c(3)=64)
280 c&()=r&():c&()^=3:PROCt(c&(0)=27 AND c&(1)=8)
290 c%()=l%():c%()+=r&()*2:PROCt(c%(0)=26 AND c%(3)=18)
300 c%()=l%():c%() AND=r%%():PROCt(c%(0)=0 AND c%(2)=296)
310 c%()=5,6.9:PROCt(c%(0)=5 AND c%(1)=6)
320 REM Strings
330 s$()="A","BB","","DDD":t$()="1","","3","4"
340 t$()=(s$()+"-")+("+"+t$()):PROCt(t$(0)="A-+1" AND t$(1)="BB-+" AND t$(3)="DDD-+4")
350 t$()=s$()+"x"+"y":PROCt(t$(0)="Axy" AND t$(2)="xy")
360 ON ERROR E%=ERR:GOTO 380
370 E%=0:c%()=l%() DIV 0
380 PROCt(E%=18):ON ERROR E%=ERR:GOTO 400
390 E%=0:c%()=l%%()
400 PROCt(E%=20):ON ERROR E%=ERR:GOTO 420
410 E%=0:c()=l()+m()
420 PROCt(E%=6):ON ERROR E%=ERR:GOTO 440
430 E%=0:c()=l()+s$()
440 PROCt(E%=6)
450 END
460 DEF PROCt(ok%):T%+=1:IF ok% THEN PRINT "ok ";T% ELSE PRINT "not ok ";T%
470 ENDPROC
480 REM The sum for one element, all in reals. DIV and MOD drop fractions first, and round towards 0
490 DEF FNs(x,y)
500 IF O%=1 THEN =x+y
510 IF O%=2 THEN =x-y
520 IF O%=3 THEN =x*y
530 IF O%=4 THEN =x/y
540 LOCAL q
550 x=SGN(x)*INT(ABS(x)):y=SGN(y)*INT(ABS(y)):q=SGN(x)*SGN(y)*INT(ABS(x)/ABS(y))
560 IF O%=5 THEN =q ELSE =x-y*q
