   10 REM Welsh Flag by Richard Russell for BBC BASIC (version 5 or later), 26-Dec-2025
   20 MODE 9 : ORIGIN 240,240: OFF
   30 GCOL 2 : RECTANGLE FILL -100,-60,1000,320
   40 GCOL 7 : RECTANGLE FILL -100,260,1000,320
   50 GCOL 0 : MOVE 480,472
   60 FOR I% = 0 TO 7 : READ a$
   70   FOR J% = 0 TO 15
   80     d$ = LEFT$(a$,5) : a$ = MID$(a$,6) : A% = 0
   90     FOR K% = 0 TO 4
  100       A% += (ASCMID$(d$,K%+1) - &40) * 60^K%
  110     NEXT
  120     DRAW 4*(A% MOD 192), 4*(A% DIV 192 MOD 128) :  A% = A% DIV 24576
  130     DRAW 4*(A% MOD 192), 4*(A% DIV 192 MOD 128)
  140   NEXT
  150 NEXT
  160 ELLIPSE 180,460,15,12 : ELLIPSE FILL 180,460,10,6
  170 GCOL 129 : PLOT 143,400,320
  175 *SCREENSAVE welshFlag_actual.bmp
  180 END
  190
  200 DATA zLbWbY]oa\H^P{YULjzYas[J\I]sT^`O^k^sFceanRBlbYdPPeOA\[gx]@VjNuyfmKhMDkCDhnk[ERxi
  210 DATA Xp@KihVpVgb@tAgFsgBgWbNye_UVbeCIoOf]FlSgJtqzbhbkVcJFK\`{rsQbidInc@pGMaxSdF\Bs_qX
  220 DATA {ZMqTeTyORa[^dViRSzZ]KzI]weCO^Zslz^L`dC`xx{R_MsDn\uLlRWCp`ATXnRLRiihsUNpP_Ms^bII
  230 DATA mKvDLVb^@K_MLqHPrzuEmCPCDvMQ]EjJaRCdZQbB^OS]ACykB@y^j_AlP`[@vTmaAdQeUCPWLBKeBVsH
  240 DATA tMPiJNADpKqglvL^EUwHlM{\GCdsOEIJgiFFrEJDF^`nC{i{yAZtht@TvV@BDDOb@DYeRAWcflB`GkNH
  250 DATA ^PfOHLZjeHXMVZJHBPIKmRIoNr^XENSfilMADVBMO`AcGqUhmEyhd@E_QoDFhtKfDQ^oICEoDqBYzRkA
  260 DATA PnwO@jA_WASxOCAxjf^B{E`HFMmMoI{IITLVdbYMLMijLGJeiP\ksXQ{lydSyj^lX\aZF]FGqx^opYMb
  270 DATA ol`BdcMU^iNqFl`XYDQ_GiHI^V{SoYzUD[YoZfyWfia@YlPRc[NotBa\{c_fdFUfkDA^IjOjZGjqs^Kk
