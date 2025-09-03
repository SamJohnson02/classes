import math

# Requirements:
# 
# 1: 1<e<φ(n)
# 2: gcd(e,φ(n))=1

p = 3
q = 11

n = (p-1) * (q-1)

e = 5

case1 = (1 < e) and (e < n)
case2 = math.gcd(3, n) == 1

print(case1, case2)

