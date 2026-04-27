from django.http import HttpResponse
from django.shortcuts import render
from django.shortcuts import redirect
# FILE UPLOAD AND VIEW
from  django.core.files.storage import FileSystemStorage
# SESSION
from django.conf import settings
from .models import feedback, adminproduct, shoesize, productpayment, customer, cart, SQLInjectionLog, SecurityBlock

from ML import sql_injection
from ml_code.create_db import fun1
from ml_code.train_db import train_faces
from ml_code.face_recognition import face_recognize
import datetime
import hashlib
import re
import base64
from django.db.models import Q
from django.db import connection
import re
import datetime
import base64
from ML import sql_injection

# Enhanced SQL Injection Detection Helper Function
def enhanced_sql_injection_check(request, inp, location="General"):
    """
    Enhanced SQL injection detection that combines rule-based patterns
    with the ML model from sql_injection.predict(). Logs attempts for Admin.
    """
    if not inp or len(str(inp).strip()) == 0:
        return 'no_sql_injection'
    
    inp_str = str(inp).strip()
    inp_lower = inp_str.lower()
    
    is_injection = False
    
    # Rule-based detection for symbols and common SQL injection patterns
    suspicious_chars = ["'", '"', "`", ";", "--", "/*", "*/", "{", "}", "[", "]", "(", ")", "=", "<", ">"]
    for char in suspicious_chars:
        if char in inp_str:
            is_injection = True
            break
            
    if not is_injection:
        # Check for 1=1 style tautologies
        if re.search(r"\b\d+\s*=\s*\d+", inp_str) or re.search(r"'\d+'\s*=\s*'\d+'", inp_str):
            is_injection = True
    
    if not is_injection:
        # Check for SQL keywords and patterns
        sql_patterns = [
            r"(\bor\b\s+.*=.*)",           # OR 1=1
            r"(\band\b\s+.*=.*)",          # AND 1=1
            r"(union\s+.*select)",         # UNION SELECT
            r"(select\s+.*from)",          # SELECT FROM
        ]
        for pattern in sql_patterns:
            if re.search(pattern, inp_lower):
                is_injection = True
                break
    
    if not is_injection:
        # Use ML model as fallback
        try:
            if sql_injection.predict(inp) == 'sql_injection':
                is_injection = True
        except:
            pass
    
    if is_injection:
        # Log to Database
        ip = request.META.get('REMOTE_ADDR')
        uid = request.session.get('uid', 'Anonymous')
        SQLInjectionLog.objects.create(
            ip_address=ip,
            user_id=uid,
            suspicious_input=inp_str,
            location=location
        )
        print(f"[SQL INJECTION LOGGED] IP: {ip}, Input: {inp_str}")
        return 'sql_injection'
    
    return 'no_sql_injection'

def is_entity_blocked(request):
    ip = request.META.get('REMOTE_ADDR')
    uid = request.session.get('uid')
    
    # Check if IP is blocked
    if SecurityBlock.objects.filter(ip_address=ip).exists():
        return True
    
    # Check if User ID is blocked (if logged in)
    if uid and SecurityBlock.objects.filter(user_id=uid).exists():
        return True
        
    return False

def first(request):
    sel=adminproduct.objects.all()

    return render(request,'index.html',{'result':sel})
def viewadminfeedback(request):
    sel=feedback.objects.all()
    sel1=customer.objects.all()
    for i in sel:
        for j in sel1:
            if str(i.uid)==str(j.id):
                i.uid=j.name
    return render(request,'admin/feedback.html',{'result':sel})
    
def viewusers(request):
    sel=customer.objects.all()
    # Get all blocked user IDs to show status in template
    blocked_uids = SecurityBlock.objects.values_list('user_id', flat=True)
    return render(request,'admin/viewusers.html',{'result':sel, 'blocked_uids': blocked_uids})
    
def shop(request,id):
    sel=adminproduct.objects.get(id=id)

    return render(request,'product-detail.html',{'result':sel})
def dash(request):
    return render(request,'admin/index.html')
def addproduct(request):
    sel1=shoesize.objects.all()

    return render(request,'admin/addproduct.html',{'res':sel1})
