# Åtgärdslista efter kamratgranskningen (demo vecka 9)

Sammanställning av feedback från tre granskare. Åtgärderna ska vara klara i slutleveransen (steg 2, torsdag 3/12 kl. 23.59).

## 1. Beslutsunderlag (högst prioritet)

**Feedback:** Beslutsunderlaget innehåller bara två beslut, och inget av dem gäller valen som faktiskt skyddar miljön. Topologin motiveras bara med att den är "en förutsättning".

- [X] Lägg till ett beslut för varje viktigt säkerhetsval:
  - [X] Default deny åt båda hållen
  - [X] Loggning över TLS i stället för port 514
  - [X] Zonindelning som följer klassningen i `Zoner.md`
  - [X] Val av topologi, med en riktig motivering
- [X] Ange för varje beslut:
  - vilken tillgång eller vilket krav beslutet skyddar
  - minst ett bortvalt alternativ
  - varför alternativet valdes bort, kopplat till kraven (till exempel TLS → MCFFS 4 kap. 25 §)

**Varför:** Kunden ska ta över lösningen. Om driftpersonalen inte vet varför en regel finns vet de inte heller om den är säker att ändra.

## 2. Zonmodell och flödestabell

**Feedback:** Flödestabellerna stämmer inte med varandra. D5 säger att port 514 ska vara öppen och D8 att den ska vara stängd, trots att D8 ska ersätta D5.

- [ ] Ta bort D5 eller markera den som ersatt av D8
- [ ] Gå igenom hela flödestabellen och kontrollera att äldre regler stämmer med den slutliga lösningen
- [ ] Kontrollera att testfallen följer den uppdaterade flödestabellen

## 3. Testprotokoll och verifieringsskript

**Feedback:** Testskriptet fungerade bra under demon, men inga testresultat finns sparade i repot. Den som inte såg demon har inget bevis.

- [ ] Kör verifieringsskriptet mot den slutliga konfigurationen
- [ ] Spara utdata (PASS/FAIL per flöde) med datum i repot
- [ ] Hänvisa till resultatfilen från testprotokollet

## 4. Detektioner och playbooks: triageloggen

**Feedback:** Triageloggen är inte helt ifylld och flera fält är tomma. Skälet till att larmen avfärdades går inte att kontrollera, fast er egen metod säger att det ska gå.

- [ ] Fyll i alla fält i triageloggen
- [ ] Skriv för varje avfärdat larm ett skäl som går att kontrollera (till exempel källa = jump, tidpunkt, att det var ett planerat test och hur det verifierades)

## 5. Larmtäckning

**Feedback:** Larmet för misslyckade SSH-inloggningar gäller bara elev-18, så de andra servrarna täcks inte.

- [ ] Utöka larmet så att det gäller alla servrar
- [ ] Om det inte hinns med: dokumentera det som en kvarstående risk med rekommenderat nästa steg

## 6. Metodbilaga för AI-stöd

**Feedback:** Reglerna för AI-användning är tydliga, men det finns bara ett exempel där AI hade fel och ni rättade det. Det är svårt att se hur ni kontrollerade svaren.

- [ ] Lägg till fler exempel i AI-loggen
- [ ] Beskriv för varje exempel vad AI föreslog, hur förslaget kontrollerades i labbmiljön och vad resultatet blev

## 7. Innehållsförteckning och läsanvisning

Krävs i slutleveransen.

- [ ] Lägg till en innehållsförteckning i `README.md` med länkar till alla delar: adressplan, zonmodell med flödestabell, regelverk med spårbarhetslista, testprotokoll med verifieringsskript, loggstrategi, detektioner och playbooks, härdningsrapport, incidentrapport, beslutsunderlag och metodbilaga
- [ ] Skriv en kort läsanvisning om var man börjar och i vilken ordning dokumenten bör läsas

## 8. Presentationen (till självskattningen)

Det här går inte att åtgärda i repot, men det kan tas upp i självskattningen.

- Presentationen var mycket teknisk och visades mest i terminalen. Mindre teknisk personal kan missa information. En översiktsbild hade hjälpt.
- Samma person pratade hela tiden. Talartiden borde ha fördelats i teamet.

## Det granskarna lyfte som styrkor

- Testskriptet testar varje flöde åt båda hållen och skriver ut PASS/FAIL
- Ett testlarm med unikt id visade att loggen kom fram över TLS
- Wazuh-larmet kopplat till MITRE ATT&CK
- En genomtänkt playbook med färdiga sökningar och testad av två personer
- Loggstrategin, som utgår från frågor som ska kunna besvaras i efterhand
