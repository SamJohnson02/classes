import json

def decompress(file):
  with open(file, "rb") as f:
    text = f.read()

  bitstring = ''
  for byte in text:
    bitstring += bin(byte)[2:].zfill(8)  # Convert each byte back to 8-bit binary
  # print(bitstring)

  lead_zero = 0
  print('length of bitstring before removal: ', len(bitstring))
  for i in range(8):
     if i < 8:
        lead_zero += int(bitstring[i]) * (2 ** (7 - i))      
  
  # print('lead zero: ', lead_zero)

  bitstring = bitstring[8+lead_zero:] # removes info byte and leading zeros

  print('length of bitstring after removal: ', len(bitstring))

  #get values from json file:
  with open('codes.json', 'r', encoding='utf-8') as file:
    code_dict = json.load(file)

  decoded_output = ''
  i = 0
  while i < len(bitstring):
      matched = False 
      for char, data in code_dict.items():
          binary_code = data["binary_code"]
          match_str = ''
          for j in range(len(binary_code)):
              if i + j < len(bitstring):
                  match_str += bitstring[i + j]
              else:
                  break  
          if match_str == binary_code:
              decoded_output += char
              i += len(binary_code)
              matched = True
              break  # break out of the for loop if matched    
      if not matched:
          break

  # print(decoded_output)  # This will print the decoded characters from the bitstring  

  with open("decompressed.txt", "w", encoding="utf-8") as file:
    file.write(decoded_output)

filename =  'compressed.bin'

if filename.endswith('.bin'):
    decompress(filename)
else:
    print("Unsupported file type.")