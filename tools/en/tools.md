# Cybersecurity / Cryptography packages

> 🇪🇸 [Versión en español](../tools.md)

## Pentesting / CTF tools

- **dirb** — [https://tools.kali.org/web-applications/dirb](https://tools.kali.org/web-applications/dirb)  
  Scanner for hidden directories and paths in web applications.

- **john** — [https://www.openwall.com/john/](https://www.openwall.com/john/)  
  Password cracker, useful for RSA keys, hashes, etc.

- **john-data** (installed with john) — [https://www.openwall.com/john/](https://www.openwall.com/john/)  
  Wordlists and formats for John the Ripper.

- **gpg** (`gnupg` package, which also includes gpg-agent, gpgv and dirmngr) — [https://gnupg.org/](https://gnupg.org/)  
  Public-key cryptography, signatures, file encryption.

- **gpg-agent** — [https://gnupg.org/](https://gnupg.org/)  
  Handles private keys and GPG sessions.

- **gpgv** — [https://gnupg.org/](https://gnupg.org/)  
  Digital signature verification.

- **gpgsm** — [https://gnupg.org/](https://gnupg.org/)  
  Handles X.509 certificates and S/MIME.

- **dirmngr** — [https://gnupg.org/](https://gnupg.org/)  
  Downloads and manages revocation lists and certificates.

---

## Cryptography / System security

> These libraries aren't installed by hand in the script: apt installs them automatically as dependencies of the tools (GnuPG, John, etc.). I list them here as a reference for what's underneath.

- **libgcrypt20** — [https://gnupg.org/software/libgcrypt/](https://gnupg.org/software/libgcrypt/)  
  Cryptographic library used by GPG and other tools.

- **libgnutls30** — [https://www.gnutls.org/](https://www.gnutls.org/)  
  TLS/SSL implementation.

- **libfido2-1** — [https://github.com/Yubico/libfido2](https://github.com/Yubico/libfido2)  
  FIDO2/WebAuthn authentication.

- **libargon2-1** — [https://github.com/P-H-C/phc-winner-argon2](https://github.com/P-H-C/phc-winner-argon2)  
  Secure password hashing algorithm.

- **libcrypt1** — [https://man7.org/linux/man-pages/man3/crypt.3.html](https://man7.org/linux/man-pages/man3/crypt.3.html)  
  Classic hashing and encryption functions.

- **libcryptsetup12** — [https://gitlab.com/cryptsetup/cryptsetup](https://gitlab.com/cryptsetup/cryptsetup)  
  Backend for LUKS (disk encryption).

- **libssl (via libcurl/gnutls)** — [https://www.openssl.org/](https://www.openssl.org/)  
  Cryptography for HTTPS, TLS, certificates.

---

## Forensics / File manipulation

- **libimage-exiftool-perl** — [https://exiftool.org/](https://exiftool.org/)  
  Reading and editing EXIF metadata (very useful in digital forensics).

- **imagemagick** — [https://imagemagick.org/](https://imagemagick.org/)  
  Image processing, useful in forensics challenges.

- **graphicsmagick** — [http://www.graphicsmagick.org/](http://www.graphicsmagick.org/)  
  Lightweight alternative to ImageMagick.

---

## Networking / Network security

- **bind9-host** — [https://www.isc.org/bind/](https://www.isc.org/bind/)  
  DNS tools (useful for enumeration).

- **bind9-dnsutils** — [https://www.isc.org/bind/](https://www.isc.org/bind/)  
  Includes `dig`, `nslookup`, etc.

- **iputils-ping** — [https://github.com/iputils/iputils](https://github.com/iputils/iputils)  
  Network diagnostics.

- **iproute2** — [https://wiki.linuxfoundation.org/networking/iproute2](https://wiki.linuxfoundation.org/networking/iproute2)  
  Advanced networking tools.

---

## System security / Isolation

- **apparmor** — [https://wiki.ubuntu.com/AppArmor](https://wiki.ubuntu.com/AppArmor)  
  Mandatory Access Control (MAC).

- **bubblewrap** — [https://github.com/containers/bubblewrap](https://github.com/containers/bubblewrap)  
  Sandbox for isolating processes.

---

## CTF utilities

- **file** — [https://man7.org/linux/man-pages/man1/file.1.html](https://man7.org/linux/man-pages/man1/file.1.html)  
  Identifies file types.

- **strings (via binutils)** — [https://www.gnu.org/software/binutils/](https://www.gnu.org/software/binutils/)  
  Extracts text from binaries.

- **objdump / readelf (via binutils)** — [https://www.gnu.org/software/binutils/](https://www.gnu.org/software/binutils/)  
  Binary analysis.

# Cybersecurity tools installation script

Script to install all the tools: [`ciberseguridad.sh`](../ciberseguridad.sh). Designed for Debian-based distributions with apt (Kali, Debian, Ubuntu).

1. **Download the file**
2. Make it executable:
```bash
chmod +x ciberseguridad.sh
```
3. **Run it** with:
```bash
./ciberseguridad.sh
```
