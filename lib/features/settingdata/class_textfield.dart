import 'package:algoritma_knn/widgets/forms.dart';
import 'package:flutter/material.dart';

class ClassTextfield extends StatefulWidget {
  final String? initialValue;
  final ValueChanged onChanged;

  const ClassTextfield({
    super.key,
    this.initialValue,
    required this.onChanged,
  });

  @override
  State<ClassTextfield> createState() => _VariabelTextfieldState();
}

class _VariabelTextfieldState extends State<ClassTextfield> {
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
      title: 'Nama Class',
      onValidator: (v) {
        if (v == null || v.trim().isEmpty) {
          return 'Inputan variabel masih kosong!';
        }
        return null;
      },
    );
  }
}
