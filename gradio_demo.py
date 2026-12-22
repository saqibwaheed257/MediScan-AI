import gradio as gr
import numpy as np
from PIL import Image
from tensorflow import keras
import os

# Model files current directory ya models folder se load karo
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
EXPORT = os.path.join(BASE_DIR, "models")
if not os.path.exists(os.path.join(EXPORT, "final_model.keras")):
    EXPORT = BASE_DIR  # agar files seedha root mein hain

gmodel = keras.models.load_model(os.path.join(EXPORT, "final_model.keras"))
glabels = open(os.path.join(EXPORT, "labels.txt")).read().strip().split("\n")

def predict(img):
    if img is None:
        return {}
    im = Image.fromarray(img).convert("RGB").resize((224, 224))
    x = np.array(im, dtype="float32")[None]  # raw 0-255, normalization model ke andar hai
    p = gmodel.predict(x, verbose=0)[0]
    return {glabels[i]: float(p[i]) for i in range(len(glabels))}

demo = gr.Interface(
    fn=predict,
    inputs=gr.Image(),
    outputs=gr.Label(num_top_classes=3),
    title="MediScan: Prescription Type Check",
    description="Photo daalein: handwritten, printed ya not_prescription",
)
demo.launch(share=True)
