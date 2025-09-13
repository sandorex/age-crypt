# age-crypt
Example repository to use age (and optionally sops) to encrypt parts of the repository

Uses git `filter` and `diff` drivers so its almost seamless experience

## age
Basically it uses the `key.txt` and `pub.key.txt` so you could have multiple keys that decrypt the same secrets

## sops
Works very simmilar to `age` and uses the same `key.txt` but it allows more configuration in `.sops.yaml` to change which file is encrypted using which keys also supports some nice features like recrypting files when you change the keys
