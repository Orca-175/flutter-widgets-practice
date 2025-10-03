import 'package:flutter/material.dart';

class StatefulCheckbox extends StatefulWidget {
  final bool? isChecked;
  final ValueChanged<bool?> setCheck;
  const StatefulCheckbox({super.key, required this.isChecked, required this.setCheck});

  @override
  State<StatefulCheckbox> createState() => _CheckboxState();
}

class _CheckboxState extends State<StatefulCheckbox> {

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: widget.isChecked,
      onChanged: (bool? value) {
          widget.setCheck(value);
      }
    );
  }
}
