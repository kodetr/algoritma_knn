import 'package:algoritma_knn/shared/theme.dart';
import 'package:algoritma_knn/widgets/buttons.dart';
import 'package:flutter/material.dart';

class ResultListExpenable extends StatelessWidget {
  final Widget? widget;

  const ResultListExpenable({
    super.key,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
        top: 10,
      ),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          width: 2,
          color: whiteColor,
        ),
      ),
      child: widget,
    );
  }
}

class ResultProcessing extends StatelessWidget {
  final String? judul;
  final String? deskripsi;
  final VoidCallback? onTapDetail;

  const ResultProcessing({
    super.key,
    this.judul,
    this.deskripsi,
    this.onTapDetail,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Judul :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Deskripsi :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            CustomFillButton(
              color: purpleColor,
              title: 'Data Detail',
              onPressed: onTapDetail,
            )
          ],
        ),
      ),
    );
  }
}

class ResultItemForm extends StatelessWidget {
  final ImageProvider widgetImage;
  final String name;
  // final String phone;
  final VoidCallback? onTap;

  const ResultItemForm({
    super.key,
    required this.widgetImage,
    required this.name,
    // required this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 2,
              color: whiteColor,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 5,
              ),
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image:
                        DecorationImage(image: widgetImage, fit: BoxFit.cover)),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                name,
                textAlign: TextAlign.center,
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: medium,
                ),
              ),

              const SizedBox(
                height: 2,
              ),
              // Text(
              //   phone,
              //   style: greyTextStyle.copyWith(fontSize: 12),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
