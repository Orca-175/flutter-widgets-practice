import 'package:flutter/material.dart';
import 'package:mobapp_orca/stateful_choice_chip.dart';
import 'package:mobapp_orca/labeled_checkbox.dart';

class DialogSection extends StatelessWidget {
  const DialogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton(
        onPressed: () {
          showDialog(
            context: context, 
            builder: (BuildContext context) => Dialog(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Dialogs are used for alerting the user of important information. They can also be used to '
                        'present the user with a critical choice!',
                        textAlign: TextAlign.center,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      }, 
                      child: Text('close'),
                    ),
                  ],
                ),
              ),
            )
          );
        }, 
        child: Text('Show dialog!'),
      ),
    );
  }
}

class TableMaker extends StatelessWidget {
  final List<String> tableColumns;
  final List<List<String>> tableRows;

  const TableMaker({super.key, required this.tableColumns, required this.tableRows});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: [
        for (var label in tableColumns)
          DataColumn(label: Text(label)),
      ], 
      rows: [
        for (var row in tableRows)
          DataRow(
            cells: [
              for (var cell in row)
                DataCell(Text(cell)),
            ]
          ),
      ],
    );
  }
}

class DatePickerSection extends StatefulWidget {
  const DatePickerSection({super.key});

  @override
  State<DatePickerSection> createState() => _DatePickerSectionState();
}

class _DatePickerSectionState extends State<DatePickerSection> {
  final defaultMessage = 'Your picked date goes here!';
  late var pickedDate = defaultMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(pickedDate),
          SizedBox(height: 12),
          FilledButton(
            onPressed: () async {
                DateTime? date = await showDatePicker(
                  context: context,
                  firstDate: DateTime(1900),
                  lastDate: DateTime(3000),
                  initialDate: DateTime.now(),
                );

              setState(()  {
                pickedDate = date != null ? '${date.year}/${date.month}/${date.day}' : defaultMessage;
              });
            },   
            child: Text('Pick a date!'),
            ),
        ],
      ),
    );
  }
}

class ChipsSection extends StatefulWidget {
  const ChipsSection({super.key});

  @override
  State<ChipsSection> createState() => _ChipsSectionState();
}

class _ChipsSectionState extends State<ChipsSection> {
  final defaultChoice = 'Your choice shows up here!';
  late var selection = defaultChoice;

  void _setChoice(String choice) {
    setState(() {
        selection = choice;
      });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); 

    return Center(
      child: Column(
        children: [
          Chip(
            backgroundColor: theme.colorScheme.primary,
            label: Text(selection, style: TextStyle(color: theme.colorScheme.onPrimary)),
          ),
          SizedBox(height: 12.0),
          Wrap(
            direction: Axis.horizontal,
            spacing: 8.0,
            alignment: WrapAlignment.center,
            children: [
              StatefulChoiceChip(
                selection: selection,
                defaultChoice: defaultChoice,
                choice: 'First choice!',
                setChoice: _setChoice 
              ),
              StatefulChoiceChip(
                selection: selection,
                defaultChoice: defaultChoice,
                choice: 'Second choice!',
                setChoice: _setChoice 
              ),
              StatefulChoiceChip(
                selection: selection,
                defaultChoice: defaultChoice,
                choice: 'Third choice!',
                setChoice: _setChoice 
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CheckboxesSection extends StatefulWidget {
  const CheckboxesSection({super.key});

  @override
  State<CheckboxesSection> createState() => _CheckboxesSectionState();
}

class _CheckboxesSectionState extends State<CheckboxesSection> {
  final List<bool?> choices = [false, false, false];

  void setCheckFirst(bool? value) {
    setState(() {
      choices[0] = value;
    });
  } 

  void setCheckSecond(bool? value) {
    setState(() {
      choices[1] = value;
    });
  }

  void setCheckThird(bool? value) {
    setState(() {
      choices[2] = value;
    });
  } 

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Text('Option 1 is \n${choices[0]}!', textAlign: TextAlign.center)),
                Expanded(child: Text('Option 2 is \n${choices[1]}!', textAlign: TextAlign.center)),
                Expanded(child: Text('Option 3 is \n${choices[2]}!', textAlign: TextAlign.center)),
              ],
            ),
            LabeledCheckbox(
              text: 'This is option 1!',
              isChecked: choices[0],
              setCheck: setCheckFirst,
            ),
            LabeledCheckbox(
              text: 'This is option 2!',
              isChecked: choices[1],
              setCheck: setCheckSecond,
            ),
            LabeledCheckbox(
              text: 'This is option 3!',
              isChecked: choices[2],
              setCheck: setCheckThird,
            ),
          ],
        ),
      ),
    );
  }
}