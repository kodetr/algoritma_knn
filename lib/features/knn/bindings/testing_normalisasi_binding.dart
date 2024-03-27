import 'package:algoritma_knn/features/knn/controllers/testing_normalisasi_controller.dart';
import 'package:get/instance_manager.dart';

class TestingNorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestingNorController>(
      () => TestingNorController(),
    );
  }
}
