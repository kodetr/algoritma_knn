import 'package:algoritma_knn/features/kmeans/controllers/training_controller.dart';
import 'package:get/instance_manager.dart';

class TrainingKmeansBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingKmeansController>(
      () => TrainingKmeansController(),
    );
  }
}
