import unittest

from src.calcul import (
    carre,
    cube,
    moyenne,
    integrale_rectangle
)


class TestCalcul(unittest.TestCase):

    def test_carre(self):
        self.assertEqual(carre(4), 16)

    def test_cube(self):
        self.assertEqual(cube(3), 27)

    def test_moyenne(self):
        self.assertEqual(moyenne(10, 20), 15)

    def test_integrale(self):
        resultat = integrale_rectangle(
            lambda x: x ** 2,
            0,
            1,
            10000
        )

        self.assertAlmostEqual(
            resultat,
            1 / 3,
            places=5
        )

    def test_integrale_nombre_intervalles_invalide(self):
        with self.assertRaises(ValueError):
            integrale_rectangle(lambda x: x, 0, 1, 0)


if __name__ == "__main__":
    unittest.main()
