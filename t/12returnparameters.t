#!sbrandy
PRINT "1..12"
ON ERROR PRINT "not ok, error ";ERR;" at ";ERL:END
DIM M% 15,N% 15,a%%(2)
REM Each kind of RETURN parameter with each kind of variable: 5 goes in, 6 comes out, and the parameter keeps its old value
A%=77:C%=0
B%=5:PROCr0(B%):IF B%=6 AND A%=77 THEN C%+=1
j%=5:PROCr0(j%):IF j%=6 AND A%=77 THEN C%+=1
c&=5:PROCr0(c&):IF c&=6 AND A%=77 THEN C%+=1
k%%=5:PROCr0(k%%):IF k%%=6 AND A%=77 THEN C%+=1
s=5:PROCr0(s):IF s=6 AND A%=77 THEN C%+=1
?N%=5:PROCr0(?N%):IF ?N%=6 AND A%=77 THEN C%+=1
!N%=5:PROCr0(!N%):IF !N%=6 AND A%=77 THEN C%+=1
]N%=5:PROCr0(]N%):IF ]N%=6 AND A%=77 THEN C%+=1
|N%=5:PROCr0(|N%):IF |N%=6 AND A%=77 THEN C%+=1
IF C%=9 THEN PRINT "ok 1" ELSE PRINT "not ok 1"
i%=77:C%=0
B%=5:PROCr1(B%):IF B%=6 AND i%=77 THEN C%+=1
j%=5:PROCr1(j%):IF j%=6 AND i%=77 THEN C%+=1
c&=5:PROCr1(c&):IF c&=6 AND i%=77 THEN C%+=1
k%%=5:PROCr1(k%%):IF k%%=6 AND i%=77 THEN C%+=1
s=5:PROCr1(s):IF s=6 AND i%=77 THEN C%+=1
?N%=5:PROCr1(?N%):IF ?N%=6 AND i%=77 THEN C%+=1
!N%=5:PROCr1(!N%):IF !N%=6 AND i%=77 THEN C%+=1
]N%=5:PROCr1(]N%):IF ]N%=6 AND i%=77 THEN C%+=1
|N%=5:PROCr1(|N%):IF |N%=6 AND i%=77 THEN C%+=1
IF C%=9 THEN PRINT "ok 2" ELSE PRINT "not ok 2"
b&=77:C%=0
B%=5:PROCr2(B%):IF B%=6 AND b&=77 THEN C%+=1
j%=5:PROCr2(j%):IF j%=6 AND b&=77 THEN C%+=1
c&=5:PROCr2(c&):IF c&=6 AND b&=77 THEN C%+=1
k%%=5:PROCr2(k%%):IF k%%=6 AND b&=77 THEN C%+=1
s=5:PROCr2(s):IF s=6 AND b&=77 THEN C%+=1
?N%=5:PROCr2(?N%):IF ?N%=6 AND b&=77 THEN C%+=1
!N%=5:PROCr2(!N%):IF !N%=6 AND b&=77 THEN C%+=1
]N%=5:PROCr2(]N%):IF ]N%=6 AND b&=77 THEN C%+=1
|N%=5:PROCr2(|N%):IF |N%=6 AND b&=77 THEN C%+=1
IF C%=9 THEN PRINT "ok 3" ELSE PRINT "not ok 3"
l%%=77:C%=0
B%=5:PROCr3(B%):IF B%=6 AND l%%=77 THEN C%+=1
j%=5:PROCr3(j%):IF j%=6 AND l%%=77 THEN C%+=1
c&=5:PROCr3(c&):IF c&=6 AND l%%=77 THEN C%+=1
k%%=5:PROCr3(k%%):IF k%%=6 AND l%%=77 THEN C%+=1
s=5:PROCr3(s):IF s=6 AND l%%=77 THEN C%+=1
?N%=5:PROCr3(?N%):IF ?N%=6 AND l%%=77 THEN C%+=1
!N%=5:PROCr3(!N%):IF !N%=6 AND l%%=77 THEN C%+=1
]N%=5:PROCr3(]N%):IF ]N%=6 AND l%%=77 THEN C%+=1
|N%=5:PROCr3(|N%):IF |N%=6 AND l%%=77 THEN C%+=1
IF C%=9 THEN PRINT "ok 4" ELSE PRINT "not ok 4"
r=77:C%=0
B%=5:PROCr4(B%):IF B%=6 AND r=77 THEN C%+=1
j%=5:PROCr4(j%):IF j%=6 AND r=77 THEN C%+=1
c&=5:PROCr4(c&):IF c&=6 AND r=77 THEN C%+=1
k%%=5:PROCr4(k%%):IF k%%=6 AND r=77 THEN C%+=1
s=5:PROCr4(s):IF s=6 AND r=77 THEN C%+=1
?N%=5:PROCr4(?N%):IF ?N%=6 AND r=77 THEN C%+=1
!N%=5:PROCr4(!N%):IF !N%=6 AND r=77 THEN C%+=1
]N%=5:PROCr4(]N%):IF ]N%=6 AND r=77 THEN C%+=1
|N%=5:PROCr4(|N%):IF |N%=6 AND r=77 THEN C%+=1
IF C%=9 THEN PRINT "ok 5" ELSE PRINT "not ok 5"
?M%=77:C%=0
B%=5:PROCr5(B%):IF B%=6 AND(?M%=77) THEN C%+=1
j%=5:PROCr5(j%):IF j%=6 AND(?M%=77) THEN C%+=1
c&=5:PROCr5(c&):IF c&=6 AND(?M%=77) THEN C%+=1
k%%=5:PROCr5(k%%):IF k%%=6 AND(?M%=77) THEN C%+=1
s=5:PROCr5(s):IF s=6 AND(?M%=77) THEN C%+=1
?N%=5:PROCr5(?N%):IF ?N%=6 AND(?M%=77) THEN C%+=1
!N%=5:PROCr5(!N%):IF !N%=6 AND(?M%=77) THEN C%+=1
]N%=5:PROCr5(]N%):IF ]N%=6 AND(?M%=77) THEN C%+=1
|N%=5:PROCr5(|N%):IF |N%=6 AND(?M%=77) THEN C%+=1
IF C%=9 THEN PRINT "ok 6" ELSE PRINT "not ok 6"
!M%=77:C%=0
B%=5:PROCr6(B%):IF B%=6 AND(!M%=77) THEN C%+=1
j%=5:PROCr6(j%):IF j%=6 AND(!M%=77) THEN C%+=1
c&=5:PROCr6(c&):IF c&=6 AND(!M%=77) THEN C%+=1
k%%=5:PROCr6(k%%):IF k%%=6 AND(!M%=77) THEN C%+=1
s=5:PROCr6(s):IF s=6 AND(!M%=77) THEN C%+=1
?N%=5:PROCr6(?N%):IF ?N%=6 AND(!M%=77) THEN C%+=1
!N%=5:PROCr6(!N%):IF !N%=6 AND(!M%=77) THEN C%+=1
]N%=5:PROCr6(]N%):IF ]N%=6 AND(!M%=77) THEN C%+=1
|N%=5:PROCr6(|N%):IF |N%=6 AND(!M%=77) THEN C%+=1
IF C%=9 THEN PRINT "ok 7" ELSE PRINT "not ok 7"
]M%=77:C%=0
B%=5:PROCr7(B%):IF B%=6 AND(]M%=77) THEN C%+=1
j%=5:PROCr7(j%):IF j%=6 AND(]M%=77) THEN C%+=1
c&=5:PROCr7(c&):IF c&=6 AND(]M%=77) THEN C%+=1
k%%=5:PROCr7(k%%):IF k%%=6 AND(]M%=77) THEN C%+=1
s=5:PROCr7(s):IF s=6 AND(]M%=77) THEN C%+=1
?N%=5:PROCr7(?N%):IF ?N%=6 AND(]M%=77) THEN C%+=1
!N%=5:PROCr7(!N%):IF !N%=6 AND(]M%=77) THEN C%+=1
]N%=5:PROCr7(]N%):IF ]N%=6 AND(]M%=77) THEN C%+=1
|N%=5:PROCr7(|N%):IF |N%=6 AND(]M%=77) THEN C%+=1
IF C%=9 THEN PRINT "ok 8" ELSE PRINT "not ok 8"
|M%=77:C%=0
B%=5:PROCr8(B%):IF B%=6 AND(|M%=77) THEN C%+=1
j%=5:PROCr8(j%):IF j%=6 AND(|M%=77) THEN C%+=1
c&=5:PROCr8(c&):IF c&=6 AND(|M%=77) THEN C%+=1
k%%=5:PROCr8(k%%):IF k%%=6 AND(|M%=77) THEN C%+=1
s=5:PROCr8(s):IF s=6 AND(|M%=77) THEN C%+=1
?N%=5:PROCr8(?N%):IF ?N%=6 AND(|M%=77) THEN C%+=1
!N%=5:PROCr8(!N%):IF !N%=6 AND(|M%=77) THEN C%+=1
]N%=5:PROCr8(]N%):IF ]N%=6 AND(|M%=77) THEN C%+=1
|N%=5:PROCr8(|N%):IF |N%=6 AND(|M%=77) THEN C%+=1
IF C%=9 THEN PRINT "ok 9" ELSE PRINT "not ok 9"
k%%=70000000000:PROCr3(k%%):IF k%%=70000000001 THEN PRINT "ok 10" ELSE PRINT "not ok 10"
a%%()=5:PROCa(a%%()):IF a%%(1)=6 THEN PRINT "ok 11" ELSE PRINT "not ok 11"
]M%=77:PROCl:IF ]M%=77 AND a%%(1)=6 THEN PRINT "ok 12" ELSE PRINT "not ok 12"
END
DEF PROCr0(RETURN A%):IF A%>=5 THEN A%+=1:ENDPROC ELSE ENDPROC
DEF PROCr1(RETURN i%):IF i%>=5 THEN i%+=1:ENDPROC ELSE ENDPROC
DEF PROCr2(RETURN b&):IF b&>=5 THEN b&+=1:ENDPROC ELSE ENDPROC
DEF PROCr3(RETURN l%%):IF l%%>=5 THEN l%%+=1:ENDPROC ELSE ENDPROC
DEF PROCr4(RETURN r):IF r>=5 THEN r+=1:ENDPROC ELSE ENDPROC
DEF PROCr5(RETURN?M%):IF ?M%>=5 THEN ?M%+=1:ENDPROC ELSE ENDPROC
DEF PROCr6(RETURN!M%):IF !M%>=5 THEN !M%+=1:ENDPROC ELSE ENDPROC
DEF PROCr7(RETURN]M%):IF ]M%>=5 THEN ]M%+=1:ENDPROC ELSE ENDPROC
DEF PROCr8(RETURN|M%):IF |M%>=5 THEN |M%+=1:ENDPROC ELSE ENDPROC
DEF PROCa(b%%()):b%%(1)+=1:ENDPROC
DEF PROCl:LOCAL ]M%,a%%():DIM a%%(3):a%%(1)=1:]M%=2:ENDPROC
