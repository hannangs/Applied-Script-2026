# Exercise 2: MD5 Hash Cracker with Hashcat

Working with password hashes, secure password generation, and password cracking.
The exercise shows why MD5 is unsuitable for passwords: rainbow tables crack short
hashes instantly, and Hashcat brute-forces longer ones in minutes.

## Files

| File | Description |
|---|---|
| `hash.py` | Starter: generates random numeric passwords and their MD5 hashes |
| `safe-hash.py` | Generates 10 random 11-digit passwords, prints only their MD5 hashes |
| `my_passwords.txt` | The 10 MD5 hashes for the cracking challenge |
| `crack-hash.sh` | Cracks MD5 hashes with Hashcat using a mask attack |
| `pwned.png` | Proof a partner cracked these hashes (added via Pull Request) |

## Password policy

- **Length:** 11 digits `[0-9]` (10^11 = 100 billion combinations), beyond rainbow-table coverage.
- **Randomness:** generated with Python's `secrets` module (OS-level cryptographic RNG),
  not `random`, whose Mersenne Twister is predictable and unsafe for security use.

## How to run

```bash
./safe-hash.py > my_passwords.txt      # 10 bare MD5 hashes, one per line
wc -l my_passwords.txt                 # should say 10

./crack-hash.sh my_passwords.txt ?d?d?d?d?d?d?d?d?d?d?d
```
`-m 0` = MD5, `-a 3` = mask attack, `?d` = one digit. In a GPU-less VM, install `pocl-opencl-icd` first.

## Findings

- **CrackStation** (rainbow tables) cracks numeric MD5 up to **8 digits**; at 9+ it returns
  "not found", because the keyspace grows x10 per digit and the table can't store them all.
- **Hashcat** brute-forced all ten 11-digit hashes in about **6 minutes** on CPU — MD5 is fast
  and unsalted, so even "long" passwords fall quickly.
- A real password hash like **bcrypt** or **Argon2** is deliberately slow, turning minutes into years.

## Proof

The required `pwned.png` comes from the partner exchange: a classmate forks this repo,
cracks `my_passwords.txt`, and sends the screenshot back via Pull Request.

<!-- Add after the exchange: ![Pwned - partner cracked all 10 hashes](pwned.png) -->

## Resultat

![Pwned - alla 10 hashes knäckta](pwned.png)

Alla passwords hashes cracked in under 25 minuter! Try harder next time.
