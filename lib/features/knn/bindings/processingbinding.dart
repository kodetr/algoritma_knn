import 'package:algoritma_knn/features/knn/controllers/processing_controller.dart';
import 'package:get/instance_manager.dart';

class ProcessingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProcessingController>(
      () => ProcessingController(),
    );
  }
}
