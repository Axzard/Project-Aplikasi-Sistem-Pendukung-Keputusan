sebelum jalankan program pastikan library nya sudah di install berikut perintah untuk menginstall library: 
    "pip install -r requirements.txt"

# Sistem Rekomendasi Jurusan Kuliah

API untuk merekomendasikan 3 jurusan kuliah terbaik untuk siswa berdasarkan minat, bakat, dan nilai mata pelajaran menggunakan Decision Tree.

## Cara Menjalankan

```bash
uvicorn app.main:app --reload


## uji coba lewat FastAPI
```bash
http://localhost:8000/docs
-   klik POST `/predict`
-   klik try it out
-   ketik minat, bakat, nilai seperti di bawah ini:
{
  "minat": "Teknologi",
  "bakat": "Logika",
  "nilai_matematika": 85,
  "nilai_biologi": 70,
  "nilai_fisika": 80,
  "nilai_kimia": 78,
  "nilai_bahasa_inggris": 90,
  "nilai_bahasa_indonesia": 88,
  "nilai_sejarah": 75,
  "nilai_ekonomi": 70,
  "nilai_geografi": 72,
  "nilai_sosiologi": 65,
  "nilai_pkn": 80
}
-   klik execute 
```