def home(request):
    sel = adminproduct.objects.all()
    uid = request.session.get('uid')
    
    # Calculate Security Percentage/Score for the dashboard
    total_detections = SQLInjectionLog.objects.count()
    user_detections = SQLInjectionLog.objects.filter(user_id=uid).count() if uid else 0
    
    # Simple safety score: Start at 100%, subtract for each detection tied to this user
    safety_score = max(0, 100 - (user_detections * 5))
    
    # Overall Detection Efficiency (Dummy logic for demonstration)
    detection_rate = 100 if total_detections > 0 else 0
    
    return render(request, 'index.html', {
        'result': sel,
        'safety_score': safety_score,
        'user_detections': user_detections,
        'detection_rate': detection_rate,
        'is_logged_in': True if uid else False
    })

def adduserfeedback(request):
    sel=feedback.objects.filter(uid=request.session['uid'])

    return render(request,'feedback.html',{'result':sel})
def viewuserpayment(request):
    uid = request.session.get('uid')
    # Securely fetch payments using ORM
    sel = productpayment.objects.filter(uid=uid)
        
    sel1 = adminproduct.objects.all()
    for i in sel:
        # Secure decoding
        card_num = str(i.cardnumber)
        if card_num.startswith("SECURE:"):
            try:
                encoded_val = card_num.replace("SECURE:", "")
                i.cardnumber = base64.b64decode(encoded_val.encode('utf-8')).decode('utf-8')
            except Exception:
                pass
        for j in sel1:
            if str(i.productname)==str(j.id):
                i.productname=j.item_name
    return render(request,'viewpayment.html',{'result':sel})


def viewadminpayment(request):
    sel=productpayment.objects.all()
    sel1=adminproduct.objects.all()
    sel2=customer.objects.all()
    for i in sel:
        # Decode card number for display in the project if it uses our new secure format
        if i.cardnumber.startswith("SECURE:"):
            try:
                encoded_val = i.cardnumber.replace("SECURE:", "")
                i.cardnumber = base64.b64decode(encoded_val.encode('utf-8')).decode('utf-8')
            except Exception:
                pass
        elif len(i.cardnumber) == 64: # If it's an old SHA256 hash
            i.cardnumber = "Masked (Old Record)"

        for j in sel1:
            if str(i.productname)==str(j.id):
                i.productname=j.item_name
        for k in sel2:
            if str(i.uid)==str(k.id):
                i.uid=k.name
    return render(request,'admin/viewpayment.html',{'result':sel})
def login(request):
    return render(request,'login.html')
def women(request):
    sel=adminproduct.objects.filter(product_category='Women')
    sel1=shoesize.objects.all()
    return render(request,'women.html',{'result':sel,'res':sel1})
    
    
def searchsize(request,id):
    sel=adminproduct.objects.filter(size=id,product_category='Women')
    sel1=shoesize.objects.all()
    return render(request,'women1.html',{'result':sel,'res':sel1})
def men(request):
    sel=adminproduct.objects.filter(product_category='Men')
    sel1=shoesize.objects.all()

    return render(request,'men.html',{'result':sel,'res':sel1})
    
def searchsize1(request,id):
    sel=adminproduct.objects.filter(size=id,product_category='Men')
    sel1=shoesize.objects.all()

    return render(request,'men1.html',{'result':sel,'res':sel1})
def register(request):
    return render(request,'register.html')
    
def viewproductss(request):
    sel=adminproduct.objects.all()
    return render(request,'admin/viewproduct.html',{'result':sel})
    
def productdelete(request,id):
    sel=adminproduct.objects.get(id=id)
    sel.delete()
    return redirect(viewproductss)
def productupdate(request,id):
    sel=adminproduct.objects.get(id=id)
    return render(request,'admin/updateproduct.html',{'result':sel})
def userdelete(request,id):
    sel=customer.objects.get(id=id)
    sel.delete()
    return redirect(viewusers)
def userupdate(request,id):
    sel=customer.objects.get(id=id)
    return render(request,'admin/updateuser.html',{'result':sel})
    
