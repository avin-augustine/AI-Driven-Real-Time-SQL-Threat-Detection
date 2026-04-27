import pandas as pd
from nltk.corpus import stopwords
from tensorflow.keras.models import load_model
import joblib
import numpy as np

def predict(inp):
    df=pd.DataFrame({'sen':[inp]})
    vectorizer=joblib.load("ML/vectorizer.joblib")
    x = vectorizer.transform(df['sen'].values.astype('U')).toarray()
    x.shape=(1,64,64,1)
    model=load_model("ML/model_1.h5")
    pred=model.predict(x)
    p="sql_injection" if pred[0][1]>=0.99 else "no_sql_injection"
    return p