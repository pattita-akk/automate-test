def simpleCipher(encrypted, k):
    alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    decrypt = ""
    for letter in encrypted:
        position = alphabet.find(letter)
        positionDecrypt = (position-k)%len(alphabet)
        #positionDecrypt = (position-k)
        decrypt += alphabet[positionDecrypt]
    return decrypt

def main():
    encrypted = input("Encrypted Text:")
    k = int(input("Delay:"))
    print(simpleCipher(encrypted, k))
main()