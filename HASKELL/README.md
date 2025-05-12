# Wiedźmin - Gra w Haskellu:
---
### Aby włączyć grę należy:

1. Posiadać zainstalowany GHC wraz z bibliotekami random i time

2. Przejść do folderu HASKELL:
```
cd HASKELL
```

3. Skompilować program:
```
ghc -odir build -hidir build --make Witcher.hs
```

4. Uruchomić grę:
```
.\Witcher.exe
```

5. TYMCZASOWO - Kompilacja i uruchomienie aktu 3
```
ghc -odir build3 -hidir build3 --make .\Act3\main.hs
.\Act3\main.exe
```