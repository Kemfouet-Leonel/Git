def square(number):
    return number ** 2


def cube(number):
    return number ** 3


def average(a, b):
    return (a + b) / 2

def factorial(n):
    result = 1
    for i in range(1, n + 1):
        result *= i
    return result

def aire_rectangle(longueur, largeur):
    return longueur * largeur

def power(base, exponent):
    return base ** exponent

def function(x):
    return x**2 + 2*x + 1

def derivative(x):
    return 2*x + 3

if __name__ == "__main__":
    print("Carré de 5 :", square(5))
    print("Cube de 3 :", cube(3))
    print("Moyenne de 10 et 20 :", average(10, 20))
    print("le factoriel de 6 :", factorial(6))
    print("2 raised to power 4:", power(2, 4))
    print("la valeur de la fonction à x=3 est:", function(3))
    print("Derivative at x=2:", derivative(2))
    print("Aire du rectangle:", aire_rectangle(5, 4))
