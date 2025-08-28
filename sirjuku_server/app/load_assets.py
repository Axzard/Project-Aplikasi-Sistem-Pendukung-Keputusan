import pickle

model_path = "model/decision_tree_model.pkl"
le_minat_path = "model/le_minat.pkl"
le_bakat_path = "model/le_bakat.pkl"
le_jurusan_path = "model/le_jurusan.pkl"

with open(model_path, "rb") as f:
    model = pickle.load(f)

with open(le_minat_path, "rb") as f:
    le_minat = pickle.load(f)

with open(le_bakat_path, "rb") as f:
    le_bakat = pickle.load(f)

with open(le_jurusan_path, "rb") as f:
    le_jurusan = pickle.load(f)