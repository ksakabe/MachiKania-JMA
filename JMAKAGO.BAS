
USEGRAPHIC
USECLASS WGET, JSON, STRING, CKNJ12
USEVAR URL$
USEVAR T0$, T1$
USEVAR W0$, W1$

REM Set URL. Code 460100 is KAGOSHIMA
URL$="https://www.jma.go.jp/bosai/forecast/data/forecast/460100.json"

REM Get weather JSON data from JMA
T$=WGET::FORSTRING$(URL$)

REM Create JSON object
J=NEW(JSON, T$)

REM Set elements name.
X$="[0].timeSeries[0].areas[0]"

REM GET Area name from JSON data.
A$=J.SQUERY$(x$+".area.name")

REM Date and weather data from JSON data.
T0$=J.SQUERY$("[0].timeSeries[0].timeDefines[0]")
T1$=J.SQUERY$("[0].timeSeries[0].timeDefines[1]")
W0$=J.SQUERY$(X$+".weathers[0]")
W1$=J.SQUERY$(X$+".weathers[1]")

REM Create CKNJ12 object
K=New(CKNJ12,"UTF-8")

REM Display area name.
POINT 0, 0 : K.GPRT(A$,7,0)

REM Create the weather string to display.
W$ =     T0$(0,10)+" "+W0$+chr$($0d)
W$ = W$ +T1$(0,10)+" "+W1$

REM Remove full-width spaces
S = NEW(STRING, W$)
W$ = S.REPLC$("　", "")

REM Display weather.
POINT 0,13 : K.GPRT(W$,3,0)

WHILE KEYS()=0:WEND
END
