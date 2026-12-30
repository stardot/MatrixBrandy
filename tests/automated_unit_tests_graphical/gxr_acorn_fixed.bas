   10REM ACORN
   20REMON ERROR VDU23,1,1,0;0;0;0;:END
   30MODE1:OFF
   40VDU23,1,0,0;0;0;0;
   50VDU19,2,2;0;
   60x%=640
   70y%=700
   80s%=300
   90GCOL 0,2
  100MOVE x%,y%
  110MOVE x%+2*s%/3,y%
  120PLOT &CD,x%,y%+s%
  130GCOL 0,0
  140MOVE x%,y%-s%/1.5
  150PLOT 0,-s%/2,0
  160PLOT &A9,s%,0
  170MOVE x%,y%-s%/10
  180PLOT 0,-3*s%/4,0
  190PLOT &A9,3*s%/4+4,0:REM This +4 added by M.Fairbank to remove an ambiguity present in old gxr demo code.
  200GCOL 0,2
  210MOVE x%,y%-s%/6
  220PLOT 0,-3*s%/4,0
  230PLOT &A9,3*s%/4+4,0:REM This +4 added by M.Fairbank to remove an ambiguity present in old gxr demo code.
  240MOVE x%,y%-s%
  250PLOT 1,s%/4,-s%/10
  260PLOT &51,-s%/30,-s%/20
  270PLOT 1,-s%/4,s%/8
  280PLOT &51,s%/30,s%/30
  290PLOT &51,-s%/2,s%/16
  300PLOT &51,-s%/50,s%/30
  310*SCREENSAVE gxr_acorn_actual.bmp



