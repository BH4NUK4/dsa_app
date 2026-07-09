// ignore: unused_import
import 'package:dsa_app/core/Theme/app_theme.dart';
import 'package:flutter/material.dart';

class StackVisualizer extends StatefulWidget {
  const StackVisualizer({super.key});

  @override
  State<StackVisualizer> createState() => _StackVisualizerState();
}

class _StackVisualizerState extends State<StackVisualizer> {
  // 1. THE STATE: Stack data structure (Last item in list = Top of stack)
  final List<String> _stack = [
    '10', // Bottom of stack
    '25',
    '8',
    '15', // Top of stack
  ];

  // Controller for user input (No index controller needed for Stacks!)
  final TextEditingController _valueController = TextEditingController();

  // --- LOGIC METHODS ---

  void _pushValue() {
    String value = _valueController.text;

    if (value.isEmpty) return;

    setState(() {
      _stack.add(value);
    });

    _valueController.clear();
  }

  void _popValue() {
    setState(() {
      if (_stack.isNotEmpty) {
        _stack.removeLast();
      }
      if (_stack.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cant pop from empty stack!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    });
  }

  void _peekValue() {
    if (_stack.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cant peek from empty stack!'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    String topValue = _stack.last;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppTheme.visualButton3, // Using Button3 theme for Peek
        content: Text(
          'The top value is $topValue',
          style: const TextStyle(
            color: AppTheme.visualTextColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // --- UI RENDERING ---

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.visualContainer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          Container(
            height: 250,
            width: 180,
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: AppTheme.visualBorderColor, width: 2),
                right: BorderSide(color: AppTheme.visualBorderColor, width: 2),
                bottom: BorderSide(color: AppTheme.visualBorderColor, width: 2),
              ),
            ),
            child: SingleChildScrollView(
              reverse: true,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                // We reverse the list for rendering so the newest item is at the top visually
                children: _stack.asMap().entries.toList().reversed.map((entry) {
                  bool isTop = entry.key == _stack.length - 1;
                  return _buildStackBlock(entry.key, entry.value, isTop);
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 40),
          _buildControlPanel(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStackBlock(int index, String value, bool isTop) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // The actual block (made wider to look like a stack plate)
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
              height: 60,
              decoration: AppTheme.dsVisualContainerBlockDecoration,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: AppTheme.visualTextColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // If it's the top item, add a visual indicator
                  if (isTop)
                    const Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Text(
                        "(Top value)",
                        style: TextStyle(
                          color: AppTheme.visualTextColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return Column(
      children: [
        TextField(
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
              borderSide: BorderSide(color: AppTheme.visualBorderColorActive),
            ),
          ),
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
              onPressed: _pushValue,
              child: const Text(
                'Push',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    AppTheme.visualButton2, // Using Button2 theme for Pop
                foregroundColor: AppTheme.visualTextColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              onPressed: _popValue,
              child: const Text(
                'Pop',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    AppTheme.visualButton3, // Using Button3 theme for Peek
                foregroundColor: AppTheme.visualTextColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              onPressed: _peekValue,
              child: const Text(
                'Peek',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
