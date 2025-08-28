import numpy as np
from app.load_assets import model, le_minat, le_bakat, le_jurusan

def predict_major(data):
    # Encode input
    encoded_minat = le_minat.transform([data.minat])[0]
    encoded_bakat = le_bakat.transform([data.bakat])[0]

    input_array = np.array([[
        encoded_minat,
        encoded_bakat,
        data.nilai_matematika,
        data.nilai_biologi,
        data.nilai_fisika,
        data.nilai_kimia,
        data.nilai_bahasa_inggris,
        data.nilai_bahasa_indonesia,
        data.nilai_sejarah,
        data.nilai_ekonomi,
        data.nilai_geografi,
        data.nilai_sosiologi,
        data.nilai_pkn
    ]])

    prediction = model.predict(input_array)[0]
    jurusan = le_jurusan.inverse_transform([prediction])[0]
    return {"jurusan": jurusan}