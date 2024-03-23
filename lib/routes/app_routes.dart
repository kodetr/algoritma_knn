part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const VARIABEL = _Paths.VARIABEL;
  static const CLASS = _Paths.CLASS;
  static const TITLEINPUT = _Paths.TITLEINPUT;
  static const PROCESSING = _Paths.PROCESSING;
  static const TRAININGINPUT = _Paths.TRAININGINPUT;
  static const TESTINGINPUT = _Paths.TESTINGINPUT;
  static const PREDIKSIINPUT = _Paths.PREDIKSIINPUT;
  static const PREDIKSIOUTPUT = _Paths.PREDIKSIOUTPUT;
  static const TENTANG = _Paths.TENTANG;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const VARIABEL = '/variabel';
  static const CLASS = '/class';
  static const TITLEINPUT = '/title-input';
  static const PROCESSING = '/processing';
  static const TRAININGINPUT = '/training-input';
  static const TESTINGINPUT = '/testing-input';
  static const PREDIKSIINPUT = '/prediksi-input';
  static const PREDIKSIOUTPUT = '/prediksi-output';
  static const TENTANG = '/tentang';
}
