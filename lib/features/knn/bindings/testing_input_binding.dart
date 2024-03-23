import 'package:algoritma_knn/features/knn/controllers/testing_input_controller.dart';
import 'package:get/instance_manager.dart';

class TestingInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestingInputController>(
      () => TestingInputController(),
    );
  }
}
