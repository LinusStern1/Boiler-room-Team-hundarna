# ADR-001: Zon topologi, Linjär topologi.

**Status:** Beslutad  
**Datum:** 5-10-2026
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed

## Kontext
I början av grupparbetet fick vi klura och pratade mycket om Topologi inom system och nätverk, Vilket är säkrast och hur ska vi hantera information. Mycket av detta i efterhand har redan bestämts åt oss men är värt att ta fram.

## Övervägda alternativ
### A. virtuel stjärn topologi
- **Fördel:** Central log server och möjligheten att kommunisera med den är inte hindrad av andra servrar. 
- **Nackdel:** att växa den virtuella stjärn topologin är svårt eftersom vi har tilldelat adresser manuellt.

### B. virtuel linjär topologi.
- **Fördel:** Att ha servrarna i en kedja ökar säkerheten då en som vill nå databasen måste ta sig igenom flera lager.
- **Nakdel:** skulle en server i kedjan förlora sin åtkomst skulle alla servrar efter i kedjan bli påverkade.

## Beslut
Vi har valt **A** då det var en förutsättning enlight instuderingsmaterial och även det bästa valet i våra egna diskutioner.

## Konsekvenser
- Positivt: Enkelt att sätta upp och all information passar till studierna.
- Negativt: Kräver mycket arbete av personen som blivit givet servern för att den ska vara konfigurerad rätt.
- Uppföljning: Konfigurationen ska fungera enligt [`testfall.sh`](../script/testfall.sh)


# ADR-002: AI-Användnings nivå

**Status:** Beslutad  
**Datum:** 5-10-2026  
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed

## Kontext
Användningen av AI är ett viktigt verktyg om vi vill komma ikap med modern teknik och därför kan vi inte helt avså från användningen av AI. Vad vi kan göra är försöka använda AI för att förbättra oss själva med regelverk och förståelse.

## Övervägda alternativ
### A. Obegränsad användning.
- **Fördel:** hastigheten fördublas och allt blir klart snabbt.
- **Nakdel:** Ingen förstår varför något fungerar eller inte fungerar.
- **Nakdel:** AI har begränsad användning om dagen eller ökade kostnader.

### B. AI som assistent.
- **Fördel:** Göra mallar och snabbt sammanfatta information.
- **Nakdel:** Potentionallitet för missinformation genom "Hallucinations" eller dålig context.

### C. Avstå från AI användning.
- **Fördel:** Data, Templates och all information går igenom oss.
- **Nakdel:** Vi kommer att förlora hastighet och tempot beror helt på teamets egna förståelse.

## Beslut
Vi har valt beslutet **B**, för att om vi inte använder AI alls kommer vi falla bakom, däremot om vi använder den till allt kommer vi inte förstå problemen som uppstår och kan därför inte lösa dem.
**Alternativ: C och A** valdes därför bort eftersom AI varken kan göra allt åt oss eller helt avstås på grund av dess potentiella positiva aspekter som hastighet.

## Konsekvenser
- Positivt: Ökad arbets hastighet.
- Negativt: Det är upp till varje person att vara ärlig om sin AI användning.
- Uppföljning: [Genom dokumentation](AI-Användning.md)