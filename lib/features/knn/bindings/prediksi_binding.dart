import 'package:algoritma_knn/features/knn/controllers/prediksi_controller.dart';
import 'package:get/instance_manager.dart';

class PrediksiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PrediksiController>(
      () => PrediksiController(),
    );
  }
}
