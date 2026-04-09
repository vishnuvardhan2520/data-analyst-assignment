# Part 2: Remove duplicates using a loop [cite: 45]
def remove_duplicates(input_string):
    unique_string = ""
    for char in input_string:
        if char not in unique_string:
            unique_string += char
    return unique_string

test_string = "success"
print(remove_duplicates(test_string)) # Output: sucess