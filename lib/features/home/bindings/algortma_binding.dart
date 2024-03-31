import 'package:algoritma_knn/features/home/controllers/algoritma_controller.dart';
import 'package:get/instance_manager.dart';

class AlgoritmaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AlgoritmaController>(
      () => AlgoritmaController(),
    );
  }
}
