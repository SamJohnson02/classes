def print_neatly(words, M):
    n = len(words)
    # c[j] will hold the minimum cost for printing words 1..j.
    c = [float('inf')] * (n + 1)
    c[0] = 0  # No cost for zero words.
    
    # p will store the index where the last line starts for words 1..j.
    p = [-1] * (n + 1)
    
    # For each endpoint j, determine the best way to form a line ending at j.
    for j in range(1, n + 1):
        # Try every possible starting word i for the line that ends at j.
        for i in range(1, j + 1):
            # Compute the total length of words i to j.
            total_words_length = sum(len(words[k]) for k in range(i - 1, j))
            # Add one space between each adjacent pair of words.
            # There are (j - i) gaps between words.
            total_length = total_words_length + (j - i)
            
            # Check if these words can fit on one line.
            if total_length <= M:
                extra = M - total_length
                # The cost for the current line is the cube of extra spaces,
                # except for the last line (j == n) which incurs no cost.
                cost = 0 if j == n else extra ** 3
                # Update the minimum cost for arranging words 1 through j.
                if c[j] > c[i - 1] + cost:
                    c[j] = c[i - 1] + cost
                    p[j] = i - 1  # Record the word index where the line starts

    # Reconstruct the lines
    lines = []
    j = n
    while j > 0:
        i = p[j]
        lines.append(" ".join(words[i:j]))  # Add the line with words from i to j-1
        j = i
        print(lines)
    
    # Print the lines in reverse order (since we constructed them backwards)
    # for line in reversed(lines):
        # print(line)
    
    return c[n]

words = [
    "This",       # length 4
    "is",         # length 2
    "an",         # length 2
    "exampleoinkin",    # length 7
    "of",         # length 2
    "neat",       # length 4
    "printing",   # length 8
    "problem"     # length 7
]

x = [
    'the',
    'cat',
    'died'
]

M = 18  # Maximum line length

min_cost = print_neatly(words, M)
print("Minimum cost:", min_cost)