def adduser(request):
    if request.method=="POST":
        name=request.POST.get('name')
        email=request.POST.get('email')
        phone_number=request.POST.get('phone_number')
        
        # Phone Number Validation
        if not re.fullmatch(r'\d{10}', str(phone_number)):
            return render(request, 'register.html', {'status': 'Phone number must be exactly 10 digits'})

        dob=request.POST.get('dob')
        gender=request.POST.get('gender')
        house=request.POST.get('house')
        street=request.POST.get('street')
        city=request.POST.get('city')
        state=request.POST.get('state')
        username=request.POST.get('username')
        password=request.POST.get('password')

        donor=customer(name=name,email=email,city=city,state=state,username=username,phone_number=phone_number,gender=gender,house=house,date_of_birth=dob,password=password,street=street)
        donor.save()
        uid=customer.objects.filter(email=email).last()
        a=int(uid.id)
        fun1(str(a))
        train_faces()
        msg="Registration and Face Training Completed"
        
        return render(request,'register.html',{'status':msg})
        

def products(request):

    if request.method=="POST":
        product_category=request.POST.get('product_category')
        item_name=request.POST.get('item_name')
        rate = request.POST.get('rate')
        try:
            rate_val = int(rate)
            if rate_val <= 1000:
                rate = "1001"
        except:
            pass
        description=request.POST.get('description')
        size = "" # Removed from form
        qty=request.POST.get('qty')
        myfile=request.FILES['image']
        fs= FileSystemStorage()
        filename=fs.save(myfile.name,myfile)
        org=adminproduct(product_category=product_category,size=size,item_name=item_name,rate=rate,description=description,qty=qty,image=myfile)
        org.save()
        return render(request,'admin/addproduct.html',{'status':'Successfully Added'})
                       
def edittproduct(request,id):

    if request.method=="POST":
        product_category=request.POST.get('product_category')
        item_name=request.POST.get('item_name')
        rate = request.POST.get('rate')
        try:
            rate_val = int(rate)
            if rate_val <= 1000:
                rate = "1001"
        except:
            pass
        description=request.POST.get('description')
        size = "" # Removed from form
        qty=request.POST.get('qty')
        
        # Fetch the existing product to update
        org = adminproduct.objects.get(id=id)
        org.product_category = product_category
        org.item_name = item_name
        org.rate = rate
        org.description = description
        org.qty = qty
        org.size = size
        
        # Only update image if a new one is uploaded
        if 'image' in request.FILES:
            myfile=request.FILES['image']
            fs= FileSystemStorage()
            filename=fs.save(myfile.name,myfile)
            org.image = myfile
            
        
        org.save()
        return redirect(viewproductss)
                
        
def edituser(request,id):
    if request.method=="POST":
        name=request.POST.get('name')
        email=request.POST.get('email')
        phone_number=request.POST.get('phone_number')
        dob=request.POST.get('dob')
        gender=request.POST.get('gender')
        house=request.POST.get('house')
        street=request.POST.get('street')
        city=request.POST.get('city')
        state=request.POST.get('state')
        username=request.POST.get('username')
        password=request.POST.get('password')

        cust = customer.objects.get(id=id)
        cust.name=name
        cust.email=email
        cust.phone_number=phone_number
        cust.date_of_birth=dob
        cust.gender=gender
        cust.house=house
        cust.street=street
        cust.city=city
        cust.state=state
        cust.username=username
        cust.password=password
        cust.save()
        
        return redirect(viewusers)
       
def adduserfeedbacksubmit(request):
    if request.method=="POST":
        if is_entity_blocked(request):

            return render(request, 'index.html', {'status': 'YOUR IP HAS BEEN BLOCKED DUE TO SUSPICIOUS ACTIVITY'})


        feedback_val = request.POST.get('feedback', '')
        
        # SQL Injection Check
        if enhanced_sql_injection_check(request, feedback_val, location="Feedback") == 'sql_injection':
            sel = feedback.objects.filter(uid=request.session['uid'])
            return render(request, 'feedback.html', {'status': 'SQL INJECTION DETECTED', 'result': sel})


        uid=request.session['uid']
        date=str(datetime.date.today())
        
        # Securely save feedback using ORM instead of vulnerable raw SQL
        f_entry = feedback(feedback=feedback_val, date=date, uid=uid)
        f_entry.save()
        
        # Fetch updated feedbacks to display
        sel=feedback.objects.filter(uid=request.session['uid'])
        
        return render(request,'feedback.html',{'status':'Successfully Added', 'result': sel})
                
        
        
