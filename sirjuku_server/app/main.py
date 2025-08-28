from fastapi import FastAPI
from app.models import StudentInput
from app.predict import predict_major

app = FastAPI()

@app.post("/predict")
def predict(data: StudentInput):
    rekomendasi = predict_major(data)
    return {"rekomendasi": rekomendasi}