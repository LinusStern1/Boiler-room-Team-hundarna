# Denna MD fil inehåller kommandon för test och annat.

## **För att själv testa kontakt mellan servrar**

Detta kommandot testar tcp kontakten mellan servrar och om reglerna nekar åtkomst. Vi utegår ifrån att svaret blir 1 i normalfall då vi saknar programvara som svarar på våra servrar och skickar svar tillbaka för att få `0`.
- `timeout 3 bash -c 'exec 3<>/dev/tcp/IP/PORT'; echo $?`
    - 0 = anslutningen lyckades, Bra
    - 1 = Kontakt men avisades, Förväntat
    - 124 = Ingen kontakt, Dåligt

## T1110 Test

Detta test skapar en mängd SSH försök mot en server, till exempel @elev-23. Detta sysn sedan i Wazuh loggen som ett intrångsförsök.
```bash
for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new ogiltig$i@elev-XX; done
```