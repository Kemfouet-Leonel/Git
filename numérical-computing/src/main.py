from function import f, derivative, primitive
from integration import rectangle_method

a = 0
b = 2

exact_integral = primitive(b) - primitive(a)

numerical_integral = rectangle_method(f, a, b)

print("Scientific computing project")
print("----------------------------")

print("f(2) =", f(2))
print("f'(2) =", derivative(2))

print("Exact integral =", exact_integral)
print("Numerical integral =", numerical_integral)

print("Absolute error =", abs(
    exact_integral - numerical_integral
))
