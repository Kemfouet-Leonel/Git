def carre(x):
    return x ** 2


def cube(x):
    return x ** 3


def moyenne(a, b):
    return (a + b) / 2


def integrale_rectangle(f, a, b, n=1000):
    if n <= 0:
        raise ValueError("n doit être strictement positif")

    h = (b - a) / n
    somme = 0

    for i in range(n):
        x = a + (i + 0.5) * h
        somme += f(x)

    return somme * h


if __name__ == "__main__":
    print("Carré de 4 :", carre(4))
    print("Cube de 3 :", cube(3))
    print("Moyenne :", moyenne(10, 20))

    resultat = integrale_rectangle(
        lambda x: x ** 2,
        0,
        1
    )

    print("Intégrale de x² entre 0 et 1 :", resultat)
