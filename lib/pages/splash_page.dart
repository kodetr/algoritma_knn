import 'dart:async';

import 'package:algoritma_knn/routes/app_pages.dart';
import 'package:algoritma_knn/shared/theme.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushNamedAndRemoveUntil(
          context, Routes.PROCESSING, (route) => false);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: purpleColor,
      body: Center(
        child: Container(
          width: 155,
          height: 155,
          decoration: const BoxDecoration(
              image: DecorationImage(
            image: AssetImage(
              'assets/logo.png',
            ),
          )),
        ),
      ),
    );
  }
}