def addlogin(request):
    if is_entity_blocked(request):

        return render(request, 'login.html', {'status': 'YOUR IP HAS BEEN BLOCKED DUE TO SUSPICIOUS ACTIVITY'})

    email = request.POST.get('email', '')
    password = request.POST.get('password', '')
    
    # SQL Injection Check
    if enhanced_sql_injection_check(request, email, location="Login-Email") == 'sql_injection' or enhanced_sql_injection_check(request, password, location="Login-Password") == 'sql_injection':
        return render(request, 'login.html', {'status': 'SQL INJECTION DETECTED'})


    # Securely query user login using ORM instead of vulnerable raw SQL
    row = customer.objects.filter(email=email, password=password).first()
    
    if email == 'admin@gmail.com' and password =='admin123':
        request.session['logintdetail'] = email
        request.session['admin'] = 'admin'
        return render(request,'admin/index.html')
    
    elif row:
        # Get data from ORM object
        uid = row.id
        name = row.name
        u_email = row.email
        
        # Check if the user ID is blocked
        if SecurityBlock.objects.filter(user_id=uid).exists():
            return render(request, 'login.html', {'status': 'YOUR ACCOUNT HAS BEEN BLOCKED BY THE ADMIN.'})
        
        # Face Recognition check
        recognized_id = face_recognize("login")
        
        # Comparing Database ID with recognized face ID
        if str(recognized_id) == str(uid):
            request.session['uid'] = uid
            request.session['uname'] = name
            request.session['uemail'] = u_email
            request.session['user'] = 'user'              
            return redirect(home)
        else:
            return render(request, 'login.html', {'status': 'FACE RECOGNITION FAILED. ACCESS DENIED.'})
            
    else:
        return render(request, 'login.html', {'status': 'INVALID USERID OR PASSWORD'})



def logout(request):
    session_keys = list(request.session.keys())
    for key in session_keys:
        del request.session[key]
    return redirect(first) 
    
    
    
