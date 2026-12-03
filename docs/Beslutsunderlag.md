# ADR-001: Zon topologi, Linjär topologi.

**Status:** Beslutad  
**Datum:** 5-10-2026  
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed  

## Kontext
I början av grupparbetet fick vi klura och pratade mycket om topologi inom system och nätverk, vilket är säkrast och hur vi ska hantera information. Mycket av detta har i efterhand redan styrts av uppgiften, men är värt att motivera.

## Övervägda alternativ

### A. Stjärntopologi 
Fördel: Central logg-/kontrollserver kan nå alla servrar direkt, inte hindrad av andra servrar.
Nackdel: Gör även databasen direkt nåbar från fler punkter, vilket ökar attackytan mot den känsligaste tillgången.

### B. Linjär topologi
Fördel: Att kedja servrarna ökar säkerheten eftersom den som vill nå databasen måste ta sig igenom flera lager.
Nackdel: Förlorar en server i kedjan sin åtkomst påverkas alla servrar efter den i kedjan - även drift och loggning.

### C. Hybrid: linjär för applikationsflödet, stjärnformad för drift/loggning
Fördel: Databasen skyddas av flera lager (Internet -> Webb -> App -> Databas) samtidigt som jump, ctf och loggserver redan betrodda kontrollpunkter behåller enkel, direkt åtkomst för övervakning.
Nackdel: Kräver att varje server konfigureras efter sin roll istället för en enhetlig modell för alla.

## Beslut
Vi har valt C. En ren stjärna (A) skulle göra databasen direkt nåbar från fler punkter, vilket bryter mot kravet på segmentering (MCFFS 2026:11, 4 kap. 11 §) och principen om minsta möjliga åtkomst (Zero Trust, NIST SP 800-207). En ren kedja (B) för allt skulle istället göra drift och loggning sårbar för ett enda avbrott i kedjan, utan att det ger databasen något extra skydd jämfört med hybriden.

Alternativ A och B valdes därför bort som helhetslösningar, deras respektive fördelar användes istället var för sig där de faktiskt löser ett problem. Alternativ A fördel, direkt åtkomst för drift/loggning, alternativ B fördel, flera lager för vägen till databasen.

## Konsekvenser
Positivt: Databasen är skyddad av flera lager, drift och loggning förblir enkla att övervaka och felsöka.
Negativt: Kräver mer arbete av den som konfigurerar en server, eftersom reglerna skiljer sig åt beroende på serverns roll.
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


# ADR-003: Zonindelning efter säkerhetsklass

**Status:** Beslutad
**Datum:** 15-10-2026
**Beslutsfattare:** Ibrahim, Simon, Linus, Mohammed

## Kontext
Miljön innehåller system med mycket olika skyddsbehov. En kunddatabas med personuppgifter, en jump-server som kan administrera allt, en loggserver som ska ge pålitliga bevis, en publik webbserver och arbetsplatser. Vi behövde bestämma hur nätet delas upp och vilka flöden som tillåts mellan delarna. Kunden ska ta över lösningen, så driftpersonalen måste kunna se varför en regel finns innan de ändrar den.

## Klassning
| Zon                    | Klass | Vad skyddas                                            |
|------------------------|-------|--------------------------------------------------------|
| Kunddatabas            | Hög   | Personuppgifter (GDPR), konfidentialitet och riktighet |
| Jump-server            | Hög   | Administrativ åtkomst till hela miljön                 |
| Loggserver             | Hög   | Loggarnas konfidentialitet och integritet              |
| Publik webbserver      | Medel | Tjänstens tillgänglighet och integritet                |
| Arbetsplatser (Klient) | Låg   | Användarkonton och klienter                            |

Loggservern klassades som Hög eftersom den som når loggarna kan radera spåren efter ett intrång. Arbetsplatserna klassades som Låg eftersom de varken lagrar känsliga data eller har administrativa rättigheter. Risken med klienter (till exempel phishing) hanteras genom att de inte når Hög-zoner direkt och att administration bara sker via jump-servern. Den fullständiga motiveringen per zon finns i `Zoner.md`.

## Övervägda alternativ

### A. Platt nätverk med värdbaserade brandväggsregler
Fördel: Enkelt att sätta upp, ingen nätverkssegmentering att underhålla.
Nackdel: En komprometterad klient eller webbserver har direkt nätverksväg till databasen och loggarna. Allt skydd hänger på att varje enskild värd är rätt konfigurerad.

### B. Zoner efter funktion (webb, app, databas) utan klassning
Fördel: Följer hur systemet är byggt och är lätt att rita.
Nackdel: Zonerna säger inget om skyddsbehov. Det går inte att utläsa varför ett flöde är tillåtet, och jump-servern och loggservern får ingen tydlig plats.

### C. Zoner efter skyddsklass (Låg/Medel/Hög)
Fördel: Klassen styr reglerna. Ju högre klass, desto färre och mer kontrollerade vägar in, och ingen lägre zon når en högre direkt.
Nackdel: Kräver att klassningen hålls uppdaterad när miljön ändras, och att flödestabellen följer med.

## Beslut
Vi har valt C. Ett platt nätverk (A) bryter mot kravet på segmentering (MCFFS 2026:11, 4 kap. 11 §) eftersom ett intrång i en Medel- eller Låg-zon direkt ger väg till Hög-zoner. Funktionsindelning utan klassning (B) ger segmentering men ingen grund för att motivera reglerna, vilket gör lösningen svår att ta över och ändra på ett säkert sätt.

Följande principer följer av klassningen:
- Ingen trafik från internet till Hög-zoner.
- Medel- och Låg-zoner (webbserver, arbetsplatser) når inte Hög-zoner direkt, utom den enda port webbservern behöver mot databasen.
- Administration sker bara från jump-servern.
- Loggservern tar emot loggtrafik men initierar inga flöden mot andra zoner.

## Konsekvenser
Positivt: Varje regel går att härleda till en klass och en skyddad tillgång. Databasen och loggarna är inte nåbara från internet eller arbetsplatser.
Negativt: Flödestabellen och `Zoner.md` måste hållas i synk, och en ändrad klass innebär att reglerna ses över.
- Uppföljning: Flödena ska verifieras enligt [`testfall.sh`](../script/testfall.sh)


# ADR-004: Nftables - Default deny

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


# ADR-005: Loggning över TLS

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
