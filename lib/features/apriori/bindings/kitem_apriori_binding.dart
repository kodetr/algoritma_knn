import 'package:algoritma_knn/features/apriori/controllers/kitem_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class KItemAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KItemAprioriController>(
      () => KItemAprioriController(),
    );
  }
}
