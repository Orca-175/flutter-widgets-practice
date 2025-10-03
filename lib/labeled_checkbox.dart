import 'package:flutter/material.dart';
import 'package:mobapp_orca/stateful_checkbox.dart';

class LabeledCheckbox extends StatefulWidget {
  final String text;
  final bool? isChecked;
  final ValueChanged<bool?> setCheck; 
  const LabeledCheckbox({super.key, required this.text, required this.isChecked, required this.setCheck});

  @override
  State<LabeledCheckbox> createState() => _LabeledCheckboxState();
}

class _LabeledCheckboxState extends State<LabeledCheckbox> {

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        StatefulCheckbox(
          isChecked: widget.isChecked,
          setCheck: widget.setCheck,
        ),
        Text(widget.text),
      ],
    );
  }
}
