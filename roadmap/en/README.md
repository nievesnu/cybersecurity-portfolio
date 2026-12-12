# Cybersecurity roadmap

> 🇪🇸 [Versión en español](../README.md)

An indicative roadmap to keep learning through hands-on, documented projects.

**Starting point:** fundamentals covered on TryHackMe. The next step is practicing on real machines and building my own lab.

**Goals:** finish and document 3 projects, publish write-ups and prepare for the eJPT certification.

---

## Stage 1: detection with digital traps

- [x] [**Project 1, Canarytokens**](../../projects/canarytokens/en/README.md): a document, a URL and a cloned website that alert me when someone touches them
- [x] Complete the write-up with results and screenshots
- [ ] Cisco Ethical Hacker (NetAcad, 70 h, 34 labs) → Cisco Ethical Hacking certificate

## Stage 2: pentesting on real machines

- [ ] Linux privilege escalation
- [ ] Hack The Box: Easy machines
- [ ] Hack The Box: retired machines with write-ups
- [ ] HTB Academy: introduction to Active Directory

## Stage 3: web security

- [ ] Burp Suite
- [ ] [PortSwigger](../../projects/portswigger/en/README.md): SQL injection, XSS and authentication
  - [x] [SQL injection notes](../../projects/portswigger/sql-injection/en/README.md): detection, attack types, prevention and lab path
  - [x] [Lab 1: SQL injection in the WHERE clause to retrieve hidden data](../../projects/portswigger/sql-injection/lab1/README.md) (in Spanish)
  - [x] [Lab 2: SQL injection allowing login bypass](../../projects/portswigger/sql-injection/lab2/README.md) (in Spanish)
  - [x] [Lab 3: SQL injection attack, querying the database type and version on Oracle](../../projects/portswigger/sql-injection/lab3/README.md) (in Spanish)
  - [ ] Remaining SQL injection labs: UNION, the rest of examining the database, and blind (Practitioner level, with Burp Suite)
  - [x] [XSS notes](../../projects/portswigger/xss/en/README.md): types, how to find it, prevention and lab path
  - [ ] [XSS labs](../../projects/portswigger/xss/labs/README.md) (in Spanish)
  - [x] [Authentication notes](../../projects/portswigger/authentication/en/README.md): factors, where to look for flaws, how to defend and lab path
  - [ ] [Authentication labs](../../projects/portswigger/authentication/labs/README.md) (in Spanish)
- [ ] **Project 2, audit report:** OWASP Juice Shop running locally, with executive summary, findings, risk and remediation

## Stage 4: blue team

- [ ] SOC analyst training (after Cisco)
- [ ] **Project 3, home SOC:** Wazuh server and agent on virtual machines, my own alerts and simulated attacks against my lab
- [ ] Lab write-up

## Extensions

- PortSwigger: access control, path traversal, command injection and SSRF
- LetsDefend: blue team cases
- [IBM SkillsBuild: Getting Started with Data](https://www.credly.com/org/ibm-skillsbuild/badge/getting-started-with-data) (3 h, free): data analysis fundamentals, useful for analyzing alerts in the SOC
- T-Pot (honeypot) connected to Wazuh
- SOC tools: Sigma, Suricata, MISP and osquery

## Target certifications

1. **Cisco Ethical Hacking certificate** (Cisco NetAcad)
2. **eJPT** (INE Security): entry-level, hands-on certification
3. **PNPT** (TCM Security): adds Active Directory, OSINT and reporting
4. **OSCP+** (OffSec): long-term goal

## Resources

- [CS50 Cybersecurity (Harvard)](https://youtu.be/9HOpanT0GRs) · [my notes](../../notes/cs50-cybersecurity/en/README.md) ✅
- [Ethical Hacking in 15 hours (freeCodeCamp)](https://youtu.be/3Kq1MIfTWCE) (optional)
- Cisco Ethical Hacker (NetAcad)
- [SOC analyst training](https://youtu.be/56NDgBOSpUg)
- [Linux privilege escalation (The Cyber Mentor)](https://youtu.be/ZTnwg3qCdVM)
- [Web app pentesting with Burp Suite](https://youtu.be/rae9ZKEeKms)
- [TryHackMe Pre Security](https://tryhackme.com/path/outline/presecurity) ✅
- [Hack The Box](https://www.hackthebox.com/) · [HTB Academy](https://academy.hackthebox.com/)
- [PortSwigger Web Security Academy](https://portswigger.net/web-security)
- [LetsDefend](https://letsdefend.io)
- [Canarytokens](https://github.com/thinkst/canarytokens) · [Wazuh](https://github.com/wazuh/wazuh) · [OWASP Juice Shop](https://github.com/juice-shop/juice-shop) · [T-Pot](https://github.com/telekom-security/tpotce)

## Future project ideas

- Real-time threat monitor (Go backend and WebSockets)
- Software HSM emulator

## Ethics

I only attack my own machines or authorized labs, and I only publish write-ups of retired machines, without flags.
