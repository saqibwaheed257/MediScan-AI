# Model Card: Prescription Image Classification Model (MediScan AI)

## 1. Model Details
- **Developed by:** Saqib Waheed, Abdullah, Hamza
- **Course:** Artificial Intelligence Lab — BSIT-6, NUML Rawalpindi
- **Instructor:** M. Umar Sultan
- **Date:** [Submission Date]
- **Model type:** CNN with transfer learning — MobileNetV2 (functional)
- **Framework:** TensorFlow / Keras → TensorFlow Lite (quantized)
- **Input:** 224×224×3 RGB image
- **Output:** 3 classes with confidence score

## 2. Project Description
This model classifies prescription images into three categories:
1. **Handwritten** — doctor ki handwritten prescription
2. **Printed** — printed/typed prescription
3. **Not Prescription** — koi bhi doosri image jo prescription nahi hai

## 3. Intended Use
- **Primary use:** Academic project and image classification demonstration (FYP — MediScan AI)
- **Target users:** Pharmacy staff / students / general public
- **Deployment:** Flutter mobile app (offline) + Gradio web demo
- **Out of scope:** Medical diagnosis ya legal decision ke liye use na kiya jaye

## 4. Dataset
- **Source:** Self-collected images
- **Total samples:** 1049 images
- **Classes:**
  - Handwritten: 449 samples (139 handwritten + 310 handwritten_crops)
  - Printed: 280 samples
  - Not Prescription: 320 samples
- **Preprocessing:** Resized to 224×224, normalized, data augmentation
- **Balancing:** Class weights + data augmentation
- **Split:** 70% train / 15% validation / 15% test (stratified)

## 5. Model Architecture
- **Base model:** MobileNetV2 (pretrained on ImageNet)
- **Input:** (224, 224, 3)
- **Feature extractor:** mobilenetv2_1.00_224
- **Pooling:** GlobalAveragePooling2D
- **Regularization:** Dropout
- **Classifier:** Dense (3, softmax)
- **Total params:** 5,290,955 (20.18 MB)
- **Trainable params:** 1,514,563 (5.78 MB)

## 6. Performance (Test Set — 34 samples)
| Metric | Value |
|--------|-------|
| Test Accuracy | 67.65% |
| Precision (macro) | 0.84 |
| Recall (macro) | 0.69 |
| F1-score (macro) | 0.61 |

## 7. TFLite Model
| Model | Size (MB) |
|-------|-----------|
| final_model.keras | 9.19 |
| model.tflite | 8.50 |
| model_quant.tflite | 2.43 |

## 8. Limitations
- Predictions may be affected by image quality (blur, low light, angle)
- Test set chhota hai (34 samples)
- Printed class ki recall kam hai (0.08)
- Human verification recommended
- Not intended for medical diagnosis

## 9. Additional Features (Task 10)
1. Live demo: Gradio app
2. Model card: Ye document

## 10. References
- Self-collected dataset
- MobileNetV2 paper (Sandler et al., 2018)
- TensorFlow Lite documentation
