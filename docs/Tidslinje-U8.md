# Tidslinje, U8 huvudfall: elev-18

## Hash sum 256 filer
bab31200537b8639a78fcffd284666993f0aabd7afef9b9ed321c1fde11705bb  U8.elev-18.pcap

2e37fe4e757b039d00cbaaa338bb8008aa2132d95dcc1fb2a49c88d5d791be41  U8.elev-23.pcap


**Tidsreferens:** UTC, från fångsten `U8.elev-18.pcap`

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


## Korrelationstabell

### Huvudfall
Tidsreferens: UTC ur fångsten. Huvudfall: elev-18.


| Steg                            | Nätversbevis                                                          | Paketnr | Tid (UTC)               | Loggbevis                                                                                                                                        | Larmade en detektion | Lucka                                                                                                                           |
|---------------------------------|-----------------------------------------------------------------------|---------|-------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------|----------------------|---------------------------------------------------------------------------------------------------------------------------------|
| 1 Portskanning (T1046)          | 220 SYN från 172.20.1.102 till 172.20.1.118, 220 olika portar         | 89–533  | 2026-11-18 11:14:08.691 | 3 träffar. Endast sshd, inga portskanning hittades. Sökning (full_log:"172.20.1.102")                                                            | Nej                  | Ja, inga regler upptäcker portskanning.                                                                                         |
| 2 Brute force SSH (T1110)       | 15 korta SSH-sessioner 172.20.1.102 -> .118:22 (ca 0,2 s per session) | 537–686 | 2026-11-18 11:14:23.974 | Ingen misslyckas ssh inloggning hittades. Sökning (location:"/var/log/remote/inmatat/elev-18/scenario.log" and full_log:"Failed").               | Nej                  | Ja, Loggarna innehåller inga misslyckades inloggningar.                                                                         |
| 3 Lyckad SSH-inloggning (T1078) | 172.20.1.102:41554 -> 172.20.1.118:22, session 16,4 s                 | 689     | 2026-11-18 11:14:31.811 | predecoder.timestamp 2026-11-18T11:14:32.947530+00:00 visar i full_log att SSH inloggning lyckades                                              | Ja, regel 5715       | Ja, Larmet skiljer inte från angriparen och legitim inloggningar.                                                               |
| 4 SSH vidare (T1021)            | 172.20.1.118:57601 -> 172.20.1.106:22                                 | 700     | 2026-11-18 11:14:37.284 | Ingen logg hittades. Sökning (location:"/var/log/remote/inmatat/elev-18/scenario.log" and full_log:"172.20.1.106", wazuh-archives-*, 30 dagar).  | Nej                  | Ja. Det saknas sshd logg från målvärden .106, som skulle visa inloggningen från .118:57601. Bara elev-18 (.118) skickar loggar. |
| 5 DNS-tunnel (T1048)            | 14 TXT-frågor 172.20.1.118 -> 185.12.64.1, *.sync.telemetri-app.net   | 710–742 | 2026-11-18 11:14:40.092 | Ingen logg hittades. Sökning (location:"/var/log/remote/inmatat/elev-18/scenario.log" and full_log:"telemetri-app", wazuh-archives-*, 30 dagar). | Nej                  | Ja, DNS frågor loggas inte och därför kan ingen regel upptäcka tunneln.                                                         |



### Andrafall
Tidsreferens: UTC ur fångsten. andrafall: elev-23.


| Steg                            | Nätversbevis                                                       | Paketnr   | Tid (UTC)               | Loggbevis                                                                                                | Larmade en detektion  | Lucka                                                                                                                   |
|---------------------------------|--------------------------------------------------------------------|-----------|-------------------------|----------------------------------------------------------------------------------------------------------|-----------------------|-------------------------------------------------------------------------------------------------------------------------|
| 1 Portskanning (T1046)          | 220 SYN från 172.20.1.107 till 172.20.1.123, 220 olika portar      | 85 - 531  | 2026-11-18 11:16:11.902 | Endast ssh inloggningar hittades                                                                         | Nej                   | Ja. Ingen regel upptäcker portskanning.                                                                                 |
| 2 Brute Force SSH (T1110)       | Saknas - Inga SSH försök före inloggning                           | -         | -                       | -                                                                                                        | -                     | -                                                                                                                       |
| 3 Lyckad SSH inloggning (T1078) | 172.20.1.107:42092 -> 172.20.1.123:22, session 15,7 s              | 535       | 2026-11-18 11:16:29.510 | predecoder.timestamp 2026-11-18T11:16:30.712273+00:00 visar i full_log att SSH inloggning lyckades       | Ja, larm 5715, nivå 3 | Larm 5715 visar för varje lyckad inloggning och därför kan angriparens inloggning ser likadant som legitim inloggning.  |
| 4 SSH vidare (T1021)            | 172.20.1.123:58396 -> 172.20.1.111:22                              | 544       | 2026-11-18 11:16:35.326 | Ingen logg hittades (sökning full_log:"172.20.1.111", wazuh-archives-*, 30 dagar). | Nej                   | Ja. Saknas ssh inloggning från målvärden .111 från .123:58396. Därför att endast .123 server skickar loggar till wazuh. |
| 5 DNS tunnel (T1048)            | 14 TXT-frågor 172.20.1.123 → 185.12.64.1, *.sync.telemetri-app.net | 556 - 588 | 2026-11-18 11:16:38.618 | Ingen logg relaterad till DNS hittades. Sökning (full_log:"telemetri-app", wazuh-archives-*, 30 dagar)   | Nej                   | Ja. DNS befrågningar loggas inte.                                                                                       |


