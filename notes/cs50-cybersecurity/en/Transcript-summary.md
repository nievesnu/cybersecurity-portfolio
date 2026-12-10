# [CS50 Cybersecurity – Full Course](https://www.youtube.com/watch?v=9HOpanT0GRs): summarized transcript

> 🇪🇸 [Versión en español](../Transcripcion-resumida.md)

## Contents

1. [Introduction](#000--311--introduction)
2. [Securing accounts](#311--11618--securing-accounts)
3. [Securing data](#11618--31140--securing-data)
4. [Securing systems](#31140--42848--securing-systems)
5. [Securing software](#42848--62614--securing-software)
6. [Preserving privacy](#62614--end--preserving-privacy)

---

## 0:00 – 3:11 · Introduction
- Introduces the course. You have to lock everything down, while the attacker only needs to find one flaw. That's why prevention isn't enough: you also have to **detect** (audit and monitor), and AI can help with that.
- If you raise the attacker's cost enough, they may go after someone else.

## 3:11 – 1:16:18 · Securing accounts
- **3:11** Uses a house key as an example to separate two ideas: **authentication** (proving who you are) and **authorization** (what you have access to). The username can be public; the password can't.
- **6:00** Two attacks: **dictionary** (trying real words) and **brute force** (trying everything).
- **9:00–21:00** Live demo in Python (`crack.py`), asking the audience for answers:
  - A 4-digit PIN has 10,000 combinations and is cracked in milliseconds.
  - With 4 letters (upper and lower case) there are about 7 million, a few seconds.
  - With 4 characters out of 94 possible there are about 78 million. Here he laughs at how Hollywood movies portray it.
  - With 8 characters there are about 6 quadrillion. Conclusion: what matters is length.
- **21:00** Audience questions: biometrics, and why some systems still use 4-digit PINs (usability).
- **24:00–36:00** Recommendations from **NIST**, the US standards body:
  - At least 8 characters, and sites should accept up to 64 (a long phrase is better than something short and odd).
  - Block leaked passwords, dictionary words, sequences like "1234" or "aaaa", and things like "gmailpassword".
  - No hints or security questions ("what was your first pet's name?").
  - **Don't force password changes every X months**, because people end up using password1, password2…
  - Limit failed attempts, like the iPhone lockout after 10 errors.
- **38:00** **2FA/MFA**: the factors are something you know, something you have and something you are. Explains one-time passwords (OTP) and physical key fobs. **SMS is weaker than an authenticator app**, because of *SIM swapping* (convincing your carrier to move your number to another SIM).
- **45:00** **Keyloggers** and other malware. Advice: don't log in on other people's computers.
- **48:00** **Credential stuffing**: trying passwords leaked from one site on other sites. That's why you shouldn't reuse them.
- **50:00** **Social engineering**: he asks the audience to write a password on a piece of paper, and many do. That's the lesson.
- **53:00** **Phishing**: fake emails and websites, "what was your favorite song as a kid?" posts, and checking the URL before clicking.
- **58:00** **Machine-in-the-middle** attack, only introduced briefly.
- **1:00:00** Solutions:
  - **Single sign-on** (SSO, "Sign in with Google").
  - **Password managers** (1:05): they generate passwords, store them and only fill them in on the genuine domain. He recommends the ones built into the system (iCloud Keychain, Google, Microsoft).
- **1:12** Question about AI voice cloning: turn off your bank's voice verification.
- **1:15** Introduces **passkeys**, which come up again later.

## 1:16:18 – 3:11:40 · Securing data
- **1:18–1:30** Why sites shouldn't store passwords as they are, but as a **hash** (with fruit examples: apple, banana, cherry…).
- **1:30** **Rainbow tables** (precomputed hashes). If two users have the same password they get the same hash, which is fixed with **salting**.
- **1:42** "Don't roll your own crypto."
- **1:45–1:54** How many different hashes there are, what to do if a site emails you your forgotten password in plain text (a bad sign), companies' responsibility after a breach, the **SHA-2/SHA-3** family, and why a hash can't be reversed.
- **1:57** **Codes vs. ciphers**: codebooks, the decoder ring from *A Christmas Story*, Enigma.
- **2:03–2:12** Keys, the **Caesar cipher** and a challenge: decrypt a message. The answer comes around 2:12.
- **2:15** Algorithms are public; the secret is in the key.
- **2:21** The **symmetric key** problem (how do you share the secret the first time?) leads to **public/private keys**. Explains **RSA** (2:27) and **Diffie-Hellman** (2:30), with simple math.
- **2:33–2:42** **Digital signatures**: you sign with the private key and verify with the public one. Hashing (one-way) vs. encryption (reversible).
- **2:45** **How passkeys work** under the hood: the site sends you a challenge and your device signs it.
- **2:51** Encryption in transit vs. **end-to-end encryption** (the example of Alice, Bob and Eve, who eavesdrops).
- **2:57** Deleting a file doesn't really delete it. Secure deletion, **full-disk encryption** (at rest) and SSD wear.
- **3:09** **Quantum computing**: qubits and the threat they pose to current encryption.

## 3:11:40 – 4:28:48 · Securing systems
- **3:12** Open vs. secured **Wi-Fi** (WPA).
- **3:15–3:30** **HTTP vs. HTTPS**: your ISP or hotel can inject ads into pages. Explains what an HTTP request looks like inside (with the envelope metaphor), IP addresses and **session cookies** (like a nightclub hand stamp).
- **3:33** **Certificates** and certificate authorities.
- **3:36–3:45** **SSL stripping** attack with the look-alike domain "examp1e.com" (a 1 instead of an l). The server-side defense is the **HSTS** header.
- **3:48** ISPs that inject things into your traffic.
- **3:51** **VPN** (hides your IP) and **SSH** (demo connecting to a Stanford server).
- **3:57** **Ports** (22, 80, 443…) and **penetration testing** or ethical hacking (4:00).
- **4:03–4:15** **Firewalls**, deep packet inspection and **proxies**. How a company or university can see your HTTPS traffic if it installs its own certificate on your device.
- **4:15–4:28** **Malware**: viruses, worms, botnets and **denial-of-service attacks (DoS/DDoS)**. Antivirus, automatic updates and **zero-day attacks**.

## 4:28:48 – 6:26:14 · Securing software
- **4:30** Mini introduction to **HTML** (tags and links) and **link phishing** (the text says harvard.edu but the link goes to yale.edu).
- **4:42–5:00** **XSS (cross-site scripting)**: example with a Google search for "cats", injecting `<script>alert('attack')</script>`. Reflected (4:48, URL with %-encoded characters) and stored (4:57, in an email) variants.
  - The defense is **escaping characters** (`&lt;` and friends) and the **Content-Security-Policy** header (5:03).
- **5:09–5:30** **SQL injection**: a `'; DELETE FROM users; --` that wipes the users table and the classic `' OR '1'='1` to log in without a password. The defense is **prepared statements**. At the end (5:30) he mentions command injection with `system`/`eval`.
- **5:33–5:41** **Never trust browser-side validation**: attributes like `disabled` or `required` can be removed in seconds. You always have to validate on the server too.
- **5:42–5:57** **CSRF**: an Amazon "Buy now" button triggered from an `<img>` tag or a form that submits itself with JavaScript. The defense is **CSRF tokens**. He recommends **OWASP**.
- **5:58** Break, and then:
  - **6:00** **Buffer overflow** (how memory, the stack and the return address work), cracking and reverse engineering.
  - **6:12** Open source vs. closed source.
  - **6:15** App stores and "walled gardens", **code signing**, and what happens if a trusted app turns malicious.
  - **6:24** Vulnerability databases: **CVE, CVSS, EPSS**.

## 6:26:14 – end · Preserving privacy
- **6:27** Browser history and **server logs**: clearing your history doesn't erase what the server knows.
- **6:33** The **Referer** header (tells the site where you came from) and how to limit it.
- **6:45** User-Agent and **browser fingerprinting**. A VPN does **not** prevent fingerprinting.
- **6:51** Local storage (localStorage) and calls with a faked number (spoofing).
- **6:54** **Session cookies** vs. **tracking cookies**.
- **7:00** **Tracking parameters** in URLs (click IDs).
- **7:06** **Third-party cookies**: the example of an ad image loaded by Harvard, Yale and Stanford at the same time, so the third party sees your whole journey.
- **7:15** A ranking of browsers by privacy (Firefox comes out well) and **incognito mode**.
- **7:18** **Supercookies** injected by ISPs.
- **7:24** Unencrypted **DNS** (port 53), which reveals which sites you visit. **DNS over HTTPS / TLS**.
- **7:33** **VPN** again: what it solves and what it doesn't.
- **7:36** **Tor** (onion routing) and its limits.
- **7:42** **Location**: apps with "always" access. Ends with more examples of the data we give away.
