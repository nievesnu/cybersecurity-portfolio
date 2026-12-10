# Findings and reflection: the course vs. today (December 2026)

> 🇪🇸 [Versión en español](../Hallazgos.md)

## The central idea: make attacking more expensive
Security is not a certainty; it can't be absolute.
It's important to keep that in mind in order to set the goal: making an attack cost so much that it isn't worth it.

The course presents quantum computing as a threat to current encryption.
It's striking how topical that idea has become this past week: on 2 December 2026, Amazon, Anthropic, Apple, Cloudflare, Google, Meta, Microsoft, OpenAI and Oracle published a [joint statement](https://www.anthropic.com/news/joint-statement-post-quantum-cryptography) calling for a migration to NIST's post-quantum standards as soon as possible.
The same day, the NSA, CISA and the Office of the National Cyber Director published [their own statement](https://www.cisa.gov/news-events/news/joint-statement-recent-advances-cryptographic-and-cybersecurity-capabilities): the most advanced AI models have solved complex mathematical problems that were still open, and that has implications for cryptography.
Their current assessment is that it doesn't pose an immediate, widespread threat, but they're asking for infrastructure to be updated quickly.
That "doesn't pose" really means the strategy for solving these problems hasn't reached many people yet, but the more time passes, the closer "ordinary" people will get to finding the "right prompt" and using the results.
Acknowledging that encryption could be broken carries an implicit seriousness, because AI adds to a risk we already knew about: the quantum one.

Broadly speaking, public-key cryptography relies on operations that are easy in one direction and very hard in reverse. In RSA, multiplying two large primes is easy, but factoring the result isn't. Diffie-Hellman relies on a different problem, the discrete logarithm. Digital signatures, passkeys and a large share of secure connections depend on these. A large enough quantum computer could solve both problems.
History shows that what seems secure stops being so; the Caesar cipher, of which ROT13 is a variant, can be broken by hand today without much effort, and Enigma, far more complex, was broken too. The more complex ciphers get, the more powerful the ways of breaking them get as well. That's a big problem at a time when all our confidentiality relies on encryption.
Talking about this, a friend and I concluded that it's easy to guess at a glance which encoding or cipher a text uses, but going from there to reverse-engineering it is a long way. That's why using several layers works. Hashes are different: they can't be reversed. Websites that "unhash" compare against precomputed values, and that's why salt matters. AI can help recognize patterns much faster.

I want to learn to do SQL injection and XSS by hand, and to write SIEM rules that detect the log events I need, even though an AI could do it for me, because I believe that in this case the learning is worth more than the result.
I think so largely because of what the course explains: an AI can explain or reproduce something from a prompt, but understanding it is what lets you review what it does and defend against attacks that rely on AI or target it, such as prompt injection.
Easy access to offensive knowledge isn't new: first it was information pages on Yahoo, then exploit repositories on GitHub, which still exist, and now AI. What changes is the speed and the ease, and defense has to adapt.

The Harvard course is, almost by itself, a real project roadmap for becoming blue team.
This is how I'm going to apply the course to my pending projects. Everything on my own machines, my website or authorized labs.

| Course block | What I'll do | Where it fits | Deliverable |
|---|---|---|---|
| Accounts | Simulate failed login attempts against my own virtual machine and create an alert that detects them | Home SOC with Wazuh | Rule, screenshot of the alert and explanation |
| Data | Generate hashes of test passwords, with and without salt, and compare how long they hold up against John the Ripper | Cryptography practice | Timing table and conclusions |
| Systems | Scan my lab with Nmap, close unnecessary ports, configure the firewall and scan again | Home SOC with Wazuh | Before-and-after comparison |
| Software | Reproduce XSS, SQL injection and CSRF in OWASP Juice Shop locally and propose the defense for each one | Web audit report and PortSwigger | Report with findings, risk and remediation |
| Software | Pick a recent CVE and explain its CVSS and EPSS scores and what priority I'd give to patching it | Blue team | One-page analysis |
| Privacy and web | Review my website's security headers (HSTS, Content-Security-Policy, Referrer-Policy) and improve them | Own website | Before-and-after result |

## Checklist

- [ ] Brute-force alert in Wazuh
- [ ] Hash comparison with and without salt
- [ ] Scanning and hardening my lab
- [ ] OWASP Juice Shop audit
- [ ] CVE analysis
- [ ] Review of my website's headers
