# Password Checker

Check whether a password has appeared in a known data breach, using the [Pwned Passwords](https://haveibeenpwned.com/Passwords) API.

## Usage

**macOS / Linux** (needs `curl` and `sha1sum`)

```bash
./check-password.sh 'your-password'
```

**Windows (PowerShell)**

```powershell
.\check-password.ps1 'your-password'
```

Example output:

```
This password has been seen 1,234 times before in data breaches!
```

## Is it safe?

Your password never leaves your machine. It is hashed locally with SHA-1, and only the first 5 characters of the hash are sent to the API. The script then looks for the rest of the hash in the list of matches that comes back.

The password may be saved in your shell history, since it is passed as an argument.
