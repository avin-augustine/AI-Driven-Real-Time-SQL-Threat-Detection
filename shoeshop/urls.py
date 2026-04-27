"""shoeshop URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path
from . import views
from .views import userdelete, userupdate, edituser

from django.conf import settings
from django.conf.urls.static import static
urlpatterns = [
    path('',views.first,name='first'),
    path('home',views.home,name='home'),
    path('adduserfeedbacksubmit',views.adduserfeedbacksubmit,name='adduserfeedbacksubmit'),
    path('women',views.women,name='women'),
    path('shop/<int:id>',views.shop,name='shop'),
    path('men',views.men,name='men'),
    path('shop/addpay',views.addpay,name='addpay'),
    path('register/adduser',views.adduser,name='adduser'),
    path('viewadminpayment',views.viewadminpayment,name='viewadminpayment'),
    path('addpay',views.addpay,name='addpay'),
    path('viewadminfeedback',views.viewadminfeedback,name='viewadminfeedback'),
    path('viewusers',views.viewusers,name='viewusers'),
    path('addproduct',views.addproduct,name='addproduct'),
    path('login/',views.login,name='login'),
    path('viewuserpayment',views.viewuserpayment,name='viewuserpayment'),
    path('login/addlogin',views.addlogin,name='addlogin'),
    path('register/',views.register,name='register'),
    path('products',views.products,name='products'),
    path('viewproductss',views.viewproductss,name='viewproductss'),
    path('adduserfeedback',views.adduserfeedback,name='adduserfeedback'),
    path('productdelete/<int:id>',views.productdelete,name='productdelete'),
    path('productupdate/<int:id>',views.productupdate,name='productupdate'),
    path('productupdate/edittproduct/<int:id>',views.edittproduct,name='edittproduct'),
    path('searchsize/<str:id>',views.searchsize,name='searchsize'),
    path('searchsize1/<str:id>',views.searchsize1,name='searchsize1'),
    path('category/<str:name>/', views.category_page, name='category_page'),
    path('dash',views.dash,name='dash'),
    path('logout/',views.logout,name='logout'),
    path('car_categories',views.car_categories,name='car_categories'),
    path('add_to_cart/<int:id>',views.add_to_cart,name='add_to_cart'),
    path('view_cart',views.view_cart,name='view_cart'),
    path('checkout',views.checkout,name='checkout'),
    path('cart_pay',views.cart_pay,name='cart_pay'),
    path('remove_cart/<int:id>',views.remove_cart,name='remove_cart'),
    path('update_cart/<int:id>/<str:action>',views.update_cart,name='update_cart'),
    path('view_sql_detections', views.view_sql_detections, name='view_sql_detections'),
    path('admin_block_ip/<str:ip>', views.admin_block_ip, name='admin_block_ip'),
    path('admin_unblock_ip/<str:ip>', views.admin_unblock_ip, name='admin_unblock_ip'),
    path('admin_block_user/<str:uid>', views.admin_block_user, name='admin_block_user'),
    path('admin_unblock_user/<str:uid>', views.admin_unblock_user, name='admin_unblock_user'),
    path('userdelete/<int:id>',views.userdelete,name='userdelete'),
    path('userupdate/<int:id>',views.userupdate,name='userupdate'),
    path('userupdate/edituser/<int:id>',views.edituser,name='edituser'),
    path('track',views.track_order,name='track'),
    path('track/<int:order_id>', views.track_order, name='track_specific'),

    path('admin/', admin.site.urls),


] + static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)

