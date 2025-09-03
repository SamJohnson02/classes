from collections import Counter
import json

class Node:
    def __init__(self, char, freq):
        self.char = char
        self.freq = freq
        self.left = None
        self.right = None

    def __lt__(self, other):
        return self.freq < other.freq
    
    def __repr__(self):
        return f"Node(char='{self.char}', freq={self.freq})\n"

def huffmanify(file):

  with open(file, 'r', encoding='utf-8') as file:
      text = file.read()

  char_dict = Counter(text)

  node_list = []

  for char, freq in char_dict.items():
      node_list.append(Node(char, freq))

  node_list.sort(key=lambda node: node.freq)

  print(len(node_list))

  while len(node_list) > 1:
      node1 = node_list.pop(0)
      node2 = node_list.pop(0)
      new_node = Node(None, node1.freq + node2.freq)
      new_node.left = node1
      new_node.right = node2
      node_list.append(new_node)
      node_list.sort(key=lambda node: node.freq)

  root = node_list[0]

  code_dict = {}

  def get_codes(node, current_code=""):
      if node is None:
          return

      if node.char is not None:
          code_dict[node.char] = {
              "binary_code": current_code,
              "freq": node.freq
          }
          print(f"{node.char}: code={current_code}, freq={node.freq}")
          return

      get_codes(node.left, current_code + "0")
      get_codes(node.right, current_code + "1")

  print(root.left)

  if root.char is None:
    get_codes(root)
  else: 
     get_codes(root, '0')


  with open("codes.json", "w", encoding="utf-8") as json_file:
    json.dump(code_dict, json_file, indent=2)

  encoded_text = ''
  for char in text:
      encoded_text += code_dict[char]['binary_code']

  # with open('after.txt', 'w', encoding='utf-8') as file:
      # file.write(encoded_text)

  # get how many 0's you need to add to the string to make it a multiple of 8
  leading_zeros = 8 - len(encoded_text) % 8
  # print(leading_zeros)

  # add the zeros
  encoded_text = ('0' * leading_zeros) + encoded_text

  info = bin(leading_zeros)[2:].zfill(8) # add a byte with the amount of leading zeros added to the encoded text
  # print(info)

  encoded_text = info + encoded_text # combine

  byte_array = bytearray() # creates an array that holds binary bytes
  byte = ''

  # add bytes to the byte array from the encoded text
  for i in range(len(encoded_text)):
      byte += encoded_text[i] 

      if len(byte) == 8:
          byte_array.append(int(byte, 2))
          byte = ''

  # write byte array to binary file
  with open("compressed.bin", "wb") as binary_file:
      binary_file.write(byte_array) 

filename =  'text.txt'

if filename.endswith('.txt'):
  huffmanify(filename)
else:
  print("Unsupported file type.")