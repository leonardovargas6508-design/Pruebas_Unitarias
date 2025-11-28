import unittest
from calc import add, subtract, multiply, divide

class TestCalc(unittest.TestCase):
    def setUp(self):
        self.a = 10
        self.b = 5

    def tearDown(self):
        del self.a
        del self.b

    def test_add(self):
        self.assertEqual(add(self.a, self.b), 15)

    def test_subtract(self):
        self.assertEqual(subtract(self.a, self.b), 5)

    def test_multiply(self):
        self.assertEqual(multiply(self.a, self.b), 50)
        self.assertTrue(multiply(0, 5) == 0)

    def test_divide(self):
        self.assertEqual(divide(self.a, self.b), 2)
        with self.assertRaises(ValueError):
            divide(self.a, 0)

if __name__ == '__main__':
    unittest.main()