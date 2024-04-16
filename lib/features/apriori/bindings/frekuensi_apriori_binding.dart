import 'package:algoritma_knn/features/apriori/controllers/frekuensi_apriori_controller.dart';
import 'package:get/instance_manager.dart';

class FrekuensiAprioriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FrekuensiAprioriController>(
      () => FrekuensiAprioriController(),
    );
  }
}
