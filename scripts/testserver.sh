#!/usr/bin/env bash

#Vad scriptet gör:
# läser testfall.csv en rad i taget
# gör försök till att ansluta till målet i 3 sekunder
# kollar vad som är förventat och skriver pass eller fail
# sparar resultatet i en .log-fil och en .csv-fil

# Frågan jag fick under den muntliga examinationen var: om jag vill lägga till en ny port eller ip adress.
# Lösning: då lägger jag till det i csv.filen som scriptet läser av med ett nytt flöde, ip adress och till port.
# Givetvis behöver jag lägga till det flödet i nftables och brandväggen för tillåtelse.

fil="${1:-testfall.csv}"
me="${2:-$(hostname -s)}"

if [ ! -f "$fil" ]; then
    echo "Hittar inte filen: $fil" >&2
    exit 1
fi

# datum och tid samt filnamn för resultat.
tid="$(date +%Y%m%d_%H%M%S)"
logg="testresultat_${me}_${tid}.log"
csv="testresultat_${me}_${tid}.csv"

antal=0; pass=0; fail=0; hoppade=0

skriv() {
    printf '%s\n' "$1" | tee -a "$logg"
}

skriv "Kör som: $me   Testfil: $fil   Tid: $(date '+%Y-%m-%d %H:%M:%S')"
skriv "------------------------------------------------------------"
echo "id,forvantat,faktiskt,resultat" > "$csv"

while IFS=, read -r id kalla dest port proto riktn forv _; do

    [ -z "$id" ] && continue
    case "$id" in "#"*) continue ;; esac

    if [ "$kalla" != "$me" ]; then
        hoppade=$((hoppade + 1))
        continue
    fi

	#endast tcp som kan testas.
    if [ "$proto" != "tcp" ]; then
        skriv "SKIPPAD $id: protokoll $proto kan inte testas med skriptet"
        hoppade=$((hoppade + 1))
        continue
    fi

    case "$port" in
        ''|*[!0-9]*)
            skriv "FAIL    $id: ogiltigt portnummer '$port'"
            fail=$((fail + 1)); antal=$((antal + 1))
            continue ;;
    esac

    antal=$((antal + 1))
    start=$(date +%s%N)

    timeout 3 bash -c 'exec 3<>/dev/tcp/"$1"/"$2"' _ "$dest" "$port" 2>/dev/null
    rc=$?

    ms=$(( ($(date +%s%N) - start) / 1000000 ))

	#de olika utfallen
    case $rc in
        0)   utfall="oppen"
             orsak="anslutningen kom upp (SYN, SYN/ACK, ACK)" ;;
        124) utfall="tyst"
             orsak="inget svar på 3 s: paketet droppades (se ZON-IN-DROP/ZON-UT-DROP i journalctl -k)" ;;
        *)   utfall="avvisad"
             orsak="snabbt nej (RST eller ICMP): paketet nådde fram men porten var stängd/avvisad" ;;
    esac

    if [ "$utfall" = "$forv" ]; then
        res="PASS"
        pass=$((pass + 1))
    else
        res="FAIL"
        fail=$((fail + 1))
    fi

    skriv "$res  $id  ($riktn)  $me -> $dest:$port  förväntat=$forv faktiskt=$utfall  (${ms} ms)"
    skriv "      $orsak"
    echo "$id,$forv,$utfall,$res" >> "$csv"

done < <(tr -d '\r' < "$fil" | tail -n +2)

skriv "------------------------------------------------------------"
skriv "Körda: $antal   PASS: $pass   FAIL: $fail   Hoppade över: $hoppade"

if [ "$antal" -eq 0 ]; then
    skriv "Inga rader hade kalla=$me. Kontrollera kolumnen kalla i $fil (hostname -s ger: $(hostname -s))."
fi

skriv "Resultat sparat i: $logg och $csv"

#exitkod 0 = allt fungerar, 1 = något blev fail eller kördes inte.
if [ "$fail" -gt 0 ] || [ "$antal" -eq 0 ]; then
    exit 1
fi
exit 0
