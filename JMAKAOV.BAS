USEGRAPHIC
USECLASS WGET, JSON, STRING, CKNJ12
USEVAR URL$
USEVAR RDT$, TA$, OV$

URL$="https://www.jma.go.jp/bosai/forecast/data/overview_forecast/460100.json"

T$=WGET::FORSTRING$(URL$)

J=NEW(JSON, T$)

RDT$= J.SQUERY$(".reportDatetime")
RDT$= STRFTIME$("%Y-%m-%d %H:%M:%S", RDT$)
TA$ = J.SQUERY$(".targetArea")
OV$ = J.SQUERY$(".text")

S = NEW(STRING, OV$)
C$=CHR$($D)
OV$ = S.REPLC$("\n", C$)

K=NEW(CKNJ12,"UTF-8")
POINT 0,  0 : K.GPRT(RDT$, 7, 0)
POINT 0, 13 : K.GPRT(TA$, 3, 0)
POINT 0, 26 : K.GPRT(OV$, 7, 0)

WHILE KEYS()=0:WEND

END
