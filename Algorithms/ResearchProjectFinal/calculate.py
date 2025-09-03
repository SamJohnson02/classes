# Public Key (91, 23)
# Private Key: (91, 47)
# 0<= m < 91

status = True

for i in range(0,91): 

  value = i
  print('starting: ', value)

  encrypyt = pow(value, 23, 91)
  print('encrypted: ', encrypyt)

  decrypted = pow(encrypyt, 47, 91)
  print('decrypted: ', decrypted)
  print('')

  if (value != decrypted):
    status = False

print(status)