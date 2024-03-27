import 'package:algoritma_knn/features/knn/controllers/training_controller.dart';
import 'package:get/instance_manager.dart';

class TrainingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingController>(
      () => TrainingController(),
    );
  }
}
