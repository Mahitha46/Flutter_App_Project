import 'package:flutter/material.dart';

void main() {
  runApp(const ConversionApp());
}

/// Root widget of the application
class ConversionApp extends StatelessWidget {
  const ConversionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metric & Imperial Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConverterScreen(),
    );
  }
}

/// Main screen where conversion happens
class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _valueController = TextEditingController();

  String _conversionType = 'Distance';
  String _fromUnit = 'Miles';
  String _toUnit = 'Kilometers';

  double _result = 0.0;

  /// Performs the conversion logic
  void _convert() {
    final double input = double.tryParse(_valueController.text) ?? 0.0;

    setState(() {
      if (_fromUnit == 'Miles' && _toUnit == 'Kilometers') {
        _result = input * 1.60934;
      } else if (_fromUnit == 'Kilometers' && _toUnit == 'Miles') {
        _result = input / 1.60934;
      } else if (_fromUnit == 'Kilograms' && _toUnit == 'Pounds') {
        _result = input * 2.20462;
      } else if (_fromUnit == 'Pounds' && _toUnit == 'Kilograms') {
        _result = input / 2.20462;
      }
    });
  }

  /// Updates unit selections based on conversion type
  void _updateUnits(String type) {
    setState(() {
      _conversionType = type;
      if (type == 'Distance') {
        _fromUnit = 'Miles';
        _toUnit = 'Kilometers';
      } else {
        _fromUnit = 'Kilograms';
        _toUnit = 'Pounds';
      }
      _result = 0.0;
      _valueController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// Conversion type selector
            DropdownButton<String>(
              value: _conversionType,
              items: const [
                DropdownMenuItem(value: 'Distance', child: Text('Distance')),
                DropdownMenuItem(value: 'Weight', child: Text('Weight')),
              ],
              onChanged: (value) => _updateUnits(value!),
            ),

            const SizedBox(height: 12),

            /// Input field
            TextField(
              controller: _valueController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter value',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            /// Unit selection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<String>(
                  value: _fromUnit,
                  items: _conversionType == 'Distance'
                      ? const [
                          DropdownMenuItem(
                              value: 'Miles', child: Text('Miles')),
                          DropdownMenuItem(
                              value: 'Kilometers',
                              child: Text('Kilometers')),
                        ]
                      : const [
                          DropdownMenuItem(
                              value: 'Kilograms',
                              child: Text('Kilograms')),
                          DropdownMenuItem(
                              value: 'Pounds', child: Text('Pounds')),
                        ],
                  onChanged: (value) =>
                      setState(() => _fromUnit = value!),
                ),
                const Icon(Icons.swap_horiz),
                DropdownButton<String>(
                  value: _toUnit,
                  items: _conversionType == 'Distance'
                      ? const [
                          DropdownMenuItem(
                              value: 'Kilometers',
                              child: Text('Kilometers')),
                          DropdownMenuItem(
                              value: 'Miles', child: Text('Miles')),
                        ]
                      : const [
                          DropdownMenuItem(
                              value: 'Pounds', child: Text('Pounds')),
                          DropdownMenuItem(
                              value: 'Kilograms',
                              child: Text('Kilograms')),
                        ],
                  onChanged: (value) => setState(() => _toUnit = value!),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Convert button
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convert'),
            ),

            const SizedBox(height: 20),

            /// Output
            Text(
              'Result: ${_result.toStringAsFixed(2)} $_toUnit',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