def addpay(request):
    if is_entity_blocked(request):

        return render(request, 'index.html', {'status': 'YOUR IP HAS BEEN BLOCKED DUE TO SUSPICIOUS ACTIVITY'})

    if request.method=="POST":
        cardname = request.POST.get('cardname', '').lower()
        cardholder_name = request.POST.get('cardholder_name', '')
        cardnumber = request.POST.get('cardnumber', '')
        
        # Bank Validation
        allowed_banks = ['sbi', 'federal bank', 'south indian bank', 'hdfc', 'icici', 'canara bank']
        if cardname not in allowed_banks:
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'Invalid Bank Selection. Please select from the provided list.',
                'form_data': request.POST
            })
        
        # Card Number Validation
        if not re.fullmatch(r'\d{16}', str(cardnumber)):
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'Card number must be exactly 16 digits',
                'form_data': request.POST
            })
            
        # CVV and Expiry Validation
        cvv_val = request.POST.get('cvv', '')
        if not re.fullmatch(r'\d{3}', str(cvv_val)):
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'CVV must be exactly 3 digits',
                'form_data': request.POST
            })
            
        cardyear = request.POST.get('cardyear', '')
        cardmonth = request.POST.get('cardmonth', '')
        current_date = datetime.date.today()
        current_year = current_date.year
        current_month = current_date.month
        
        try:
            year_val = int(cardyear)
        except:
            year_val = 0
            
        months_map = {
            '01': 1, '02': 2, '03': 3, '04': 4,
            '05': 5, '06': 6, '07': 7, '08': 8,
            '09': 9, '10': 10, '11': 11, '12': 12
        }
        
        month_val = months_map.get(str(cardmonth).lower().strip(), 0)
        
        err_msg = ""
        if month_val == 0:
            err_msg = "Expiry month must be 01 to 12"
        elif year_val < current_year:
            err_msg = "Your card has expired. Expiry year should be current year onwards."
        elif year_val == current_year and month_val < current_month:
            err_msg = "Your card has expired for the current month."
            
        if err_msg:
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': err_msg,
                'form_data': request.POST
            })

        # ACTIVE SQL INJECTION DETECTION ON ALL FIELDS
        # Check all relevant fields for suspicious SQL patterns
        potential_attacks = {
            "quantity": request.POST.get('quantity', ''),
            "cardname": request.POST.get('cardname', ''),
            "cardholder_name": request.POST.get('cardholder_name', ''),
            "cardnumber": request.POST.get('cardnumber', ''),
            "cvv": request.POST.get('cvv', ''),
            "cardyear": request.POST.get('cardyear', ''),
            "cardmonth": request.POST.get('cardmonth', '')
        }
        
        flagged_field = None
        for field, value in potential_attacks.items():
            if enhanced_sql_injection_check(request, value, location=f"Payment-{field}") == 'sql_injection':
                flagged_field = field
                break
                
        if cardholder_name and not re.fullmatch(r'[A-Za-z\s]+', cardholder_name):
            flagged_field = "cardholder_name"

        if flagged_field:


            # Identify which field was flagged and return with error
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'SQL INJECTION DETECTED.',
                'form_data': request.POST
            })
        # FACE RECOGNITION SECURITY CHECK
        # Only the registered user can initiate the payment
        recognized_id = face_recognize("payment")
        if str(recognized_id) != str(request.session.get('uid')):
            name=request.POST.get('pid')
            sel = adminproduct.objects.get(id=name)
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'FACE RECOGNITION FAILED. SQL DETECTION DETECTED.',
                'form_data': request.POST
            })

        name=request.POST.get('pid')


        amount_str = request.POST.get('rate', '0')
        amount = int(amount_str) if amount_str and amount_str.isdigit() else 0
        
        optradio=request.POST.get('optradio')
        cardyear=request.POST.get('cardyear')
        cardmonth=request.POST.get('cardmonth')
        
        cvv_val = request.POST.get('cvv', '')
        cvv = cvv_val
        
        qty_str = request.POST.get('quantity', '1')
        date = str(datetime.datetime.now())
        a = request.session['uid']
        
        sel = adminproduct.objects.get(id=name)
        
        quantity = int(qty_str) if qty_str.isdigit() else 1
        if quantity > int(sel.qty):
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': f'Only {sel.qty} items are available in stock.',
                'form_data': request.POST
            })
        
        # SECURE ORM-BASED PAYMENTS AND STOCK UPDATES
        try:
            # Update stock safely without going negative
            sel.qty = str(max(0, int(sel.qty) - quantity))
            sel.save()
            
            total = str(amount * quantity)
            
            # Create payment record safely via ORM
            p_pay = productpayment(
                productname=name, date=date, cardname=cardname, 
                cardnumber=cardnumber, rate=total, cardtype=optradio, 
                cardyear=cardyear, cardmonth=cardmonth, cvv=cvv, 
                qty=str(quantity), uid=a, status='paid'
            )
            p_pay.save()
            
        except Exception as e:
            print(f"[ERROR] Payment Failed: {e}")
            return render(request, 'product-detail.html', {
                'result': sel,
                'status': 'Payment processing error. Please try again.'
            })


        
        # Fetch updated user payments to show in the next page
        sel_payments = productpayment.objects.filter(uid=a)
        sel_products = adminproduct.objects.all()
        for i in sel_payments:
            if i.cardnumber and i.cardnumber.startswith("SECURE:"):
                try:
                    encoded_val = i.cardnumber.replace("SECURE:", "")
                    i.cardnumber = base64.b64decode(encoded_val.encode('utf-8')).decode('utf-8')
                except Exception:
                    pass
            for j in sel_products:
                if str(i.productname) == str(j.id):
                    i.productname = j.item_name
                    
        return render(request, 'viewpayment.html', {
            'result': sel_payments,
            'status': 'Purchase Successful! Your order has been placed successfully.'
        })

def category_page(request, name):
    # Mapping friendly names from UI to database categories
    # Normalize name to handle common variations
    name_clean = name.strip().lower()
    
    if name_clean in ['vintage']:
        db_name = 'Vintage'
    elif name_clean in ['suv', 'jeep', 'suv/jeep']:
        db_name = 'SUV/Jeep'
    elif name_clean in ['racing', 'racing car', 'racing cars']:
        db_name = 'Racing Cars'
    elif name_clean in ['limited', 'limited edition', 'limited editions']:
        db_name = 'Limited Editions'
    else:
        db_name = name # Fallback
    
    sel = adminproduct.objects.filter(product_category=db_name)
    return render(request, 'category.html', {'result': sel, 'category_name': db_name})

def car_categories(request):
    # This page displays the 4 main categories
    categories = [
        {'name': 'Vintage', 'image': 'images/toy_car_2.png', 'display_name': 'Vintage Cars'},
        {'name': 'SUV', 'image': 'images/toy_car_3.png', 'display_name': 'SUV/Jeep'},
        {'name': 'Racing', 'image': 'images/toy_car_1.png', 'display_name': 'Racing Cars'},
        {'name': 'Limited', 'image': 'images/toy_car_limited.png', 'display_name': 'Limited Editions'},
    ]
    return render(request, 'car_categories.html', {'categories': categories})

