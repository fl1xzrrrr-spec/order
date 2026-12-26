import 'package:flutter/material.dart';

import 'info_field.dart';

/// Два поля в строку одинаковой ширины и высоты.
class FieldRow extends StatelessWidget {
  const FieldRow(this.left, this.right, {super.key});

  final InfoField left;
  final InfoField right;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: 10),
          Expanded(child: right),
        ],
      ),
    );
  }
}
