import 'package:algoritma_knn/features/prosessing/controllers/prediksi_input_controller.dart';
import 'package:get/instance_manager.dart';

class PrediksiInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrediksiInputController>(
      () => PrediksiInputController(),
    );
  }
}
