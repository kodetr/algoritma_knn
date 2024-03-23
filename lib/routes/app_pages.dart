import 'package:algoritma_knn/features/prosessing/bindings/prediksi_input_binding.dart';
import 'package:algoritma_knn/features/prosessing/bindings/prediksi_output_binding.dart';
import 'package:algoritma_knn/features/prosessing/bindings/processing_binding.dart';
import 'package:algoritma_knn/features/prosessing/bindings/testing_input_binding.dart';
import 'package:algoritma_knn/features/prosessing/bindings/training_input_binding.dart';
import 'package:algoritma_knn/features/prosessing/perdiksi_output_page_view.dart';
import 'package:algoritma_knn/features/prosessing/prediksi_input_page_view.dart';
import 'package:algoritma_knn/features/prosessing/testing_input_page_view.dart';
import 'package:algoritma_knn/features/prosessing/training_input_page_view.dart';
import 'package:algoritma_knn/features/prosessing/processing_page_view.dart';
import 'package:algoritma_knn/features/settingdata/class_page.dart';
import 'package:algoritma_knn/features/settingdata/title_input_page.dart';
import 'package:algoritma_knn/features/settingdata/variable_page.dart';
import 'package:algoritma_knn/pages/about_page.dart';
import 'package:algoritma_knn/pages/splash_page.dart';
import 'package:get/route_manager.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;
  // static const INITIAL = Routes.PROCESSING;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashPage(),
      // binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.PROCESSING,
      page: () => ProcessingPage(),
      binding: ProcessingBinding(),
    ),
    GetPage(
        name: _Paths.TRAININGINPUT,
        page: () => const TrainingInputPage(),
        binding: TrainingInputBinding()),
    GetPage(
        name: _Paths.TESTINGINPUT,
        page: () => const TestingInputPage(),
        binding: TestingInputBinding()),
    GetPage(
        name: _Paths.PREDIKSIINPUT,
        page: () => PrediksiInputPage(),
        binding: PrediksiInputBinding()),
    GetPage(
        name: _Paths.PREDIKSIOUTPUT,
        page: () => const PrediksiOutputPage(),
        binding: PrediksiOutputBinding()),
    GetPage(
      name: _Paths.VARIABEL,
      page: () => const VariablePage(),
    ),
    GetPage(
      name: _Paths.TITLEINPUT,
      page: () => const TitleInputPage(),
    ),
    GetPage(
      name: _Paths.CLASS,
      page: () => const ClassPage(),
    ),
    GetPage(
      name: _Paths.TENTANG,
      page: () => const TentangPage(),
    ),
  ];
}
