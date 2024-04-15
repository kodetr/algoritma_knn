import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';

class AtributTextfield extends StatefulWidget {
  final String? initialValue;
  final ValueChanged onChanged;

  const AtributTextfield({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  @override
  State<AtributTextfield> createState() => _AtributTextfieldState();
}

class _AtributTextfieldState extends State<AtributTextfield> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.text = widget.initialValue ?? '';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFormField(
      controller: _controller,
      onChanged: widget.onChanged,
      title: 'Nama Atribut',
      onValidator: (v) {
        if (v == null || v.trim().isEmpty) {
          return 'Inputan atribut masih kosong!';
        }
        return null;
      },
    );
  }
}
