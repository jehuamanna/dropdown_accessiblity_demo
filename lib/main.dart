import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

void main() => runApp(AccessibleDropdownApp());

class AccessibleDropdownApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Accessible Dropdown Demo',
      home: Scaffold(
        appBar: AppBar(title: Text('Accessible Dropdown')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AccessibleDropdown(),
        ),
      ),
    );
  }
}

class AccessibleDropdown extends StatefulWidget {
  @override
  State<AccessibleDropdown> createState() => _AccessibleDropdownState();
}

class _AccessibleDropdownState extends State<AccessibleDropdown> {
  final List<String> _items = ['Option 1', 'Option 2', 'Option 3'];
  String? _selectedItem;
  final ValueNotifier<String?> _selectedItemNotifier = ValueNotifier<String?>(
    null,
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      child: DropdownButtonFormField2<String>(
        decoration: InputDecoration(
          labelText: 'Choose an option',
          border: OutlineInputBorder(),
        ),
        isExpanded: true,
        hint: Text('Select an option'),
        items: _items.map((item) {
          return DropdownItem<String>(
            value: item,
            child: Semantics(label: item, child: Text(item)),
          );
        }).toList(),
        valueListenable: _selectedItemNotifier,

        onChanged: (value) {
          _selectedItemNotifier.value = value;

          setState(() {
            _selectedItem = value;
          });
        },
      ),
    );
  }
}
