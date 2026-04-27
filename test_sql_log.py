import os
import sys
import django

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "shoeshop.settings")
django.setup()

from shoeshop.views import enhanced_sql_injection_check
from shoeshop.models import SQLInjectionLog

class MockRequest:
    def __init__(self):
        self.META = {'REMOTE_ADDR': '127.0.0.1'}
        self.session = {'uid': 'test_user'}

req = MockRequest()
print("Before DB count:", SQLInjectionLog.objects.count())

res = enhanced_sql_injection_check(req, "SELECT * FROM users", "Test")
print("Check result:", res)

print("After DB count:", SQLInjectionLog.objects.count())
