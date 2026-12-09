## The Formal Definition of a Symmetric Cipher

A symmetric cipher provides a formal framework for encrypting and decrypting information using a shared, secret key. Its structure is defined as a 5-tuple: **(K, M, C, e, d)**.

|   |   |   |
|---|---|---|
|Component|Symbol|Description|
|**Key Space**|`K`|The set of all possible secret keys.|
|**Message Space**|`M`|The set of all possible unencrypted messages, known as plaintexts.|
|**Ciphertext Space**|`C`|The set of all possible encrypted messages, known as ciphertexts.|
|**Encryption**|`e`|The function that transforms a plaintext into a ciphertext using a key. It is formally defined as `e : K × M → C`.|
|**Decryption**|`d`|The function that transforms a ciphertext back into its original plaintext using the same key. It is formally defined as `d : K × C → M`.|

The core property of any symmetric cipher is that decryption perfectly reverses encryption. This is expressed by the formula: `**d(k, e(k, m)) = m**` for every key `k` in `K` and every message `m` in `M`.

For simplicity, the encryption and decryption functions for a specific key `k` are often written as `ek(m)` and `dk(c)`, respectively. The fundamental property thus becomes: `**dk(ek(m)) = m**`

The term "symmetric" originates from the use of the **same key** `**k**` for both the encryption (`e`) and decryption (`d`) processes. This key must be kept secret and shared only between the communicating parties.

## The Kirchhoff Principle and System Security

A foundational concept in modern cryptography is Kirchhoff's Principle, which dictates the assumptions made when assessing a cryptosystem's security.

**Kirchhoff's Principle:** The security of a symmetric cryptosystem should depend only on the secrecy of the key, not on the secrecy of the encryption algorithm itself.

This means that in any security analysis, it is assumed that an adversary knows the complete details of the cryptosystem, including the encryption function `e` and the decryption function `d`. The only element they do not possess is the specific secret key `k` being used.

## Criteria for a Successful Cipher

For a symmetric cipher to be considered successful, it must balance practicality with security. These requirements can be formalized into four key properties:

1. **Ease of Encryption:** For any given key `k` and message `m`, it must be computationally "easy" to compute the ciphertext `ek(m)`. This ensures the cipher is practical for everyday use.
2. **Ease of Decryption:** For any given key `k` and ciphertext `c`, it must be computationally "easy" to compute the original plaintext `dk(c)`.
3. **Ciphertext-Only Attack Resistance:** Given one or more ciphertexts (`c1, ..., cn`), it must be "very difficult" to obtain the corresponding plaintexts (`m1, ..., mn`) without knowing the secret key `k`.
4. **Known-Plaintext Attack Resistance:** Given one or more pairs of plaintexts and their corresponding ciphertexts `(m1, c1), ..., (mn, cn)`, it must be "very difficult" to find the plaintext of any _new_ ciphertext `c` (where `c` is not in the set `{c1, ..., cn}`) without knowing the key.

Property 4 is significantly more restrictive and a much stronger security guarantee than property 3. A system that satisfies property 4 is considered secure against a **known-plaintext attack**. Classical ciphers like simple Substitution or De Vigenère ciphers satisfy properties 1, 2, and largely 3 (if statistical analysis is difficult), but they fail property 4. If an attacker obtains a sufficient number of plaintext-ciphertext pairs, they can deduce the key and decrypt any subsequent message.

## Encoding Schemes: The Foundation for Digital Cryptography

Modern cryptography operates on numbers and binary data, not directly on letters. An **encoding scheme** is a publicly known method for converting one type of data into another, such as text into numbers.

**ASCII (American Standard Code for Information Interchange)** is a common example. It uses one byte (a string of 8 bits) to represent up to 2⁸ = 256 different characters, including letters, numbers, and symbols.

|   |   |   |   |   |   |   |
|---|---|---|---|---|---|---|
|Character|Decimal|Binary||Character|Decimal|Binary|
|(space)|32|`00100000`||a|97|`01100001`|
|`(`|40|`00101000`||b|98|`01100010`|
|`.`|46|`00101110`||...|...|...|
|A|65|`01000001`||y|121|`01111001`|
|B|66|`01000010`||z|122|`01111010`|

Using this, any plaintext can be converted into a sequence of bytes, which can be treated as a sequence of numbers (from 0 to 255) or a long binary string.

**Example: Encoding "Bed bug."** The sentence is converted character by character:

|   |   |   |   |   |   |   |   |
|---|---|---|---|---|---|---|---|
|B|e|d|(space)|b|u|g|.|
|66|101|100|32|98|117|103|46|
|`01000010`|`01100101`|`01100100`|`00100000`|`01100010`|`01110101`|`01100111`|`00101110`|

