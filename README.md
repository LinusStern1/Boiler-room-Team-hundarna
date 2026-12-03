# Boiler-room-Team-hundarna
## läsanvisning
För att sätta upp projektet i egen server kräver det en viss förståelse av data och segmentering struktur. För underhåll kräver det bara en förståelse av vekrtygen. Förutom skripten går vi inte igenom hur man använder program som Wazuh eller sätter upp en DHCP server.

- [Tillgångar](docs/Tillgångsförtäkning.md) visar tillgångar till servrar som är uppsata av administatrion.
- [docs/Adressplan.md](docs/Adressplan.md) inehåller all information om adresserna och data strukturen. Här i finns också regler till nftables med den [Praktisk Tabell](docs/Adressplan.md#praktisk-tabell).
- [loggstrategi](docs/loggstrategi.md) här ser du hur du kan verifiera din log och hitta kommandon på hur man letar i sina loggar.
- [Triage Playbook](docs/Triage-Playbook.md) är viktig för att veta hur du hanterar hot mot din server. Här kan du gå igenom och läsa för hur du ska hantera testfall och riktiga fall.
- [Detektioner](docs/Detektioner.md) visar Wazuh filter och hur du kan sätta ihop din filtersystem.
- [Testing.md](docs/Testing.md) går igenom hur du testar din server inom den diskuterade strukturen ur adressplanen och ger dig svar om adressplanen är rätt uppsat eller inte.
- [Hardening](docs/hardning_selinux.md) visar härdning skript och verifikation system.
- [ZeroTrust Checklista](docs/ChecklistaZeroTrust.md), Zero trust checklistan är viktig som uppföljare för att see att alla principer följs.

## Repostruktur

<!-- TREE:START -->
```text
├── docs/
│   ├── Bilagor/
│   │   ├── testfall_sh.png
│   │   ├── TestForWazuh.png
│   │   ├── WazuhBas.png
│   │   └── WazuhTriageT2.png
│   ├── CSV/
│   │   └── testfall.csv
│   ├── Logs/
│   │   └── testfall_elev-18_2026-12-03_130949.log
│   ├── vecka-7-simon/
│   │   ├── zonvakt.fc
│   │   ├── zonvakt.if
│   │   └── zonvakt.te
│   ├── vecka-8-simon/
│   │   └── U8-X.md
│   ├── Adressplan.md
│   ├── AI-Användning.md
│   ├── baslinje.md
│   ├── Beslutsunderlag.md
│   ├── ChecklistaZeroTrust.md
│   ├── contract.md
│   ├── Detektioner.md
│   ├── hardning_selinux.md
│   ├── loggstrategi.md
│   ├── Testing.md
│   ├── Tidslinje-U8.md
│   ├── Tillgångsförtäkning.md
│   ├── Triage-Playbook.md
│   ├── Triage.md
│   ├── Zoner.md
│   └── Åtgärdslista.md
├── eMudhra/
│   ├── Ibrahim.md
│   ├── Linus.md
│   └── Simon.md
├── evidens/
│   ├── baslinje.pcap
│   ├── U8.elev-18.pcap
│   └── U8.elev-23.pcap
├── script/
│   ├── check_server.sh
│   ├── presentation.sh
│   ├── t1110Tester.sh
│   ├── testfall.sh
│   ├── txtDecoder.sh
│   └── verifiera-hardning.sh
└── README.md
```
<!-- TREE:END -->
## Medlemmar
```text
Simon elev-18
Linus elev-41
Ibrahim elev-23
Mohammed elev-31 
```

## Adressplan

Innehåll i [docs/Adressplan.md](docs/Adressplan.md):

- [Förutsättningar](docs/Adressplan.md#förutsättningar)
- [Tabell över adressplan](docs/Adressplan.md#Teoretisk-tabell-över-adressplan)
- [Nät som ska nå varandra](docs/Adressplan.md#nät-som-ska-nå-varandra)
- [Flödestabell](docs/Adressplan.md#flödestabell)
- [Praktisk Tabell](docs/Adressplan.md#praktisk-tabell)

# Sammanfattning av projektet
- Segmentera miljön enligt Zero Trust-principer.
- Sätta upp central loggning med säkerhetsövervakning.
- Dokumentera lösningen så att kundens egen driftpersonal kan ta över.

# Åtgärdslista.md
Efter presentationer fick vi sammanfatta all information till en lista som vi kan använda för att förbättra vår repo.
- [Lista](docs/Åtgärdslista.md)