import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

/// MediScan: Prescription Type Check
/// Model: MobileNetV2 (TFLite). Input: 224x224 RGB, raw pixels 0-255 (float32).
/// Normalization model ke andar hai, isliye yahan koi normalization NAHI karni.
/// Output: 3 probabilities, order labels.txt jaisa:
///   handwritten, not_prescription, printed
class PrescriptionCheckScreen extends StatefulWidget {
  const PrescriptionCheckScreen({super.key});

  @override
  State<PrescriptionCheckScreen> createState() => _PrescriptionCheckScreenState();
}

class _PrescriptionCheckScreenState extends State<PrescriptionCheckScreen> {
  Interpreter? _interp;
  List<String> _labels = [];
  File? _file;
  String _label = '';
  double _conf = 0;
  bool _busy = false;
  String _message = 'Prescription ki photo lein ya gallery se chunein';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _interp = await Interpreter.fromAsset('assets/model.tflite');
      final txt = await rootBundle.loadString('assets/labels.txt');
      _labels = txt
          .trim()
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      setState(() {});
    } catch (e) {
      setState(() => _message = 'Model load nahi hua: $e');
    }
  }

  Future<void> _pick(ImageSource src) async {
    if (_interp == null || _busy) return;
    final x = await ImagePicker().pickImage(source: src);
    if (x == null) return;

    setState(() => _busy = true);
    try {
      final bytes = await File(x.path).readAsBytes();
      var image = img.decodeImage(bytes);
      if (image == null) {
        setState(() {
          _busy = false;
          _message = 'Ghalat image hai, dobara koshish karein';
        });
        return;
      }
      image = img.bakeOrientation(image);
      final r = img.copyResize(image, width: 224, height: 224);

      // Raw pixels 0-255, shape [1, 224, 224, 3]
      final input = List.generate(
        1,
        (_) => List.generate(
          224,
          (y) => List.generate(224, (x) {
            final p = r.getPixel(x, y);
            return [p.r.toDouble(), p.g.toDouble(), p.b.toDouble()];
          }),
        ),
      );
      final output = List.generate(1, (_) => List.filled(_labels.length, 0.0));
      _interp!.run(input, output);

      final probs = output[0];
      var best = 0;
      for (var i = 1; i < probs.length; i++) {
        if (probs[i] > probs[best]) best = i;
      }
      final label = _labels[best];
      final conf = probs[best];

      String msg;
      if (conf < 0.6) {
        msg = 'Model pakka nahi hai. Saaf roshni mein dobara photo lein.';
      } else if (label == 'handwritten') {
        msg = 'Haath ki likhai hai. OCR galat parh sakta hai. Dawai lene se '
            'pehle caregiver ya pharmacist se confirm karein.';
      } else if (label == 'not_prescription') {
        msg = 'Ye prescription nahi lagti. Dobara photo lein.';
      } else {
        msg = 'Printed prescription hai. OCR se parha ja sakta hai.';
      }

      setState(() {
        _file = File(x.path);
        _label = label;
        _conf = conf;
        _message = msg;
        _busy = false;
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _message = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prescription Type Check')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_file != null) Image.file(_file!, height: 300),
            const SizedBox(height: 16),
            if (_busy) const CircularProgressIndicator(),
            if (_label.isNotEmpty && !_busy)
              Text(
                '$_label  (${(_conf * 100).toStringAsFixed(1)}%)',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 8),
            Text(_message, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _pick(ImageSource.camera),
              icon: const Icon(Icons.camera_alt),
              label: const Text('Camera'),
            ),
            ElevatedButton.icon(
              onPressed: () => _pick(ImageSource.gallery),
              icon: const Icon(Icons.photo),
              label: const Text('Gallery'),
            ),
          ],
        ),
      ),
    );
  }
}