def add_to_cart(request, id):
    if 'uid' not in request.session:
        return redirect('login')
    
    uid = request.session['uid']
    # Check if item already in cart
    if cart.objects.filter(uid=uid, pid=id, status='pending').exists():
        c_item = cart.objects.get(uid=uid, pid=id, status='pending')
        c_item.quantity = str(int(c_item.quantity) + 1)
        c_item.save()
    else:
        new_item = cart(uid=uid, pid=id, quantity='1', status='pending')
        new_item.save()
    
    return redirect('view_cart')

def view_cart(request):
    if 'uid' not in request.session:
        return redirect('login')
    
    uid = request.session['uid']
    cart_items = cart.objects.filter(uid=uid, status='pending')
    
    results = []
    total_amount = 0
    
    for item in cart_items:
        product = adminproduct.objects.get(id=item.pid)
        item_total = int(product.rate) * int(item.quantity)
        total_amount += item_total
        results.append({
            'cart_id': item.id,
            'product_name': product.item_name,
            'rate': product.rate,
            'quantity': item.quantity,
            'product_qty': product.qty,
            'image': product.image,
            'total': item_total,
            'pid': product.id
        })
        
    return render(request, 'cart.html', {'result': results, 'total': total_amount})

def remove_cart(request, id):
    cart_item = cart.objects.get(id=id)
    cart_item.delete()
    return redirect('view_cart')

def update_cart(request, id, action):
    if 'uid' not in request.session:
        return redirect('login')
    
    cart_item = cart.objects.get(id=id)
    product = adminproduct.objects.get(id=cart_item.pid)
    qty = int(cart_item.quantity)
    
    if action == 'increase':
        if qty < int(product.qty):
            cart_item.quantity = str(qty + 1)
    elif action == 'decrease':
        if qty > 1:
            cart_item.quantity = str(qty - 1)
            
    cart_item.save()
    return redirect('view_cart')

def checkout(request):
    if 'uid' not in request.session:
        return redirect('login')
    
    uid = request.session['uid']
    cart_items = cart.objects.filter(uid=uid, status='pending')
    
    if not cart_items:
        return redirect('view_cart')
        
    results = []
    total_amount = 0
    for item in cart_items:
        product = adminproduct.objects.get(id=item.pid)
        item_total = int(product.rate) * int(item.quantity)
        total_amount += item_total
        results.append({
            'product_name': product.item_name,
            'rate': product.rate,
            'quantity': item.quantity,
            'total': item_total
        })
        
    return render(request, 'checkout.html', {'result': results, 'total': total_amount})

