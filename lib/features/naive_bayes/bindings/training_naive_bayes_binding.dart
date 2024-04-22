import 'package:algoritma_knn/features/naive_bayes/controllers/training_naive_bayes_controller.dart';
import 'package:get/instance_manager.dart';

class TrainingNaiveBayesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingNaiveBayesController>(
      () => TrainingNaiveBayesController(),
    );
  }
}
