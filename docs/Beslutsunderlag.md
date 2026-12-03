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


# ADR-003: Nftables - Default deny

**Status:** Beslutad
**Datum:** 29-10-2026
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed

## Kontext
Alla server i början hade ingen brandvägg och därför kunde all trafik gå igenom. Detta är inte önskevärt därför att angripare kan röra sig fritt i miljön. Vi vill skydda våra tillgångar och uppfylla Zero Trust principen, inte lita på bara för att den sitter på rätt nät. Brandvägg för varje server behöver installares och endast tillämpa giltig trafik.


## Övervägda alternativ

### A. Default deny
Nftables har in och ut kedjor som bestämmer vilka trafik ska in och ut. Bara flöden i flödestabellen godkänds och resten blockeras.

### B. Defualt allow
All trafik får komma inte och blockeras endast kända dåliga adresser och portar

## Beslut
Vi beslutade alternativ A för att det är lättare tillåta kända servrar än försöka blockera hela världen.

## Konsekvenser
- Positivt: Mängden tillåtna kända trafik är liten och lättare att granska. Mängden som blockeras kan nå oändlig många.
- Positivt: Okända hot stoppas innan vi känner till dem i förväg.
- Positivt: Utgående default deny stoppar en redan komprometterad server ringer hem eller skickar ut data.
- Positivt: Verje rad kan spåras och motiveras varför dem finns.

- Negativt: Loggregeln har `limit rate`, alla trafik som blir blockerad loggas inte.
- Negativt: Internet blockeras och blir svårt att installera paketer.


# ADR-004: Loggning över TLS

**Status:** Beslutad
**Datum:** 5-11-2026
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed

## Kontext
Server skickar sin logg till loggserver in klartext. I en middle man attack kan angripare läsa loggfilen. Det strider också mot MCFFS 2026:11, 4 kap regelverket. Loggar kräver kryptering vid överföring. Vi vill inte lita på ett nät bara för att det är internt (Zero Trust).


## Övervägda alternativ

### A. Skicka logg i clear text över port 514
D5 finns redan nftables och ska ersättas av D8. Därför att detta strider mot regelverket i MCFFS och loggningen kan avläsas.

### B. Ändra till TLS
Ersätta D5 till D8 och kryptera överingen av loggfilen som rsyslog skickar med CA-certifikat. Certifikatet är till att rsyslog jämför med loggservern och om det stämmer då vet den att loggserver är en legitim server.

## Beslut
Vi valde B, rsyslog skickar loggen över TLS på port 6514. D8 ersätts D5 och D5 är borttagen ur flödestabellen.

## Konsekvenser
- Positivt: Överingen av loggfilen är krypterad och man in the middle kan inte läsa filen.
- Negativt: Mer arbetes behöves för att TLS skulle fungrar, räckte inte med endast ändra nftables men behövds installera och konfigurera rsyslog-gnutls och CA-certifikat.