The resulting bitstream is: `0100001001100101011001000010000001100010011101010110011100101110`

This allows cryptographic operations to be defined over sets of numbers. To resist a **brute-force attack** (where an attacker tries every possible key), the key space `K` must be sufficiently large. A common benchmark is a key size of at least 80 bits, meaning `|K| ≥ 2⁸⁰`.

## Examples and Analysis of Symmetric Ciphers

### Sum Modulo p (Caesar's Shift)

This cipher generalizes the classic Caesar shift using modular arithmetic.

- **Spaces:** `K = M = C = Z/pZ` (the integers modulo `p`).
- **Encryption:** `ek(m) := k + m (mod p)`
- **Decryption:** `dk(c) := c - k (mod p)`

**Analysis:**

- Properties 1 & 2 (Easy to encrypt/decrypt): Yes, modular addition and subtraction are fast.
- Property 3 (Ciphertext-only attack): Yes, without knowing the key, it is difficult to determine the original message from ciphertexts alone, especially for a large `p`.
- Property 4 (Known-plaintext attack): **No.** This cipher is vulnerable. If an attacker obtains a single plaintext-ciphertext pair `(m, c)`, they can instantly calculate the key via `k = c - m (mod p)`.

To be secure against brute-force attacks, `p` should be large, for example, `p ≈ 2¹⁶⁰`.

### Multiplication Modulo p

This cipher uses modular multiplication instead of addition.

- **Spaces:** `K = (Z/pZ)*` (the invertible elements modulo `p`), `M = C = Z/pZ`. The key `k` must be invertible to allow for decryption.
- **Encryption:** `ek(m) := k · m (mod p)`
- **Decryption:** `dk(c) := k⁻¹ · c (mod p)`

**Analysis:**

- Properties 1 & 2: Yes, modular multiplication and finding the modular inverse (for decryption) are efficient operations.
- Property 3: Yes, this is generally secure against ciphertext-only attacks.
- Property 4: **No.** This cipher is also vulnerable to a known-plaintext attack. Given a pair `(m, c)` where `m` is invertible, the key is found via `k = c · m⁻¹ (mod p)`.

### Multiplication in N (and its failure)

If multiplication is performed over the natural numbers `N` instead of `Z/pZ`, the cipher becomes critically insecure.

- **Encryption:** `ek(m) = k · m` (in `N`)

**Analysis:** This system fails even property 3 (ciphertext-only attack resistance) due to the properties of integer division.

- **Demonstration (GCD Attack):** All ciphertexts `c₁, c₂, c₃, ...` are multiples of the secret key `k`. Therefore, `k` must be a factor of the greatest common divisor (GCD) of all intercepted ciphertexts: `k | gcd(c₁, c₂, c₃, ...)`. This severely narrows down the possible values for `k`.

**Example:** An attacker intercepts ciphertexts: `c₁ = 106891`, `c₂ = 138420`, `c₃ = 569060`, `c₄ = 621352`. They compute `gcd(c₁, c₂, c₃, c₄) = 769`. Since 769 is prime, the key `k` must be 769. The attacker can now decrypt any message by dividing the ciphertext by 769.

- `m₁ = 106891 / 769 = 139`
- `m₂ = 138420 / 769 = 180`
- ...and so on.

The "mixing effect" of modular arithmetic prevents this type of attack, which is why it is preferred.

### Affine Ciphers

Affine ciphers combine multiplication and addition, using a two-part key.

- **Spaces:** `K = (Z/pZ)* × Z/pZ`, `M = C = Z/pZ`. The key is a pair `k = (k₁, k₂)`, where `k₁` must be invertible modulo `p`.
- **Encryption:** `ek(m) = k₁ · m + k₂ (mod p)`
- **Decryption:** `dk(c) = k₁⁻¹ · (c - k₂) (mod p)`

**Analysis:**

- This cipher fails property 4. An attacker only needs two plaintext-ciphertext pairs to create a system of two linear equations with two unknowns (`k₁` and `k₂`), which can be solved to find the key.
- **Importance of Invertibility:** If `k₁` is not invertible modulo `p`, the cipher is broken. For example, using `e(m) = 13m + 5` in `Z/26Z`, `13` is not invertible. This results in different plaintexts like "love" and "hate" both encrypting to the same ciphertext "SFSF," making unique decryption impossible.

**Example: Encrypting "sparky"**

