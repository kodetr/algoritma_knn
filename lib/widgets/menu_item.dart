import 'package:algoritma_knn/shared/theme.dart';
import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final String iconUrl;
  final String title;
  final double? width;
  final double? height;
  final double? iconWidth;

  final VoidCallback? onTap;

  const MenuItem({
    Key? key,
    required this.iconUrl,
    required this.title,
    this.width = 70,
    this.height = 70,
    this.iconWidth = 30,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width,
            height: height,
            margin: const EdgeInsets.only(
              bottom: 8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: whiteColor,
            ),
            child: Center(
              child: Image.asset(
                iconUrl,
                width: iconWidth,
              ),
            ),
          ),
          Text(
            title,
            style: blackTextStyle.copyWith(
              fontWeight: medium,
            ),
          ),
        ],
      ),
    );
  }
}
