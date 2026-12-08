

## Présentation

Projet Python de calcul scientifique permettant
d'effectuer des opérations mathématiques simples.

## Architecture du depôt
 
EX_04/
├── README.md
├── docs/
├── src/
│   ├── __init__.py
│   └── calcul.py
└── tests/
    └── test_calcul.py

## Fonctionnalités

  Dans le dossier src/

- Calcul du carré
- Calcul du cube
- Calcul de la moyenne
- Calcul de la puissance
- Calcul du factoriel d'un nombre
- Calcul de l'aire d'un rectangle
 
  Dans le dossier tests/

Des tests unitaires sont réalisés pour chaqu'une de ces fonctionnalités


## Exécution

```bash
python3 src/calcul.py

python3 -m unittest discover -s tests -v

```
