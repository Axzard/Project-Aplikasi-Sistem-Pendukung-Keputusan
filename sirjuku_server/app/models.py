from pydantic import BaseModel

class StudentInput(BaseModel):
    minat: str
    bakat: str
    nilai_matematika: int
    nilai_biologi: int
    nilai_fisika: int
    nilai_kimia: int
    nilai_bahasa_inggris: int
    nilai_bahasa_indonesia: int
    nilai_sejarah: int
    nilai_ekonomi: int
    nilai_geografi: int
    nilai_sosiologi: int
    nilai_pkn: int