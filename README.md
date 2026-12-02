# sample-aem-scripts

## duplicates.groovy

The script is stored encrypted as `duplicates.groovy.asc`. The plaintext `duplicates.groovy` is listed in `.gitignore` and must never be committed.

### Encrypt (after editing the script)

From the repo folder, in Git Bash or PowerShell:

```
gpg --symmetric --armor --cipher-algo AES256 duplicates.groovy
```

Enter a password when prompted. This writes `duplicates.groovy.asc`. Commit only the `.asc` file and `.gitignore`.

### Decrypt (to run in the Groovy Console)

```
gpg --output duplicates.groovy --decrypt duplicates.groovy.asc
```

Enter the password when prompted. Paste the contents of `duplicates.groovy` into the Groovy Console.

### Notes

- The password is for obfuscation only. It is not strong security.
- Re-encrypt after every edit, or the `.asc` file will be out of date.
