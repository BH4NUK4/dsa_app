// ignore_for_file: avoid_print

import 'package:dsa_app/core/custom_widgets/bread_scrumbar.dart';
import 'package:dsa_app/core/custom_widgets/my_appbar.dart';
import 'package:dsa_app/features/algorithms/bubble_sort.dart';
import 'package:flutter/material.dart';

class AlMenu extends StatelessWidget {
  const AlMenu({super.key});

  final Map<String, Widget> _dsRoutes = const {
    'Bubble Sort': BubbleSortScreen(),
  };
  List<String> get dsTopics => _dsRoutes.keys.toList();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/back.png'),
          fit:
              BoxFit.cover, // Changed to cover so it fills the screen perfectly
          colorFilter: ColorFilter.mode(
            Color.fromARGB(140, 0, 0, 0),
            BlendMode.darken,
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const CustomAppBar(), // Reusing the same AppBar for consistency
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const BreadcrumbBar(paths: ['Home', 'Algorithms']),
              const SizedBox(height: 30),
              const Text(
                "Algorithms :",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 212, 115, 115),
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
        Widget? route = _dsRoutes[title];
        if (route != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => route),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('No route defined for $title')),
          );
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
              165,
              91,
              91,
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
