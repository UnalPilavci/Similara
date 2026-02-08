import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

class OcrService {
  static final _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  static final _picker = ImagePicker();
  static Future<String?> pickAndRecognize({required bool fromCamera}) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 100,
      );
      if (image == null) return null;
      final inputImage = InputImage.fromFilePath(image.path);
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);
      return recognizedText.text;
    } catch (e) {
      return "Hata oluştu: $e";
    }
  }
  static void close() {
    _textRecognizer.close();
  }
}