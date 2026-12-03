# Denna MD fil inehåller kommandon för test och annat.

## **För att själv testa kontakt mellan servrar**

Detta kommandot testar tcp kontakten mellan servrar och om reglerna nekar åtkomst. Vi utegår ifrån att svaret blir 1 i normalfall då vi saknar programvara som svarar på våra servrar och skickar svar tillbaka för att få `0`.
- `timeout 3 bash -c 'exec 3<>/dev/tcp/IP/PORT'; echo $?`
    - 0 = anslutningen lyckades, Bra
    - 1 = Kontakt men avisades, Förväntat
    - 124 = Ingen kontakt, Dåligt

## Testfall.sh
> Skriptet ska finnas i alla servrar och kan köras med kommandot. ´./testfall.sh´
[testfall.sh](../script/testfall.sh)
```bash
#!/usr/bin/env bash

# Kör de rader i testfall.csv där kalla = den här servern.
# kolla om användren har testfall.csv
if [[ ! -f ./testfall.csv ]]; then
  echo "testfall.csv saknas. Avbryter."
  exit 1
fi

fil="${1:-testfall.csv}"
me=$(hostname -s)

logg="testfall_${me}_$(date +%Y-%m-%d_%H%M%S).log"
exec > >(tee "$logg") 2>&1

echo "D6 testfall kommer som Tyst eftersom Skriptets generiska TCP-test ger falskt FAIL för UDP-flöden, känd begränsning: \"operation not permitted\"."
echo "id,forvantat,faktiskt,resultat"
tr -d '\r' < "$fil" | tail -n +2 | while IFS=, read -r id kalla dest port proto riktn forv _; do
  [ "$kalla" = "$me" ] || continue
  timeout 3 bash -c "exec 3<>/dev/tcp/$dest/$port" 2>/dev/null
  rc=$?
  case $rc in
    0)   utfall=oppen ;;
    124) utfall=tyst ;;
    *)   utfall=avvisad ;;
  esac
  [ "$utfall" = "$forv" ] && res=PASS || res=FAIL
  echo "$id,$forv,$utfall,$res"
done

echo "Resultat sparat i: $logg"
```

**Resultatet i Client servern ska bli:**
[Fil i .log format](Logs/testfall_elev-18_2026-12-03_130949.log)
![alt text](Bilagor/testfall_sh.png)
- Eftersom tillgången till DHCP servern är kontrollerad av annat parti får ett `nmap` mot dhcp servicen svar: `sendto in send_ip_packet_sd: sendto(...) => Operation not permitted`
- **Slutsats:** att automatiskt testa DHCP med nmap går inte att få att fungera på den här servern, oavsett hur vi skriver testet.
- **manuellt verifierat:** `dhclient -v` / `ip addr show` som visade en riktig, fungerande lease.

## T1110 Test

Detta test skapar en mängd SSH försök mot en server, till exempel @elev-23. Detta sysn sedan i Wazuh loggen som ett intrångsförsök.
```bash
for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new ogiltig$i@elev-XX; done
```
![alt text](Bilagor/TestForWazuh.png)
- detta är resultatet när man testar mot en användare med ogiltig användarnamn. Resultatet kommer synas i Wazuh och följden är i [Triage Playbook](Triage-Playbook.md).
