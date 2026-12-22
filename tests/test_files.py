import unittest,pathlib
class T(unittest.TestCase):
 def test_tf(self):self.assertIn("aws_s3_bucket",pathlib.Path("main.tf").read_text())
