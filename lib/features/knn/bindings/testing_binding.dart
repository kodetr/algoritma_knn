import 'package:algoritma_knn/features/knn/controllers/testing_controller.dart';
import 'package:get/instance_manager.dart';

class TestingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestingController>(
      () => TestingController(),
    );
  }
}
