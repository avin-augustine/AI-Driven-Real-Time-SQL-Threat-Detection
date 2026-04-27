# % -*- coding: utf-8 -*-

import cv2
import pickle
#from hostel.models import *
import datetime
import os
#print(os.listdir('ml_code/database'))
label=list(os.listdir('ml_code/database'))



 
def face_recognize(status):
    base_dir="ml_code/"
    # create objects
    cam = cv2.VideoCapture(0)
    #model = cv2.createFisherFaceRecognizer()
    #model = cv2.face.FisherFaceRecognizer_create()
    model = cv2.face.LBPHFaceRecognizer_create()
    faceD = cv2.CascadeClassifier(base_dir+"haarcascade_frontalface_default.xml")

    f= open(base_dir+"cand.txt","w")
    f.write("")
    f.close()
    i=0
    flag=0

    f=open(base_dir+"candt.txt", "r")
    contents =f.read()
    print(contents)



    with open(base_dir+'model.pkl', 'rb') as f:
            ids = pickle.load(f)
    model.read(base_dir+'model.xml')

    uid = None
    while (cam.isOpened()):

        ret, frame = cam.read()
        if not(ret):
            continue
        gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        faces = faceD.detectMultiScale(gray, 1.3, 5)
        for (x,y,w,h) in faces:
            cv2.rectangle(frame,(x,y),(x+w,y+h),(255,0,0),2)
            face = gray[y:y+h,x:x+w]
            face = cv2.resize(face,(130,100))
            result = model.predict(face)
            # Use ids from model.pkl
            uid = ids.get(result[0])
            if result[1] < 85:
                 flag = 1

                 
            
                 
               
        
        cv2.imshow("Identifying face", frame)
        if flag==1 or cv2.waitKey(1) & 0xFF == ord("q"):
            break
            
    cam.release()
    cv2.destroyAllWindows()
    return uid


#face_recognize("entry")

