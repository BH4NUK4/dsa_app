// ignore_for_file: unused_import, avoid_print

import 'package:dsa_app/core/Theme/app_theme.dart';
import 'package:dsa_app/core/custom_widgets/bread_scrumbar.dart';
import 'package:dsa_app/core/custom_widgets/my_appbar.dart';
import 'package:dsa_app/features/data_structures/queue.dart';
import 'package:dsa_app/features/data_structures/stack.dart';
import 'package:dsa_app/features/data_structures/array.dart';
import 'package:flutter/material.dart';

class DsMenu extends StatelessWidget {
  const DsMenu({super.key});

  final Map<String, Widget> _dsRoutes = const {
    'Array': ArrayScreen(),
    //'Stack': StackScreen(),
    //'Queue': QueueScreen(),
  };

  List<String> get dsTopics => _dsRoutes.keys.toList();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.backgroundImage,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const CustomAppBar(), // Reusing the same AppBar for consistency
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const BreadcrumbBar(paths: ['Home', 'Data Structures']),
              const SizedBox(height: 30),
              const Text(
                "Data Structures :",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 101, 151, 172),
                ),
              ),
              const SizedBox(height: 40),
              // Expanded allows the GridView to take up the remaining screen space
              Expanded(
                child: GridView.builder(
                  itemCount: dsTopics.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1, // 2 columns for a clean look
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 20,
                    childAspectRatio: 3.5,
                  ),
                  itemBuilder: (context, index) {
                    return _buildGridCard(context, dsTopics[index]);
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Extracted widget for individual cards to keep code clean
  Widget _buildGridCard(BuildContext context, String title) {
    return InkWell(
      onTap: () {
        Widget? destinationPage = _dsRoutes[title];

        if (destinationPage != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destinationPage),
          );
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('No page found for $title')));
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withValues(
            alpha: 0.5,
          ), // Semi-transparent glass effect
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color.fromARGB(
              255,
              100,
              171,
              187,
            ).withValues(alpha: 0.5),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color.fromARGB(255, 225, 202, 202),
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
