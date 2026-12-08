import sys
from pathlib import Path

sys.path.insert(
    0,
    str(Path(__file__).resolve().parents[1] / "src")
)

from function import f, derivative, primitive
from integration import rectangle_method


def test_function():
    assert f(2) == 4


def test_derivative():
    assert derivative(2) == 4


def test_primitive():
    assert primitive(3) == 9


def test_rectangle_method():
    result = rectangle_method(f, 0, 2, 1000)
    assert abs(result - 8 / 3) < 0.001


if __name__ == "__main__":
    test_function()
    test_derivative()
    test_primitive()
    test_rectangle_method()
    print("All tests passed!")