def cart_pay(request):
    if is_entity_blocked(request):

        return render(request, 'index.html', {'status': 'YOUR IP HAS BEEN BLOCKED DUE TO SUSPICIOUS ACTIVITY'})


    if request.method == "POST":
        uid = request.session['uid']
        
        cardname = request.POST.get('cardname', '').lower()
        cardholder_name = request.POST.get('cardholder_name', '')
        cardnumber_raw = request.POST.get('cardnumber', '')

        # Bank Validation
        allowed_banks = ['sbi', 'federal bank', 'south indian bank', 'hdfc', 'icici', 'canara bank']
        if cardname not in allowed_banks:
            cart_items = cart.objects.filter(uid=uid, status='pending')
            results = []
            total_amount = 0
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                item_total = int(product.rate) * int(item.quantity)
                total_amount += item_total
                results.append({
                    'product_name': product.item_name,
                    'rate': product.rate,
                    'quantity': item.quantity,
                    'total': item_total
                })
            return render(request, 'checkout.html', {
                'result': results, 
                'total': total_amount,
                'status': 'Invalid Bank Selection. Please select from the provided list.',
                'form_data': request.POST
            })
        
        # Card Number Validation
        if not re.fullmatch(r'\d{16}', str(cardnumber_raw)):
            cart_items = cart.objects.filter(uid=uid, status='pending')
            results = []
            total_amount = 0
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                item_total = int(product.rate) * int(item.quantity)
                total_amount += item_total
                results.append({
                    'product_name': product.item_name,
                    'rate': product.rate,
                    'quantity': item.quantity,
                    'total': item_total
                })
            return render(request, 'checkout.html', {
                'result': results, 
                'total': total_amount,
                'status': 'Card number must be exactly 16 digits',
                'form_data': request.POST
            })
            
        # CVV and Expiry Validation
        cvv_val = request.POST.get('cvv', '')
        cardyear = request.POST.get('cardyear', '')
        cardmonth = request.POST.get('cardmonth', '')
        current_date = datetime.date.today()
        current_year = current_date.year
        current_month = current_date.month
        
        try:
            year_val = int(cardyear)
        except:
            year_val = 0
            
        months_map = {
            '01': 1, '02': 2, '03': 3, '04': 4,
            '05': 5, '06': 6, '07': 7, '08': 8,
            '09': 9, '10': 10, '11': 11, '12': 12
        }
        
        month_val = months_map.get(str(cardmonth).lower().strip(), 0)
        
        err_msg = ""
        if not re.fullmatch(r'\d{3}', str(cvv_val)):
            err_msg = "CVV must be exactly 3 digits"
        elif month_val == 0:
            err_msg = "Expiry month must be 01 to 12"
        elif year_val < current_year:
            err_msg = "Your card has expired. Expiry year should be current year onwards."
        elif year_val == current_year and month_val < current_month:
            err_msg = "Your card has expired for the current month."
            
        if err_msg:
            cart_items = cart.objects.filter(uid=uid, status='pending')
            results = []
            total_amount = 0
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                item_total = int(product.rate) * int(item.quantity)
                total_amount += item_total
                results.append({
                    'product_name': product.item_name,
                    'rate': product.rate,
                    'quantity': item.quantity,
                    'total': item_total
                })
            return render(request, 'checkout.html', {
                'result': results, 
                'total': total_amount,
                'status': err_msg,
                'form_data': request.POST
            })

        # ACTIVE SQL INJECTION DETECTION ON ALL FIELDS
        # Check all relevant fields for suspicious SQL patterns
        potential_attacks = {
            "cardname": request.POST.get('cardname', ''),
            "cardholder_name": request.POST.get('cardholder_name', ''),
            "cardnumber": request.POST.get('cardnumber', ''),
            "cvv": request.POST.get('cvv', ''),
            "cardyear": request.POST.get('cardyear', ''),
            "cardmonth": request.POST.get('cardmonth', '')
        }
        
        flagged_field = None
        for field, value in potential_attacks.items():
            if enhanced_sql_injection_check(request, value, location=f"Cart-Payment-{field}") == 'sql_injection':
                flagged_field = field
                break
                
        if cardholder_name and not re.fullmatch(r'[A-Za-z\s]+', cardholder_name):
            flagged_field = "cardholder_name"

        if flagged_field:
            # Re-fetch cart items to render the checkout page again with error
            cart_items = cart.objects.filter(uid=uid, status='pending')
            results = []
            total_amount = 0
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                item_total = int(product.rate) * int(item.quantity)
                total_amount += item_total
                results.append({
                    'product_name': product.item_name,
                    'rate': product.rate,
                    'quantity': item.quantity,
                    'total': item_total
                })
            return render(request, 'checkout.html', {
                'result': results, 
                'total': total_amount,
                'status': 'SQL INJECTION DETECTED.',
                'form_data': request.POST
            })
        # FACE RECOGNITION SECURITY CHECK
        # Only the registered user can initiate the payment
        recognized_id = face_recognize("payment")
        if str(recognized_id) != str(uid):
            cart_items = cart.objects.filter(uid=uid, status='pending')
            results = []
            total_amount = 0
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                item_total = int(product.rate) * int(item.quantity)
                total_amount += item_total
                results.append({
                    'product_name': product.item_name,
                    'rate': product.rate,
                    'quantity': item.quantity,
                    'total': item_total
                })
            return render(request, 'checkout.html', {
                'result': results, 
                'total': total_amount,
                'status': 'FACE RECOGNITION FAILED. SQL DETECTION DETECTED.',
                'form_data': request.POST
            })

        cardnumber = cardnumber_raw

        
        cardmonth = request.POST.get('cardmonth')
        cardyear = request.POST.get('cardyear')
        
        # Security BYPASSED: One-way hash for CVV
        cvv_val = request.POST.get('cvv', '')
        # cvv = hashlib.sha256(cvv_val.encode('utf-8')).hexdigest()
        cvv = cvv_val
        
        cardtype = request.POST.get('optradio')
        date = str(datetime.datetime.now())
        
        # Fetch cart items securely
        cart_items = cart.objects.filter(uid=uid, status='pending')
        
        # SECURE ORM-BASED MULTI-ITEM PAYMENT PROCESSING
        try:
            for item in cart_items:
                product = adminproduct.objects.get(id=item.pid)
                
                # Create payment record safely
                productpayment.objects.create(
                    productname=product.item_name, rate=str(product.rate),
                    qty=str(item.quantity), date=date, cardname=cardname,
                    cardholder_name=cardholder_name,
                    cardnumber=cardnumber, cardtype=cardtype, 
                    cardmonth=cardmonth, cardyear=cardyear, cvv=cvv,
                    uid=uid, status='paid'
                )
                
                # Reduce stock securely without going negative
                product.qty = str(max(0, int(product.qty) - int(item.quantity)))
                product.save()
                
                # Mark cart item as ordered
                item.status = 'ordered'
                item.save()
                
        except Exception as e:
            print(f"[ERROR] Cart Payment Failed: {e}")
            # Simplified error return
            return redirect('view_cart')

            
        # After processing all items, fetch user payments to show in the next page
        sel = productpayment.objects.filter(uid=uid)
        sel1 = adminproduct.objects.all()
        for i in sel:
            # Decode for display
            if i.cardnumber.startswith("SECURE:"):
                try:
                    encoded_val = i.cardnumber.replace("SECURE:", "")
                    i.cardnumber = base64.b64decode(encoded_val.encode('utf-8')).decode('utf-8')
                except Exception:
                    pass
            for j in sel1:
                if str(i.productname) == str(j.id):
                    i.productname = j.item_name
                    
        return render(request, 'viewpayment.html', {
            'result': sel, 
            'status': 'Purchase Successful! Your order has been placed successfully.'
        })
    
    return redirect('home')

