# Digital traps with Canarytokens

> 🇪🇸 [Versión en español](../README.md)

Detecting an intruder with decoy files, links and websites that alert me as soon as someone touches them.

> **Status:** completed. All 3 traps are created and documented. I'm still waiting for the cloned-website trap to fire on its own.

## What a canarytoken is

A canarytoken (or *honeytoken*) is a fake resource with no legitimate use: a document, a URL or a website. Since nobody should touch it, **any access is suspicious by definition**. When someone opens or uses it, the token "phones home" and I get an alert with details about the access.

I use [canarytokens.org](https://canarytokens.org/generate), Thinkst's free service: it needs no account and nothing to install. It can also be self-hosted ([repository](https://github.com/thinkst/canarytokens)).

### Why it's useful

- **Almost no false positives:** if it fires, someone touched something they shouldn't have.
- **It detects what other defenses miss:** an intruder who has already got in with valid credentials, or an employee snooping where they shouldn't.
- **Zero cost** and minutes to set up.

## How it works

```
Intruder opens the document / visits the URL / clones the website
        ↓
The token makes a request (HTTP or DNS) to canarytokens.org
        ↓
canarytokens.org logs: token, date and time, source IP, user-agent, geolocation
        ↓
I get an email alert with the memo that identifies the trap
```

## Lab

- **Alerts:** email
- All the traps are on **my own devices or domains**.

## Trap 1: Word document

**Type:** MS Word Document

**How it works:** the .docx embeds a remote resource. When it's opened, Word tries to load it and that triggers the alert.

<img src="../img/word-token-explicacion.png" width="400" alt="Explanation of the Word document token">

**Settings when creating it:**

<img src="../img/word-token-ajustes.png" width="400" alt="Word document token settings">

> **Note — AI/Agent Guardrail:** Canarytokens includes an option to embed text in the document (usually Base64) designed to **confuse AI agents** that process the file. The panel itself warns that testing it with your own AI account may trigger its safeguards and get the account suspended, so **it's best not to test it against your own assistant**. It's a defense designed for the age of automated agents.

> ⚠️ **Warning:** the sample document ([`files/prueba_nivel.docx`](../files/prueba_nivel.docx)) is a **live canarytoken**: if it's opened, it triggers an alert. It's published for informational purposes only. See the [full warning](../files/en/README.md).

**Thing to check:** Word opens downloaded files in **Protected View**, which blocks remote content. The alert only fires after clicking "Enable Editing". It also doesn't fire if the file is opened in Google Drive, in a mobile viewer or converted to PDF.

**Result:** verified. The alert fires when the document is opened (checked with my own test).

## Trap 2: URL (Web bug)

**Type:** Web bug

**How it works:** it's a unique URL. Any visit generates an alert.

<img src="../img/web-bug-activo.png" width="400" alt="Web bug created and active">

### How to disguise the link

The token's URL can't be changed, but it can be disguised so it doesn't stand out:

- **A "Fast Redirect" token** instead of a Web bug: it logs the access and also redirects to a real website of your choice, so whoever clicks doesn't land on a blank page and it looks like a normal link.
- **A URL shortener** (bit.ly, etc.): it hides the canary's URL naturally.
- **Your own label** as the link text ("Shared document", "Check this out") instead of another company's name.
- **A QR code** pointing to the canary, for the "mobile" version.

> The mismatch between the visible text and the link's real destination is precisely the phishing technique. That's why this exercise also teaches you to distrust links and check where they lead before clicking.

**Result:** verified. I received several hits; see the results table.

## Trap 3: cloned website (Cloned Website)

**Type:** Cloned Website (JavaScript) · own domain: **hifa.es**

**How it works:** a small JavaScript snippet is added to my website's pages. If someone copies the site and hosts it on another domain (typical in phishing, to imitate a real website), the JavaScript detects that the domain isn't the original one and triggers the alert. It's used to **detect clones of your own website**.

**Deployment:** JavaScript inserted into hifa.es (my own website).

**Snippet inserted into hifa.es:**

```javascript
if (window.location.hostname != "hifa.es"
    && !window.location.hostname.endsWith(".hifa.es")) {
  var p = !document.location.protocol.startsWith("http") ? "http:" : document.location.protocol;
  var l = location.href;
  var r = document.referrer;
  var m = new Image();
  m.src = p + "//canarytokens.com/tags/qvb824mbw96dyqye73cwqh30h/post.jsp?l="
    + encodeURI(l) + "&r=" + encodeURI(r);
}
```

The `if` is the key: the token **only alerts when the page is loaded from a domain other than hifa.es**, that is, when someone has cloned the website and hosts it somewhere else. Normal visitors to hifa.es trigger nothing.

> 📸 Screenshot: alert when the cloned website is loaded from another domain (pending, I'm waiting for someone to trigger it)

**Result:** _I expect an email with the IP the cloned website was launched from_

**Ethics:** only tested on my own website.

## Results

| Trap | Did it fire? | What triggered it |
|---|---|---|
| Word document | Yes | My own test, from a residential IP in Spain |
| URL (Web bug) | Yes, several times | Several residential IPs in Spain (people) and one Google Cloud IP (automated access, not a person) |
| Cloned website (hifa.es) | Pending | It only fires if the website is loaded from a domain other than hifa.es |

> **Interesting finding:** the Web bug didn't only log clicks from people (Spanish residential IPs) but also an access from a Google Cloud IP. Nobody was looking: it was a preview or an automated scanner (messaging apps and email often open a link to check it before showing it). It teaches you not to confuse automated access with a real person.

> **About the IPs:** each alert includes the source IP, which is personal data. I describe the type of IP (residential / cloud) but I don't publish the full addresses.

### How to read an alert

- **Token / memo:** identifies which trap fired. That's why each trap has a memo saying where it is.
- **Source IP:** where the access came from. Looking it up (for example with `whois` or ipinfo.io) tells a person (a home or mobile ISP IP) apart from a bot or a cloud service.
- **User-agent:** which program made the request (browser, Word, a bot…).

> Note: the IPs and data in the alerts are personal data. They aren't published, and they're covered up in the screenshots.

## Use in a small business

- **A decoy document** with an attractive name (`Payroll`, `Passwords`) in the shared folder or the NAS: it detects anyone snooping where they shouldn't.
- **Cloned website:** detects when someone copies the company's website to run a phishing campaign against its customers.
- **A decoy URL** in a notes file or the internal wiki, labeled as an "admin panel".
- **Fake credentials** (AWS API keys token) on the administrator's computer or in a repository: they detect credential theft. *Idea for a fourth trap later on.*

**What to do when one fires:** identify the trap by its memo, check whether the access was legitimate and, if it wasn't, treat it as an incident: review the device, change passwords and block the IP if it's external.

**Key point:** the hard part isn't creating the traps but placing them where an intruder would really look.

## My own idea: a decoy credit card

A credit card canarytoken is a fake card that alerts you when someone tries to charge or use it. It wasn't available to generate on canarytokens.org, but I think it's a very powerful idea for detecting data theft, so I'm writing it down as a use case.

**The scenario I came up with:** put a fake card in a database, alongside real cards. It would work as a last line of defense: if an attacker gets past every security barrier and manages to dump the card database, the alarm would go off as soon as they tried to use the decoy card. That way I'd find out about the card theft even if everything else had failed.

## Limitations

- They depend on the intruder touching them: they don't replace other defenses.
- Some can be avoided (Protected View in Word, opening documents offline).
- Messaging app previews and email scanners can trigger them without a person behind them.
- The logged IP may belong to a VPN, Tor or a proxy.

## Ethics

The traps are only deployed on my own devices or domains, or with explicit permission. The IPs and data in the alerts are personal data: they aren't published, and they're covered up in the screenshots.

## Resources

- [canarytokens.org](https://canarytokens.org/generate)
- [Canarytokens documentation](https://docs.canarytokens.org/guide/)
- [Thinkst Canarytokens repository](https://github.com/thinkst/canarytokens)
