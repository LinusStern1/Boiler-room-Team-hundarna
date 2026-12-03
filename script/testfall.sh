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