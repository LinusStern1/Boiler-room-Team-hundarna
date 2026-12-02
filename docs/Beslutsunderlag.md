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


# ADR-002: <kort titel på beslutet>

**Status:** Beslutad  
**Datum:** 2026-12-02  
**Beslutsfattare:** <namn i teamet>

## Kontext
<Vilket problem? Vilka krav, klassningar och begränsningar gäller?
Hänvisa till paragraf/avsnitt där det finns.>

## Övervägda alternativ
### A. <alternativ 1>
+ <fördel>  
− <nackdel>

### B. <alternativ 2>
+ <fördel>  
− <nackdel>

## Beslut
Vi väljer <X> eftersom <det avgörande skälet>.  
<Alternativ Y> valdes bort därför att <skäl>. Det hade varit rätt val om <förutsättning>.

## Konsekvenser
- Positivt: ...
- Negativt: ...
- Uppföljning: <hur vi kontrollerar att beslutet fungerar, t.ex. testfall, CTF-flagga>

---
# ADR-NNN: <kort titel på beslutet>

**Status:** Beslutad  
**Datum:** 2026-12-02  
**Beslutsfattare:** <namn i teamet>

## Kontext
<Vilket problem? Vilka krav, klassningar och begränsningar gäller?
Hänvisa till paragraf/avsnitt där det finns.>

## Övervägda alternativ
### A. <alternativ 1>
+ <fördel>  
− <nackdel>

### B. <alternativ 2>
+ <fördel>  
− <nackdel>

## Beslut
Vi väljer <X> eftersom <det avgörande skälet>.  
<Alternativ Y> valdes bort därför att <skäl>. Det hade varit rätt val om <förutsättning>.

## Konsekvenser
- Positivt: ...
- Negativt: ...
- Uppföljning: <hur vi kontrollerar att beslutet fungerar, t.ex. testfall, CTF-flagga>