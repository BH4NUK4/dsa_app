// ignore: unused_import
import 'package:dsa_app/core/Theme/app_theme.dart';
import 'package:flutter/material.dart';

class ArrayVisualizer extends StatefulWidget {
  const ArrayVisualizer({super.key});

  @override
  State<ArrayVisualizer> createState() => _ArrayVisualizerState();
}

class _ArrayVisualizerState extends State<ArrayVisualizer> {
  // 1. THE STATE: This is the actual data structure
  final List<String> _array = [
    '10',
    '25',
    '8',
    '15',
    '30',
    '5',
  ]; // Initial values for demonstration

  // Controllers to capture user input
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _indexController = TextEditingController();

  // --- LOGIC METHODS ---

  void _insertValue() {
    String value = _valueController.text;
    String indexText = _indexController.text;

    if (value.isEmpty) return; // Don't insert empty values

    setState(() {
      if (indexText.isEmpty) {
        // Append to end if no index is provided
        _array.add(value);
      } else {
        // Insert at specific index
        int index = int.tryParse(indexText) ?? 0;
        if (index >= 0 && index <= _array.length) {
          _array.insert(index, value);
        }
      }
    });

    _valueController.clear();
    _indexController.clear();
  }

  void _deleteValue() {
    String indexText = _indexController.text;

    setState(() {
      if (indexText.isEmpty && _array.isNotEmpty) {
        // Delete from end if no index is provided
        _array.removeLast();
      } else {
        // Delete from specific index
        int index = int.tryParse(indexText) ?? -1;
        if (index >= 0 && index < _array.length) {
          _array.removeAt(index);
        }
      }
    });

    _indexController.clear();
  }

  void _updateValue() {
    String value = _valueController.text;
    String indexText = _indexController.text;

    if (value.isEmpty || indexText.isEmpty) return; // Need both value and index

    setState(() {
      int index = int.tryParse(indexText) ?? -1;
      if (index >= 0 && index < _array.length) {
        _array[index] = value;
      }
    });

    _valueController.clear();
    _indexController.clear();
  }

  // --- UI RENDERING ---

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 37, 49, 36).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.visualBorderColor,
          width: 1.5,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: _array.asMap().entries.map((entry) {
                return _buildArrayBlock(entry.key, entry.value);
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),
          _buildControlPanel(),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  //Array memory block builder
  Widget _buildArrayBlock(int index, String value) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "[$index]",
            style: const TextStyle(
              color: AppTheme.visualTextColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 2,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 4),
          // The actual block
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: const Color.fromARGB(
                255,
                119,
                192,
                208,
              ).withValues(alpha: 0.3),
              border: Border.all(
                color: const Color.fromARGB(255, 119, 169, 181),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                value,
                style: const TextStyle(
                  color: AppTheme.visualTextColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable Widget for the user inputs
  Widget _buildControlPanel() {
    return Column(
      children: [
        Row(
          children: [
            // Value Input
            Expanded(
              child: TextField(
                controller: _valueController,
                style: const TextStyle(color: AppTheme.visualTextColor),
                decoration: const InputDecoration(
                  labelText: 'Value',
                  labelStyle: TextStyle(color: AppTheme.visualTextColor),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.visualBorderColor,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.visualBorderColorActive,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Index Input
            Expanded(
              child: TextField(
                controller: _indexController,
                style: const TextStyle(color: AppTheme.visualTextColor),
                decoration: const InputDecoration(
                  labelText: 'Index ',
                  labelStyle: TextStyle(color: AppTheme.visualTextColor),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.visualBorderColor,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppTheme.visualBorderColorActive,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.visualButton1,
                foregroundColor: AppTheme.visualTextColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              onPressed: _insertValue,
              child: const Text(
                'Insert',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.visualButton3,
                foregroundColor: AppTheme.visualTextColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              onPressed: _updateValue,
              child: const Text(
                'Update',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.visualButton2,
                foregroundColor: AppTheme.visualTextColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              onPressed: _deleteValue,
              child: const Text(
                'Delete',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
