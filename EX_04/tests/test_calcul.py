import unittest
from src.calcul import square, cube, average, aire_rectangle, factorial, power

class TestCalcul(unittest.TestCase):

    def test_carre(self):
        self.assertEqual(square(5), 25)

    def test_cube(self):
        self.assertEqual(cube(3), 27)

    def test_moyenne(self):
        self.assertEqual(average(10, 20), 15)

    def test_aire_rectangle(self):
        self.assertEqual(aire_rectangle(5, 4), 20)

    def test_factorial(self):
        self.assertEqual(factorial(6), 720)

    def test_power(self):
        self.assertEqual(power(3, 2), 9)


if __name__ == "__main__":
    unittest.main()
