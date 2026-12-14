# Ethical Hacker (Cisco NetAcad)

> 🇪🇸 [Versión en español](../README.md)

Notes on the **Ethical Hacker** course from Cisco Networking Academy, focused on offensive security (pentesting). The course uses a storyline: I work as a junior penetration tester at the fictional company **Protego Security Solutions**, with **Alex** as my mentor, and the client throughout the course is the video-game studio **Pixel Paradise**.

- **Course:** Ethical Hacker (Cisco NetAcad)
- **Focus:** offensive security (red team), also useful for defense (blue team)
- **Labs:** isolated **Kali Linux** virtual machine (*sandbox* environment)
- **When:** December 2026
- **Status:** 🔄 in progress — **Module 1 passed** (quiz 88/100)

> **Integrity and copyright note:** these notes are my own summaries of the course concepts. I do not publish Cisco's verbatim content or the graded quiz questions with their answers here: I take the quizzes and labs myself on the platform and in my Kali VM.

## Course map

| # | Module | Goal |
|---|--------|------|
| 1 | Introduction to ethical hacking and penetration testing | Explain the importance of methodical ethical hacking |
| 2 | Planning and scoping an assessment | Create a pentest's preliminary documents |
| 3 | Information gathering and vulnerability analysis | Reconnaissance and vulnerability scanning |
| 4 | Social engineering attacks | Explain why they succeed |
| 5 | Exploiting wired and wireless networks | — |
| 6 | Exploiting application-based vulnerabilities | — |
| 7 | Cloud, mobile and IoT security | — |
| 8 | Post-exploitation techniques | — |
| 9 | Reporting and communication | Write the pentest report |
| 10 | Tools and code analysis | Classify tools by use case |

## Module 1 — Introduction to ethical hacking and penetration testing

### 1.1 What ethical hacking is

- An **ethical hacker** acts as an attacker to assess the security posture of a network and reduce risk. The difference from a malicious attacker is **intent** and, above all, **permission**: that permission to attack is the **scope** (what I may and may not test).
- I use the same tools as an attacker, but I report findings to the client and avoid destructive tests. Finding a vulnerability and responsibly disclosing it to the vendor is ethical; using or publishing it without warning is not.
- **Why pentests are done:** having a firewall, IPS, antimalware, VPN or WAF is not enough; you have to verify that the defenses actually work, and do it regularly, because the network —and with it the attack surface— keeps changing.

**Threat actors:**

| Actor | Motivation |
|-------|------------|
| Organized crime | Money; well funded, uses the latest techniques (ransomware, data theft) |
| Hacktivists | Ideology; steal and leak data to embarrass the target |
| State-sponsored | Cyber warfare and espionage between nations |
| Insider threats | From inside: tricked or malicious employees |

### 1.2 Pentesting methodologies

Following a methodology avoids scope creep, proves the methods are valid, and makes the results defensible to the client.

- **Types by environment:** network infrastructure (switches, routers, firewalls, AAA, IPS), applications (including the database), cloud (shared responsibility model), physical, and social engineering.
- **Perspective by available information:** **unknown** environment (black box, minimal information), **known** (white box: diagrams, credentials, source code) and **partially known** (grey box, hybrid approach).
- **Reference frameworks and standards:** MITRE ATT&CK, OWASP WSTG (web apps), NIST SP 800-115, OSSTMM, PTES (7 phases) and ISSAF.

### 1.3 Building the lab

- I never practice on client networks or without permission: I use simulated targets and my own lab.
- Pentesting distros: **Kali Linux**, **Parrot OS**, **BlackArch**. Virtualization: **VirtualBox** or **VMware**/UTM.
- A good lab is: a closed network, virtualized (with snapshots to recover), realistic, monitored, with enough hardware, several operating systems, duplicate tools (validate a finding with a second tool) and vulnerable practice targets.
- The course VM is a build of **WebSploit Labs** (Omar Santos).

### Lab — Researching careers in PenTesting

Searching real junior pentester job postings and analyzing requirements. Conclusions from my research (December 2026, Spanish and remote market):

- Postings cluster in **Madrid** (some in Barcelona and Málaga), with more and more **hybrid or fully remote** roles.
- Most common duties: pentesting web apps, APIs, networks and infrastructure, vulnerability analysis and **report writing**.
- Most frequent certifications: **OSCP** (the most requested), CEH, eJPT, PNPT, CompTIA PenTest+ and Security+, GPEN; for senior profiles, OSCE/OSEP/CRTO/CREST.
- My realistic entry path: **eJPT → PNPT/PenTest+ → OSCP**, with plenty of practice on Hack The Box and TryHackMe and good English.

---

*I'll add the following modules as I complete them.*