def view_sql_detections(request):
    logs = SQLInjectionLog.objects.all().order_by('-detected_at')
    
    # Map UID to User Names for better readability in the dashboard
    all_customers = customer.objects.all()
    for log in logs:
        if str(log.user_id).isdigit():
            user = all_customers.filter(id=log.user_id).first()
            if user:
                log.user_name_display = user.name
            else:
                log.user_name_display = f"UID: {log.user_id}"
        else:
            log.user_name_display = log.user_id
            
    blocked_ips = [b.ip_address for b in SecurityBlock.objects.filter(ip_address__isnull=False)]
    blocked_uids = [b.user_id for b in SecurityBlock.objects.filter(user_id__isnull=False)]
    return render(request, 'admin/view_detections.html', {
        'logs': logs, 
        'blocked_ips': blocked_ips,
        'blocked_uids': blocked_uids
    })

def admin_block_ip(request, ip):
    if not SecurityBlock.objects.filter(ip_address=ip).exists():
        SecurityBlock.objects.create(ip_address=ip, reason="Automated block via Admin Dashboard")
    return redirect(request.META.get('HTTP_REFERER', 'view_sql_detections'))

def admin_unblock_ip(request, ip):
    SecurityBlock.objects.filter(ip_address=ip).delete()
    return redirect(request.META.get('HTTP_REFERER', 'view_sql_detections'))

def admin_block_user(request, uid):
    if not SecurityBlock.objects.filter(user_id=uid).exists():
        SecurityBlock.objects.create(user_id=uid, reason="User blocked via Admin Dashboard")
    return redirect(request.META.get('HTTP_REFERER', 'view_sql_detections'))

def admin_unblock_user(request, uid):
    SecurityBlock.objects.filter(user_id=uid).delete()
    return redirect(request.META.get('HTTP_REFERER', 'view_sql_detections'))

def track_order(request, order_id=None):
    if order_id or request.method == "POST":
        id_to_find = order_id if order_id else request.POST.get('order_id')
        try:
            order = productpayment.objects.get(id=id_to_find)
            # Resolve product name
            try:
                prod = adminproduct.objects.get(id=order.productname)
                order.product_display_name = prod.item_name
            except:
                order.product_display_name = order.productname
                
            return render(request, 'track.html', {'order': order})
        except Exception as e:
            return render(request, 'track.html', {'status': 'Order ID not found or invalid.'})
            
    return render(request, 'track.html')
