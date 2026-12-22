MediScan AI — Prescription Image Classification
Project Description
MediScan AI is a Final Year Project (FYP) that classifies prescription images into three categories using a deep learning model. The trained model is converted to TensorFlow Lite (TFLite) for offline mobile deployment and integrated into a Flutter application. A Gradio live demo is also included for web-based testing.

Classes
Handwritten — Handwritten doctor prescriptions

Printed — Printed/typed prescriptions

Not Prescription — Images that are not prescriptions

Model Details
Architecture: MobileNetV2 (transfer learning) + GlobalAveragePooling2D + Dropout + Dense (softmax)

Input: 224×224×3 RGB image

Output: 3 classes with confidence score

Total Parameters: 5,290,955 (20.18 MB)

Framework: TensorFlow / Keras

Dataset
Source: Self-collected images

Total Samples: 1049 images

Class Distribution:

Handwritten: 449 samples

Printed: 280 samples

Not Prescription: 320 samples

Split: 70% Train / 15% Validation / 15% Test (stratified)

Performance (Test Set — 34 samples)
Metric	Value
Test Accuracy	67.65%
Precision (macro)	0.84
Recall (macro)	0.69
F1-score (macro)	0.61
TFLite Models
Model	Size (MB)
final_model.keras	9.19
model.tflite	8.50
model_quant.tflite	2.43
Repository Structure
MediScan-AI/
├── notebook/
│ └── MediScan_Training.ipynb
├── models/
│ ├── final_model.keras
│ ├── model.tflite
│ ├── model_quant.tflite
│ └── labels.txt
├── app/
│ └── flutter_app/
├── demo/
│ └── gradio_demo.py
├── model_card.md
├── requirements.txt
└── README.md

How to Run
1. Gradio Live Demo
pip install -r requirements.txt
python demo/gradio_demo.py

2. Flutter App
The Flutter integration code is provided in `app/lib/prescription_check.dart`. The APK is available in the repository root (or via Google Drive link). The app uses `tflite_flutter` to run the model offline.

**### 3. Android APK
**Download the APK from Google Drive: [Download APK]
https://drive.google.com/file/d/1bsd4EBXtlB1uYPAj7LzVj0DN9yQ5ndgK/view?usp=drive_link
The app works offline and uses the TFLite model for predictions.

Additional Features (Task 10)
Live Demo: Gradio web interface (demo/gradio_demo.py)

Model Card: Full documentation in model_card.md

Team Contributions
Member	Role
Saqib Waheed	Dataset collection, preprocessing, model training, evaluation, TFLite conversion, Gradio demo, Model Card
Hamza	GitHub repository setup and initial version control configuration
Abdullah	Flutter mobile app development and model integration
Limitations
Predictions may be affected by image quality (blur, low light, angle)

Test set is small (34 samples)

Printed class recall is low (0.08)

Not intended for medical diagnosis; human verification is recommended

References
MobileNetV2: Sandler et al., 2018

TensorFlow Lite Documentation

Dataset: Self-collected

Course Details
Course: Artificial Intelligence Lab

Class: BSIT-6

Instructor: M. Umar Sultan

University: National University of Modern Languages (NUML), Rawalpindi
