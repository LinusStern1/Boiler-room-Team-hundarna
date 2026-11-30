# Tidslinje, U8 huvudfall: elev-18
**Tidsreferens:** UTC, från fångsten `U8.1-scenario.pcap`

| Tidpunkt (UTC) | Flöde | Vad som avviker | Paketnummer | Säkerhet | Bedömning |
|---|---|---|---|---|---|
| 11:14:08.691 | .102 - .118 (många portar) | Massiv portskanning, SYN, SYN-ACK, RST | 89 | Hög | Angrepp (T1046) |
| 11:14:23.974 | .102 - .118:22 | 15 identiska, snabbt avvisade SSH-sessioner | 537 | Hög | Angrepp (T1110) |
| 11:14:31.811 | .102 - .118:22 | Lång session (16,4s, 5 382 byte) efter 15 misslyckanden | 689 | Hög | Angrepp (T1078) |
| 11:14:37.283 | .118 - .106:22 | Ny utgående SSH-session från redan komprometterad värd | 700 | Hög | Angrepp (T1021) |
| 11:14:40.092 | .118 - sync.telemetri-app.net | Första av 14 DNS-frågor mot okänd domän | 710 | Hög | Angrepp (T1048) |
| (hela fångsten) | .118 - .58:1514 | 35 identiska anslutningsförsök, exakt 5s mellanrum | — | Låg | Felkonfiguration |

## AI-domar

| Förslag | Dom | Skäl | Paketnummer |
|---|---|---|---|
| "tcp.srcport räcker för att unikt identifiera en session" | Fel | Källportar kan återanvändas mellan olika sessioner; måste verifieras mot faktiskt flöde | 494–496 |
| Filter `dns.qry.name contains "sec.chas-lab.dev"` för att hitta T1048-starten | Fel | Matchade fångstens helt normala första DNS-slagning (kapturens startpaket), inte tunnel-domänen | 1 (felaktigt svar) vs 710 (rätt) |
| `uniq -c -w 20` ger korrekt sammanställning av port-träffar | Ogrundad | Teckenbredds-trunkering dolde att skanningen träffade hundratals olika portar och felgrupperade ett helt annat flöde (visade "36" istället för verkliga "1" SYN-paket) | 89 ff. |

**================================**

# Korrelationstabell – Milstolpe 8

**Tidsreferens:** UTC (ur fångsten)
**Huvudfall:** elev-NN

## Korrelationstabell

| Steg | Nätverksbevis (paketnr + tid) | Loggbevis (tid, källa, relevant text) | Larmade en detektion? (vilken, när) | Lucka (ja/nej – vad saknas och varför) |
|---|---|---|---|---|
| 1 – | | | | |
| 2 – | | | | |
| 3 – | | | | |
| 4 – | | | | |
| 5 – | | | | |

## Skillnader mot huvudfallet

Länk till befintlig jämförelsetabell.

## Luckor

| Steg | Vad saknas? | Vilken källa hade behövts? | Varför saknas den? |
|---|---|---|---|
| | | | |