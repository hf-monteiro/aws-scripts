#!/usr/bin/env python3
import secrets
import string
import sys

import pyperclip


def main():
    if len(sys.argv) <= 1 or not sys.argv[1].isdigit() or int(sys.argv[1]) < 1:
        print("You need to specify a positive length for the secret")
        sys.exit(1)
    secretLength = int(sys.argv[1])
    # secrets (not random) uses a cryptographically secure source
    seed = string.ascii_letters + string.punctuation + string.digits
    secret = "".join(secrets.choice(seed) for _ in range(secretLength))
    pyperclip.copy(secret)
    print(f"The generated secret is: {secret}. It has been copied to your clipboard.")

if __name__ == "__main__":
    main()