### Skillnad

| Steg               | elev-18 (Huvudfall)                                                                      | elev-23                                                                                  | Skillnad                                                                                                    |
|--------------------|------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------|
| Adresser           | .102 -> .118 -> .106                                                                     | .107 -> .123 -> .111                                                                     | Andra värdar, samma mönster.                                                                                |
| 1 – Skanning       | 220 portar, paket 89–533, 11:14:08.691                                                   | 220 portar, paket 85–531, 11:16:11.902                                                   | Samma storlek; olika starttid. Logg/larm: ingen skillnad (ingen skanningsdetektion).                        |
| 2 – Brute force    | 15 misslyckade sessioner (paket 537–686), inga `Failed` i logg                           | Saknas                                                                                   | Största skillnaden: elev-23-angriparen loggar in direkt. I elev-18 syns försöken i paket men inte i logg.   |
| 3 – Inloggning     | Paket 689, port 41554, 11:14:32.947, regel 5715                                          | Paket 535, port 42092, 11:16:30.712, regel 5715 nivå 3                                   | Samma regel och samma svaghet. Loggfördröjning efter SYN: 1,14 s resp. 1,20 s.                              |
| 4 – SSH vidare     | Paket 700, .106:22, ingen logg från .106                                                 | Paket 544, .111:22, ingen logg från .111                                                 | Ingen skillnad i luckan, olika målvärdar.                                                                   |
| 5 – DNS-tunnel     | 14 TXT-frågor, paket 710–742, blandat med 2 legitima uppslag (714, 728), ingen DNS-logg  | 14 TXT-frågor, paket 556–588, blandat med 2 legitima uppslag (572, 574), ingen DNS-logg  | Ingen skillnad.                                                                                             |



### Luckor


| Steg                    | Vad saknas?                                      | Vilken källa hade behövts?                                                              | Varför saknas den?                                                                                                                                                                                                                           |
|-------------------------|--------------------------------------------------|-----------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| 1 Portskanning          | Detektion/logg av de 220 SYN-paketen             | Brandväggs- och flödeslogg                                                              | Ingen sådan källa når Wazuh, och ingen regel för skanning finns                                                                                                                                                                              |
| 2 Brute force (elev-18) | De 15 misslyckade inloggningarna                 | sshd/auth-logg med Failed password från .118, vidarebefordrad till Wazuh                | Finns inte i `scenario.log` eller i någon sökning på 172.20.1.102. Wazuh tar annars emot misslyckade inloggningar (`syslog.log`), så orsaken är sannolikt att försöken inte loggades eller vidarebefordrades under scenariot. Ej fastställt. |
| 3 Lyckad inloggning     | Skillnad mellan angripare och legitim inloggning | Korrelationsregel: lyckad inloggning efter skanning/misslyckade försök från samma källa | Regel 5715 larmar på varje lyckad inloggning (nivå 3)                                                                                                                                                                                        |
| 4 SSH vidare            | Inloggningen på målvärden (.106 / .111)          | sshd-logg från målvärden och brandväggslogg server->server                              | Ingen logg från målvärden finns i sökningarna. Orsaken ej fastställd.                                                                                                                                                                        |
| 5 DNS-tunnel            | De 14 DNS-frågorna                               | DNS-frågelogg (resolver eller värd) och flödesdata                                      | Ingen DNS-frågelogg finns i sökningarna. Frågorna går direkt mot 185.12.64.1 utan intern resolver med loggning.                                                                                                                              |