- **Parameters:** `p=26`, key `k=(3, 5)`. Encryption is `ek(m) = 3m + 5 (mod 26)`.
- **Plaintext:** "sparky" → `18 15 0 17 10 24`
- **Encryption Process:**
    - `s` (18): `3 * 18 + 5 = 59 ≡ 7 (mod 26)` → `H`
    - `p` (15): `3 * 15 + 5 = 50 ≡ 24 (mod 26)` → `Y`
    - `a` (0): `3 * 0 + 5 = 5 ≡ 5 (mod 26)` → `F`
    - `r` (17): `3 * 17 + 5 = 56 ≡ 4 (mod 26)` → `E`
    - `k` (10): `3 * 10 + 5 = 35 ≡ 9 (mod 26)` → `J`
    - `y` (24): `3 * 24 + 5 = 77 ≡ 25 (mod 26)` → `Z`
- **Ciphertext:** `HYFEJZ`

### XOR Cipher (Stream Cipher)

This cipher operates on individual bits using the exclusive OR (XOR) operation.

- **XOR Definition:** The XOR of two bits, `a ⊕ b`, is the same as addition in `Z/2Z`.
    - `0 ⊕ 0 = 0`
    - `0 ⊕ 1 = 1`
    - `1 ⊕ 0 = 1`
    - `1 ⊕ 1 = 0`
- For binary strings of the same length, XOR is applied bit-by-bit. Example: `10110 ⊕ 11010 = 01100`.
- A key property is that `a ⊕ a = 00...0`.
- **Spaces:** `K = M = C` are binary strings of a fixed length `B`.
- **Encryption:** `ek(m) = k ⊕ m`
- **Decryption:** `dk(c) = k ⊕ c`. This works because `k ⊕ (k ⊕ m) = (k ⊕ k) ⊕ m = 0 ⊕ m = m`.

**Analysis:**

- This cipher is extremely fast but fails property 4. With a single known `(m, c)` pair, the key is immediately exposed: `k = c ⊕ m`.
- **Vernam's One-Time Pad:** If the key `k` is truly random, is as long as the message, and is **used only once**, this system is proven to be perfectly secure.

### Hill Cipher (Block Cipher)

The Hill cipher operates on blocks of characters (vectors) instead of single characters. It is an affine cipher generalized to linear algebra.

- **Setup:** The plaintext is broken into blocks of `n` characters, treated as vectors in `(Fp)n`. The key consists of an invertible `n × n` matrix `k₁` and a vector `k₂`.
- **Encryption:** `ek(m) = k₁ · m + k₂ (mod p)`
- **Decryption:** Requires solving the system of linear equations. If `det(k₁)` is invertible in `Z/pZ`, the equation `k₁U = B` has a unique solution `U = k₁⁻¹B`.

**Example 1: Encryption**

- **Parameters:** `p = 13`, `k₁ = [[5, 7], [8, 4]]`, `k₂ = [2, 5]`. Encrypt plaintext block `m = [3, 7]`.
- **Process:**
    1. Compute `k₁ · m`: `[[5, 7], [8, 4]] * [3, 7] = [15+49, 24+28] = [64, 52]`
    2. Add `k₂`: `[64, 52] + [2, 5] = [66, 57]`
    3. Reduce modulo 13: `[66, 57] ≡ [1, 5] (mod 13)`
- **Ciphertext block:** `[1, 5]`

**Example 2: Decryption**

- **Parameters:** `p = 31`, `k₁ = [[11, 2], [12, 3]]`, `k₂ = 0`. The ciphertext is `8 13 21 14`.
- **Process:** The ciphertext is processed in blocks of two.
    1. **Decrypt block** `**[8, 13]**`**:** We must solve the system `k₁ * [x, y] = [8, 13]`:
    2. Solving this system yields `x = 17` and `y = 19`.
    3. **Decrypt block** `**[21, 14]**`**:** Similarly, solving `k₁ * [x, y] = [21, 14]` yields `x = 28` and `y = 27`.
- **Plaintext:** The full plaintext is `17 19 28 27`.

### Modern Block Ciphers: DES and AES

The simple ciphers described above illustrate fundamental principles but are not secure enough for modern applications. They often serve as building blocks for more complex and robust algorithms.

- **DES (Data Encryption Standard):** Developed in the 1970s, DES was the standard block cipher for over 25 years. It operates on 64-bit blocks of plaintext and produces 64-bit ciphertext blocks.
- **AES (Advanced Encryption Standard):** Introduced in 2001 as a replacement for DES, AES is the current standard. It operates on 128-bit blocks and is widely used in internet commerce and secure communications.

Both DES and AES are symmetric ciphers. They are vulnerable to known-plaintext attacks in principle, which necessitates frequent key changes. The challenge of securely exchanging these secret keys is a primary motivation for the development of asymmetric (public-key) cryptography.