# 🚗 AI-Driven Real-Time SQL Threat Detection System

## 🔷 Overview

This project is a secure and intelligent e-commerce platform developed for purchasing premium toy cars. It integrates **AI-based SQL Injection detection** and **facial recognition authentication** to enhance the security of online transactions.

The system not only performs normal shopping operations but also actively monitors and prevents malicious SQL queries in real time.

---

## 🔷 Key Features

### 🔐 Secure Authentication

* Username & password login
* Facial recognition using OpenCV
* Face verification during login and payment

### 🛒 E-Commerce Functionality

* Browse premium toy car collections
* Add to cart and manage items
* Secure checkout and payment system

### 🤖 AI-Based SQL Injection Detection

* Real-time monitoring of SQL queries
* Detection using:

  * Convolutional Neural Networks (CNN)
  * Bidirectional LSTM (BiLSTM)
* Automatic blocking of malicious queries

### 🛡️ Security Management

* Logging of detected SQL injection attempts
* Admin can block suspicious users/IPs
* Prevents unauthorized database access

### 🧑‍💼 Admin Panel

* Manage products (Add / Update / Delete)
* View users and transactions
* Monitor attack logs and feedback

---

## 🔷 Technologies Used

### 💻 Frontend

* HTML
* CSS
* Bootstrap
* JavaScript

### ⚙️ Backend

* Python
* Django

### 🗄️ Database

* MySQL

### 🤖 AI / Machine Learning

* TensorFlow
* Keras
* NumPy
* Pandas

### 👁️ Computer Vision

* OpenCV (Facial Recognition)

---

## 🔷 Project Structure (Simplified)

```
project/
│── manage.py
│── app/
│── templates/
│── static/
│── ML/
│    ├── train.py
│    ├── predict.py
│── .gitignore
│── README.md
```

---

## 🔷 How to Run the Project

1. Clone the repository:

```
git clone https://github.com/your-username/your-repo-name.git
```

2. Navigate to the project folder:

```
cd your-repo-name
```

3. Install dependencies:

```
pip install -r requirements.txt
```

4. Run the server:

```
python manage.py runserver
```

5. Open in browser:

```
http://127.0.0.1:8000/
```

---

## 🔷 Important Note on ML Models ⚠️

Due to GitHub file size limitations, trained model files (`.h5`, `.pkl`, `.xml`) are not included in this repository.

To use the ML module:

* Train the model using provided scripts
  OR
* Add your trained model files manually

---

## 🔷 Future Enhancements

* Deploy system on cloud platform
* Integrate real-time payment gateways
* Improve model accuracy with larger datasets
* Add multi-factor authentication
* Enhance UI/UX design

---

## 🔷 Conclusion

This project demonstrates how modern technologies like AI and biometric authentication can be integrated into web applications to provide a secure and intelligent environment for online transactions.

---

## 👨‍💻 Author

Avin Augustine
MCA Student
Kerala, India
