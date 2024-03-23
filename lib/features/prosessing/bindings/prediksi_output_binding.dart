import 'package:algoritma_knn/features/prosessing/controllers/prediksi_output_controller.dart';
import 'package:get/instance_manager.dart';

class PrediksiOutputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrediksiOutputController>(
      () => PrediksiOutputController(),
    );
  }
}
