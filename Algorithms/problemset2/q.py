def longest_common_subsequence(str1, str2):
    m = len(str1)
    n = len(str2)

    # 2d array to store the lcs
    table = [["" for i in range(n + 1)] for i in range(m + 1)]

    # loop through string 1
    for i in range(m): 
        # loop through string 2
        for j in range(n): 
            # check if the characters at the position are equal
            if str1[i] == str2[j]: 
                table[i + 1][j + 1] = table[i][j] + str1[i]
            else:
                table[i + 1][j + 1] = max(table[i][j + 1], table[i + 1][j], key=len)

    return table[m][n]

def longest_palindromic_subsequence(s):
    building_string = s[0]
    breaking_string = s[1:]
    center_char = ''
    center_char_of_lcs = ''
    lcs = ''
    current_lcs = ''

    for i in range(len(s) -1):

        if breaking_string[0] != building_string[0]:
            center_char = breaking_string[0]
            breaking_string = breaking_string[1:]
          
        current_lcs = longest_common_subsequence(breaking_string, building_string)

        if len(current_lcs) > len(lcs):
            lcs = current_lcs
            center_char_of_lcs = center_char

        if center_char != '':
            building_string = center_char + building_string
            center_char = ''
    
    return lcs[::-1] + center_char_of_lcs + lcs

s = 'supercalifragilisticexpialidocious'
print(longest_palindromic_subsequence(s))
# output = supeclifilcepus

# time complexity: O(n^3)
# space complexity: O(n^2)