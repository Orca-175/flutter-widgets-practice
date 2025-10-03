import 'package:flutter/material.dart';
import 'package:mobapp_orca/header_text.dart';
import 'package:mobapp_orca/home_page_widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage()
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widgets'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
        child: ListView(
          children: [
            // Cards
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeaderText('This is a Card!'),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                      child: Text('Cards are super useful for grouping related elements!'),
                    ),
                  ],
                ),
              ),
            ),
        
            Divider(),

            // Dividers  
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('These are Dividers!'),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Text(
                      "They're the lines above and below this section. Dividers are a good way to seperate "
                      "unrelated elements. Use both Cards and Dividers to organize your app as you see fit!",
                      ),
                  ),
                ],
              ),
            ),
        
            Divider(),

            // Checkboxes
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('These are Checkboxes!'),
                  CheckboxesSection(),
                  SizedBox(height: 12),
                  Text('Checkboxes allow users to enter one or more true or false (checked or unchecked) inputs!'),
                ],
              ),
            ),

            Divider(),

            // Chips
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('These are Chips!'),
                  ChipsSection(),
                  SizedBox(height: 12),
                  Text(
                    'Chips are very versatile, and there are multiple different kinds! Above are called Choice Chips. '
                    'They let users pick among a group of possible options!',
                  ),
                ],
              ),
            ),

            Divider(),

            // Data Tables
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('This is a Data Table!'),
                  TableMaker(
                    tableColumns: ['Song', 'Artist', 'Year'],
                    tableRows: [
                      ['My Dearest', 'Supercell (ryo)', '2011'],
                      ['Daydream Skytrain', 'Orangestar', '2015'],
                      ['Kaiju', 'Sakanaction', '2025'],
                    ],
                  ),
                  SizedBox(height: 12),
                  Text('Data Tables can be used to arrange data in a presentable way!'),
                ],
              ),
            ),

            Divider(),
            
            // Date Pickers
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('This is a Date Picker!'),
                  DatePickerSection(),
                  SizedBox(height: 12),
                  Text('Date Pickers are useful for getting date and time input from your users!'),
                ],
              ),
            ),

            Divider(),

            // Dialogs
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderText('This is a Dialog!'),
                  DialogSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
