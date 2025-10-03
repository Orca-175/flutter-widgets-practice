import 'package:flutter/material.dart';

class StatefulChoiceChip extends StatefulWidget {
  final String selection;
  final String? defaultChoice;
  final String choice;
  final ValueChanged<String> setChoice;

  const StatefulChoiceChip({
    super.key, 
    required this.selection, 
    this.defaultChoice, 
    required this.choice, 
    required this.setChoice
  });

  @override
  State<StatefulChoiceChip> createState() => _StatefulChoiceChipState();
}

class _StatefulChoiceChipState extends State<StatefulChoiceChip> {
  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(widget.choice),
      selected: widget.selection == widget.choice, 
      onSelected: (selected) => { 
        setState(() {
          // onSelected is applied to !selected, so if selected is currently false, within onSelected it's true.
          if (widget.defaultChoice == null) {
            widget.setChoice(widget.choice);
          } else {
            selected ? widget.setChoice(widget.choice) : widget.setChoice('${widget.defaultChoice}'); 
          }
        })
      }, 
    );
  }
}
