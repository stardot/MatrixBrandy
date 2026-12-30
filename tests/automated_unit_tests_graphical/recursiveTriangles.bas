   10REM BBC BASIC version of a recursive graphic by Ghee Beom Kim
   20REM https://www.facebook.com/photo.php?fbid=10239855079978969
   30REM by Richard Russell, http://rtrussell.co.uk/, 22-Oct-2025
   40REM Native version, should run in ARM BASIC and Matrix Brandy
   50
   60MODE12:OFF
   70ORIGIN 640,512
   80FOR T% = 1 TO 15 : COLOUR T%,(T%*5+75)DIV16*16,(T%*7+105)DIV16*16,0 : NEXT
   90PROCtri(180,0,0,30,TRUE)
  100PROCtri(180,0,0,150,TRUE)
  110PROCtri(180,0,0,270,TRUE)
  111*SCREENSAVE recursiveTriangles_actual.bmp
  120END
  130
  140DEF PROCtri(l,x,y,a,F%) : IF l < 4 ENDPROC
  150LOCAL T%, x1, x2, y1, y2
  160FOR T% = 15 TO 1 STEP -1
  170x1 = x+l*T%/15*COSRAD(a-60) : y1 = y+l*T%/15*SINRAD(a-60)
  180x2 = x+l*T%/15*COSRAD(a+60) : y2 = y+l*T%/15*SINRAD(a+60)
  190GCOL T% : MOVE x,y : MOVE x1,y1 : PLOT 85,x2,y2
  200NEXT
  210x1 = x+l*COSRAD(a-60) : y1 = y+l*SINRAD(a-60)
  220x2 = x+l*COSRAD(a+60) : y2 = y+l*SINRAD(a+60)
  230IF F% THEN
  240l = l * COSRAD30 : a -= 30
  250PROCtri(l, x2, y2, a, TRUE)
  260PROCtri(l, (x1+x2)/2, (y1+y2)/2, a, FALSE)
  270ENDIF
  280GCOL 0 : MOVE x,y : DRAW x1,y1 : DRAW x2,y2 : DRAW x,y
  290ENDPROC
