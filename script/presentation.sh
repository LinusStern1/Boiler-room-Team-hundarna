#!/usr/bin/env bash
# demo.sh - körordning för leveransmötet, med automatiska triggers och färg

set -uo pipefail
start=$SECONDS

YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RESET='\033[0m'

# kolla om användaren har testfall.sh
if [[ ! -x ./testfall.sh ]]; then
  echo "testfall.sh saknas eller är inte körbar. Avbryter."
  exit 1
fi

link() {
  printf '\033]8;;%s\033\\%b%s%b\033]8;;\033\\\n' "$1" "$BLUE" "$2" "$RESET"
}

rubrik() {
  local elapsed=$(( SECONDS - start ))
  printf '\n%b==================================================%b\n' "$YELLOW" "$RESET"
  printf '%b %s   (tid hittills: %dm%02ds)%b\n' "$YELLOW" "$1" $((elapsed/60)) $((elapsed%60)) "$RESET"
  printf '%b==================================================%b\n' "$YELLOW" "$RESET"
}

text() { printf '%b%s%b\n' "$YELLOW" "$1" "$RESET"; }

# Visar kommandot i grönt innan det körs, så det syns vad som faktiskt händer
run() {
  printf '%b$ %s%b\n' "$GREEN" "$*" "$RESET"
  "$@"
}

vanta() { read -rp "Tryck Enter för att gå vidare..." _; }

# --- Steg 1: Översikt ---
rubrik "1. Översikt"
text "Visa repo-strukturen kort. Säg var kunden hittar vad."
link "https://github.com/LinusStern1/Boiler-room-Team-hundarna/tree/main" "Boiler-room-Team-hundarna"
vanta

# --- Steg 2: Segmentering - stoppas ---
rubrik "2. Segmentering - stoppas"
text "Kör nft-listan live:"
run sudo nft list ruleset
text "Peka på regeln som stoppar - och på räknaren (packets/bytes) om ni lagt till 'counter'."
vanta

# --- steg 2.5: testfall.sh ---
rubrik "2.5 testfall.sh"
text "kör testfall.sh live och visa vad som stoppas och släpps fram."
printf '%b$ %s%b\n' "$GREEN" 'timeout 3 bash -c "exec 3<>/dev/tcp/dest/port" 2>/dev/null' "$RESET"
run ./testfall.sh
vanta

# --- Steg 3: Trigger ett tillåtet flöde, automatiskt ---
rubrik "3 Loggkedjan levererar"
IDENT="demo-$(date +%H%M%S)"
text "Skickar en känd testhändelse till loggkedjan (identifierare: $IDENT)..."
run logger -p authpriv.notice -t demo "$IDENT"
printf '%b>>> BYT NU TILL: jump, och kör: %bloggsök %s%b <<<%b\n' "$YELLOW" "$GREEN" "$IDENT" "$YELLOW" "$RESET"
text "Det här bevisar att loggkedjan levererar över TLS."
vanta

# --- Steg 3.5: Trigger ett larm, automatiskt ---
rubrik "3.5 Larmet går"
text "Genererar åtta misslyckade SSH-inloggningar lokalt (triggar er T1110-monitor)..."
for u in demoaaa demobbb democcc demoddd demoeee demofff demoggg demohhh; do
  run ssh -o BatchMode=yes -o StrictHostKeyChecking=no -o ConnectTimeout=2 "$u@localhost" exit 2>/dev/null
done
text ">>> BYT NU TILL: Wazuh Discover/Alerting <<<"
text "Det här är ett riktigt larm, inte bara en loggrad."
link "https://wazuh.sec.chas-lab.dev/" "Wazuh Discover/Alerting"
vanta

# --- Steg 4: Triage ---
rubrik "4. Triage"
text ">>> BYT NU TILL: Triage-Playbook.md <<<"
text "Gå igenom stegen ni faktiskt följde, från larm till åtgärd."
link "https://github.com/LinusStern1/Boiler-room-Team-hundarna/blob/main/docs/Triage-Playbook.md" "Triage-Playbook.md"
vanta

# --- Steg 5: AI användning ---
rubrik "5. AI användning"
text "Visa hur AI användes, öppna AI-anvandning.md"
link "https://github.com/LinusStern1/Boiler-room-Team-hundarna/blob/main/docs/AI-Anv%C3%A4ndning.md" "AI-Anvandning.md"
vanta

# --- Steg 6-7: Motivering och ärlighet ---
rubrik "6. Varför ni valde som ni gjorde"
text "Lyft ett beslut ur Beslutsunderlag.md och minst ett avfärdat alternativ."
link "https://github.com/LinusStern1/Boiler-room-Team-hundarna/blob/main/docs/Beslutsunderlag.md" "Beslutsunderlag.md"
vanta

rubrik "7. Ärlighet om det som återstår"
text "Nämn kvarstående risker och nästa steg."
vanta

printf '\n%bKlar - frågestund (7 min).%b\n' "$YELLOW" "$RESET"