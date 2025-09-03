def parent(i):
  return (i-1) // 2

def left(i):
  return (i*2) + 1

def right(i):
  return (i*2) + 2

def max_heapify(A, i, heapsize):
  l = left(i)
  r = right(i)
  if l < heapsize and A[l] > A[i]:
    largest = l
  else:
    largest = i
  if r < heapsize and A[r] > A[largest]:
    largest = r
  if largest != i:
    temp = A[i]
    A[i] = A[largest]
    A[largest] = temp
    max_heapify(A, largest, heapsize)

def build_max_heap(A, heapsize):
  for i in range (len(A)//2 -1, -1, -1):
    max_heapify(A, i, heapsize)

def heap_sort(A):
  heapsize = len(A)
  build_max_heap(A, heapsize)
  for i in range(heapsize-1, 0, -1):
    A[0], A[i] = A[i], A[0]
    heapsize -= 1
    max_heapify(A, 0, heapsize)

x = [-100,0,0,0,0,-1220,0,234,13,465,87654,23,3262346,34,6234,23462,34623,4623,4623,4623,46,2346,236,2436425,61555]

print(x)
heap_sort(x)
print(x)