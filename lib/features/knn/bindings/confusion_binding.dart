import 'package:algoritma_knn/features/knn/controllers/confusion_controller.dart';
import 'package:get/instance_manager.dart';

class ConfusionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfusionController>(
      () => ConfusionController(),
    );
  }
}
