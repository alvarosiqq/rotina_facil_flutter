import 'package:image_picker/image_picker.dart';
class ImageService {
  final ImagePicker picker;
  ImageService({ImagePicker? picker}) : picker = picker ?? ImagePicker();
  Future<XFile?> pickPhoto() async {
    try { return await picker.pickImage(source: ImageSource.gallery, imageQuality: 80); }
    on Exception { return null; } // Cancelamento/indisponibilidade não apaga dados do formulário.
  }
}
