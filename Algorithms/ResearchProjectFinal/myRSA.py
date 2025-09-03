import math

def find_e(phi): # step 2.3
    e = 0
    for e in range(2, phi):
        if math.gcd(e, phi) == 1:
            break
    return e

def find_d(e, phi): # step 2.4
    for d in range(2, phi):
        if (e * d) % phi == 1:
            return d
    return -1

def generateKeys():
    
    # step 1
    p = 7919 # any prime number will work
    q = 1009 # any prime number will work
    
    # step 2.1
    n = p * q

    # step 2.2
    phi = (p - 1) * (q - 1)
        
    # step 2.3
    e = find_e(phi)

    # step 2.4
    d = find_d(e, phi)

    return e, d, n

def encrypt(m, e, n): # step 3
    return pow(m, e, n)

def decrypt(c, d, n): # step 4
    return pow(c, d, n)

def test(e, d, n):
    status = True

    for m in range(0, n): 

      c = pow(m, e, n)

      decrypted = pow(c, d, n)

      if (m != decrypted):
        status = False

    print(status)

if __name__ == "__main__":
    
    e, d, n = generateKeys()
  
    print(f"Public Key (e, n): ({e}, {n})")
    print(f"Private Key (d, n): ({d}, {n})")

    m = 123
    print(f"Original Message: {m}")

    c = encrypt(m, e, n)
    print(f"Encrypted Message: {c}")

    decrypted = decrypt(c, d, n)
    print(f"Decrypted Message: {decrypted}")

    test(e, d, n)