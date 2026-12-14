# Cybersecurity Portfolio

> 🇪🇸 [Versión en español](../README.md)

Cybersecurity portfolio of **Nieves Núñez**, Computer Engineering graduate (UCM). Here I gather my hands-on projects, write-ups and notes, and link the repositories where each part lives.

**Current focus:** pentesting on real machines (Hack The Box, PortSwigger) and blue team (SOC with Wazuh). Next goal: **eJPT** certification.

## Repositories

| Repository | Content |
|---|---|
| [tryhackme-writeups](https://github.com/nievesnu/tryhackme-writeups) | TryHackMe write-ups: Pre Security, Cyber Security 101 and OSINT/CTF challenges (hidden flags) |
| [overthewire-bandit](https://github.com/nievesnu/overthewire-bandit) | OverTheWire Bandit write-ups: Linux command line, SSH and file handling |
| [a-dark-room-security-analysis](https://github.com/nievesnu/a-dark-room-security-analysis) | Client-side security analysis of the web game *A Dark Room*: reverse engineering, state manipulation and logic abuse |
| [cisco-netacad-cybersecurity](https://github.com/nievesnu/cisco-netacad-cybersecurity) | Cisco NetAcad: Introduction to Cybersecurity (certificate) and Endpoint Security |
| [microsoft-sc900-notes](https://github.com/nievesnu/microsoft-sc900-notes) | Microsoft SC-900 notes: security, compliance and identity, Zero Trust and GRC |

## Projects

Hands-on projects in progress (December 2026). Each one will get its write-up with screenshots when it's finished.

- [x] **[Digital traps with Canarytokens](../projects/canarytokens/en/README.md):** detecting intruders with decoy documents, URLs and credentials
- [ ] **[PortSwigger Web Security Academy labs](../projects/portswigger/en/README.md):** SQL injection write-ups (3 labs solved: hidden data, login bypass and database version on Oracle) and notes on SQL injection, XSS and authentication
- [ ] **Sample web audit report:** audit of OWASP Juice Shop with executive summary, findings, risk and remediation
- [ ] **Home SOC with Wazuh:** server and agent on virtual machines, alerts and simulated attacks against my own lab
- [ ] **Hack The Box write-ups:** retired Medium machines

## Training and certifications

### Cybersecurity

| Course | Provider | Status |
|---|---|---|
| [Introduction to Cybersecurity](https://github.com/nievesnu/cisco-netacad-cybersecurity) | Cisco NetAcad | ✅ Certificate |
| [Ethical Hacker](../notes/ethical-hacker/en/README.md) | Cisco NetAcad | 🔄 In progress (Module 1) |
| [SC-900: Security, Compliance and Identity Fundamentals](https://github.com/nievesnu/microsoft-sc900-notes) | Microsoft Learn | 📝 Training and notes |
| [CS50 Cybersecurity](../notes/cs50-cybersecurity/en/README.md) | Harvard | ✅ Completed |
| [Pre Security](https://github.com/nievesnu/tryhackme-writeups) | TryHackMe | ✅ Completed |

### AI and data

| Course | Provider | Status |
|---|---|---|
| [Claude 101](https://academy.claude.com/badges/1f6fbfbf-aea4-4ed2-beb7-34acdd08264e) | Anthropic Academy | ✅ Badge (Dec 5, 2026) |
| [Claude Code 101](https://academy.claude.com/badges/4bdb650f-09e5-461f-8bc6-80dba272f38f) | Anthropic Academy | ✅ Badge (Dec 10, 2026) |
| [Building effective human-agent teams (beta)](https://academy.claude.com/badges/0c1cce75-d8c1-4819-ae03-6bb49afe53c1) | Anthropic Academy | ✅ Badge (Dec 10, 2026) |
| [AI Fluency: Framework and foundations](https://academy.claude.com/badges/de297b4b-62b8-448c-b9e6-9d5f7ffe7e37) | Anthropic Academy | ✅ Badge (Dec 14, 2026) |
| [Claude Code in Action](https://academy.claude.com/badges/7f613fd2-5142-4344-b071-ce744df3f570) | Anthropic Academy | ✅ Badge (Dec 14, 2026) |
| [Getting Started with Data](https://www.credly.com/org/ibm-skillsbuild/badge/getting-started-with-data) | IBM SkillsBuild | ⏳ Pending |
| [Fundamentals of generative AI](../notes/fundamentals-generative-ai/en/README.md) | Microsoft Learn | ✅ [Achievement](https://learn.microsoft.com/api/achievements/share/es-es/NievesNez-5711/FP75YBCX?sharingId=A45009EBB7C60B27) (Dec 14, 2026) |

Anthropic Academy badges (each one links to its verification page in the table):

<img src="../img/insignias-anthropic-academy.png" width="600" alt="Anthropic Academy badges: Claude 101, Claude Code 101, Building effective human-agent teams, AI Fluency and Claude Code in Action">

## In this repository

```
cybersecurity-portfolio/
├── README.md
├── LICENSE
├── en/                       # English version of this README
├── img/                      # README images (badges)
├── notes/
│   ├── cs50-cybersecurity/   # Notes and reflection on the CS50 Cybersecurity course (Harvard)
│   ├── ethical-hacker/       # Notes on the Ethical Hacker course (Cisco NetAcad)
│   └── fundamentals-generative-ai/  # Notes on the generative AI and agents module (Microsoft Learn)
├── projects/
│   ├── canarytokens/         # Project 1: digital traps
│   └── portswigger/          # PortSwigger labs and notes on SQL injection, XSS and authentication
├── roadmap/
│   └── README.md             # Learning plan (December 2026 → January 2027)
└── tools/
    ├── ciberseguridad.sh     # Tool installation script
    └── tools.md              # Tools by category
```

Each folder has an `en/` subfolder with the English version of its documents (lab write-ups are only in Spanish).

- [**notes/**](../notes/): course notes: [CS50 Cybersecurity](../notes/cs50-cybersecurity/en/README.md) (with a summarized transcript and my own reflection), [Ethical Hacker](../notes/ethical-hacker/en/README.md) (Cisco NetAcad) and [Fundamentals of generative AI](../notes/fundamentals-generative-ai/en/README.md).
- [**projects/**](../projects/): hands-on projects with their write-ups, and the [PortSwigger labs](../projects/portswigger/en/README.md) with their progress.
- [**roadmap/**](../roadmap/en/README.md): indicative roadmap with goals, projects, certifications and resources.
- [**tools/**](../tools/en/tools.md): script to install my cybersecurity tool environment, and its documentation.

## Ethics

- I only publish write-ups of **retired** machines and challenges, or of ones whose rules allow it, without flags.
- I only attack **my own machines or authorized labs**.

## Contact

- Email: [nievesnunez99@gmail.com](mailto:nievesnunez99@gmail.com)
- GitHub: [@nievesnu](https://github.com/nievesnu)

## License

- Texts, notes, write-ups and images: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You can reuse them with attribution.
- Code ([`tools/ciberseguridad.sh`](../tools/ciberseguridad.sh)): [MIT](../tools/LICENSE).

More details in [LICENSE](../LICENSE).
