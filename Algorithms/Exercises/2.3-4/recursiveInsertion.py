def sort(arr, p, q):
    if p < q:
        sort(arr, p, q - 1)
        insert(arr, q)

def insert(arr, q):
    key = arr[q]
    i = q -1

    while arr[i] > key and i >= 0:
        arr[i + 1] = arr[i] 
        i -= 1
  
    arr[i + 1] = key

arr = [5,2,4,6,1,3]
sort(arr, 0, len(arr) - 1)
print(arr)
