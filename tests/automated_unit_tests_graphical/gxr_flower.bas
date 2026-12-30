   10REM FLOWERS
   30MODE1:OFF
   40VDU23,1,0;0;0;0;
   50ellplot=&CD
   60cirplot=&9D
   70PROCflower(640,512,100,30)
   80PROCflower(320,256,50,15)
   90PROCflower(320,768,50,15)
  100PROCflower(960,768,50,15)
  110PROCflower(960,256,50,15)
  115*SCREENSAVE gxr_flower_actual.bmp
  120END
  130 
  140DEFPROCflower(cx%,cy%,sx%,sy%)
  150PROCpetals(3,0)
  160PROCpetals(2,45)
  170PROCpetals(1,22.5)
  180PROCpetals(1,67.5)
  190GCOL0,2
  200MOVEcx%,cy%
  210PLOTcirplot,cx%+sx%/2,cy%
  220ENDPROC
  230 
  240DEFPROCpetals(col%,angle)
  250GCOL0,col%
  260FOR n%=0 TO 3
  270x%=sx%*COS(RAD(90*n%+angle))
  280y%=sx%*SIN(RAD(90*n%+angle))
  290PROCell(cx%+x%,cy%+y%,sx%,sy%,90*n%+angle)
  300NEXT
  310ENDPROC
  320 
  330DEFPROCell(cx%,cy%,maj%,min%,ang%)
  340cosang=COS(RAD(ang%))
  350sinang=SIN(RAD(ang%))
  360maxy%=SQR((min%*cosang)^2+(maj%*sinang)^2)
  370shearx%=(maj%*maj%-min%*min%)*cosang*sinang/maxy%
  380slicew%=maj%*min%/maxy%
  390MOVEcx%,cy%
  400MOVEcx%+slicew%,cy%
  410PLOTellplot,cx%+shearx%,cy%+maxy%
  420ENDPROC

