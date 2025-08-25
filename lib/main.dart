import 'package:flutter/material.dart';

void main() {
  runApp(const ConversionApp());
}

/// Root widget for the app.
/// Holds theme and routes. Keeps things simple for an assignment.


class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Unit Converter',
      debugShowCheckedModeBanner: false,
      home: ConversionHomePage(), // <-- your page
    );
  }
}


/// Home page that contains input, dropdowns, and the convert button.
class ConversionHomePage extends StatefulWidget {
  const ConversionHomePage({super.key});

  @override
  State<ConversionHomePage> createState() => _ConversionHomePageState();
}

class _ConversionHomePageState extends State<ConversionHomePage> {
  // Controller for the numeric input field.
  final TextEditingController _controller = TextEditingController();

  // Current selections for category and units.
  String _selectedCategory = 'Distance';
  String _selectedFromUnit = 'Miles';
  String _selectedToUnit = 'Kilometers';

  // Result string shown to the user.
  String _result = '';

  // Categories and units supported by this simple app.
  // You can add more units later if needed.
  final Map<String, List<String>> units = const {
    'Distance': ['Miles', 'Kilometers'],
    'Weight': ['Pounds', 'Kilograms'],
  };

  /// Converts the entered value from the selected From unit to the To unit.
  /// Shows a validation message if the input is not a valid number.
  void _convert() {
    final value = double.tryParse(_controller.text);
    if (value == null) {
      setState(() {
        _result = 'Please enter a valid number';
      });
      return;
    }

    double convertedValue = value;

    if (_selectedCategory == 'Distance') {
      if (_selectedFromUnit == 'Miles' && _selectedToUnit == 'Kilometers') {
        convertedValue = value * 1.60934;
      } else if (_selectedFromUnit == 'Kilometers' && _selectedToUnit == 'Miles') {
        convertedValue = value / 1.60934;
      }
    } else if (_selectedCategory == 'Weight') {
      if (_selectedFromUnit == 'Pounds' && _selectedToUnit == 'Kilograms') {
        convertedValue = value * 0.453592;
      } else if (_selectedFromUnit == 'Kilograms' && _selectedToUnit == 'Pounds') {
        convertedValue = value / 0.453592;
      }
    }

    setState(() {
      _result =
          '$value $_selectedFromUnit = ${convertedValue.toStringAsFixed(2)} $_selectedToUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // User input
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter value',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // Category dropdown
            DropdownButton<String>(
              value: _selectedCategory,
              items: units.keys
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _selectedCategory = value;
                  // Default From and To units for the selected category
                  _selectedFromUnit = units[_selectedCategory]![0];
                  _selectedToUnit = units[_selectedCategory]![1];
                });
              },
            ),
            const SizedBox(height: 16),

            // From-unit dropdown
            DropdownButton<String>(
              value: _selectedFromUnit,
              items: units[_selectedCategory]!
                  .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _selectedFromUnit = value);
              },
            ),

            // To-unit dropdown
            DropdownButton<String>(
              value: _selectedToUnit,
              items: units[_selectedCategory]!
                  .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() => _selectedToUnit = value);
              },
            ),
            const SizedBox(height: 20),

            // Convert button
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 20),

            // Result
            Text(
              _result,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
