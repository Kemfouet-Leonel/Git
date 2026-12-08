def rectangle_method(function, a, b, n=1000):
    """
    Approximate the integral using the midpoint rectangle method.
    """

    if n <= 0:
        raise ValueError("n must be positive")

    if b <= a:
        raise ValueError("b must be greater than a")

    dx = (b - a) / n
    total = 0

    for i in range(n):
        x = a + (i + 0.5) * dx
        total += function(x) * dx

    return total
