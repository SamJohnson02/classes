def longest_palindromic_subsequence(s):
    n = len(s)
    y = []
    for i in range(n):
        y.append([0] * n)

    for i in range(n):
        y[i][i] = 1

    # Fill the y table bottom-up
    for length in range(2, n + 1):  # length of the substring
        for i in range(n - length + 1):
            j = i + length - 1
            if s[i] == s[j]:  # If both characters match
                y[i][j] = y[i + 1][j - 1] + 2
            else:  # If they don't match, take the maximum possible LPS
                y[i][j] = max(y[i + 1][j], y[i][j - 1])

    # Recover the longest palindromic subsequence
    i, j = 0, n - 1
    lps_front = []
    lps_back = []

    while i <= j:
        if s[i] == s[j]:  # If characters match, they are part of LPS
            lps_front.append(s[i])  # Add to front half
            if i != j:  # Avoid duplicate in middle for odd-length LPS
                lps_back.append(s[j])  # Add to back half
            i += 1
            j -= 1
        elif y[i + 1][j] >= y[i][j - 1]:  # Move towards the longer subsequence
            i += 1
        else:
            j -= 1

    # Construct the full LPS
    full_lps = ''.join(lps_front + lps_back[::-1])

    return full_lps


# Example Usage
print(longest_palindromic_subsequence("character"))  # Output: "carac"
print(longest_palindromic_subsequence("bbbab"))      # Output: "bbbb"
print(longest_palindromic_subsequence("cbbd"))       # Output: "bb"
