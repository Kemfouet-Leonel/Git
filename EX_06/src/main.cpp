#include <iostream>

double carre(double x) {
    return x * x;
}

double moyenne(double a, double b) {
    return (a + b) / 2.0;
}

int main() {
    std::cout << "Carre de 4 : " << carre(4) << '\n';
    std::cout << "Moyenne : " << moyenne(10, 20) << '\n';

    return 0;
}
