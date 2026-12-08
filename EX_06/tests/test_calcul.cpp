#include <cassert>
#include <cmath>

double carre(double x) {
    return x * x;
}

double moyenne(double a, double b) {
    return (a + b) / 2.0;
}

int main() {
    assert(carre(4) == 16);
    assert(std::abs(moyenne(10, 20) - 15.0) < 1e-9);

    return 0;
}
