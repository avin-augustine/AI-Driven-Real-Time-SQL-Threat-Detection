from django.db import models



class customer(models.Model):
    name=models.CharField(max_length=150)

    date_of_birth=models.CharField(max_length=120)

    gender=models.CharField(max_length=120)

    house=models.CharField(max_length=150)

    street=models.CharField(max_length=120)

    city=models.CharField(max_length=120)

    state=models.CharField(max_length=120)

    phone_number=models.CharField(max_length=120)

    email=models.CharField(max_length=120)

    username=models.CharField(max_length=150)

    password=models.CharField(max_length=120)

class adminproduct(models.Model):
    product_category=models.CharField(max_length=150)

    item_name=models.CharField(max_length=150)

    rate=models.CharField(max_length=120)

    description=models.CharField(max_length=120)

    image=models.FileField(max_length=150)

    qty=models.CharField(max_length=120)
    size=models.CharField(max_length=120)


class shoesize(models.Model):
    size=models.CharField(max_length=150)




class productpayment(models.Model):
    productname=models.CharField(max_length=150)
    rate=models.CharField(max_length=150)
    qty=models.CharField(max_length=150)
    date=models.CharField(max_length=150)
    cardname=models.CharField(max_length=150)
    cardholder_name=models.CharField(max_length=150, null=True, blank=True)
    cardnumber=models.CharField(max_length=150)
    cardtype=models.CharField(max_length=150)
    cardmonth=models.CharField(max_length=150)
    cardyear=models.CharField(max_length=150)
    cvv=models.CharField(max_length=150)
    uid=models.CharField(max_length=150)
    status=models.CharField(max_length=150)

class feedback(models.Model):
    uid=models.CharField(max_length=150)
    feedback=models.CharField(max_length=150)
    date=models.CharField(max_length=150)

class cart(models.Model):
    uid=models.CharField(max_length=150)
    pid=models.CharField(max_length=150)
    quantity=models.CharField(max_length=150)
    status=models.CharField(max_length=150)


class SQLInjectionLog(models.Model):
    ip_address = models.CharField(max_length=150)
    user_id = models.CharField(max_length=150, null=True, blank=True)
    suspicious_input = models.TextField()
    detected_at = models.DateTimeField(auto_now_add=True)
    location = models.CharField(max_length=150, null=True, blank=True) # View name where it happened

class SecurityBlock(models.Model):
    ip_address = models.CharField(max_length=150, null=True, blank=True)
    user_id = models.CharField(max_length=150, null=True, blank=True)
    blocked_at = models.DateTimeField(auto_now_add=True)
    reason = models.CharField(max_length=255, null=True, blank=True)



    


   