Tidsreferens: UTC ur fångsten. Huvudfall: elev-23.

| Steg                              | Nätverksbevis                                                          | Loggbevis                                                                                           | Larmade en detektion? | Lucka                |
|-----------------------------------|------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------|-----------------------|----------------------|
| 1 – Portskanning (T1046)          | Paket 85 → (220 portar, ett SYN var), [2026-11-18T11:16:11.902091000Z] | I wazuh hittades 172.20.1.107 (3 larm)                                                              | ja                    | ?                    |
| 2 – Lyckad SSH-inloggning (T1078) | Paket 535, [UTC], ANGRIPARE:42092 → SERVER:22                          | 2026-11-18T11:16:30 UTC, sshd på elev-23: "Accepted password for student from ANGRIPARE port 42092" | ?                     | Nej, posten hittades |
| 3 – SSH vidare (T1021)            | Paket 544, [UTC], SERVER → SERVER-3:22                                 | ?                                                                                                   | ?                     | ?                    |
| 4 – DNS-tunnel (T1048)            | Paket 556 →, [UTC], SERVER → DNS                                       | ?                                                                                                   | ?                     | ?                    |


