// ignore_for_file: avoid_print

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DSA Showcaser',
      debugShowCheckedModeBanner: false,
      // 1. Centralized Theme Setup
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepPurpleAccent,
        fontFamily: 'Roboto', // You can change this later
        appBarTheme: const AppBarTheme(
          backgroundColor:
              Colors.transparent, // Makes app bar blend with background
          elevation: 0,
        ),
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          // Using a subtle, dark tech-themed background
          image: AssetImage('assets/images/back.png'),
          fit: BoxFit.fitHeight,
          // This filter darkens the image slightly so your text remains readable
          colorFilter: ColorFilter.mode(
            Color.fromARGB(140, 0, 0, 0),
            BlendMode.darken,
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            'DSA-SHOWCASER',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Color.fromARGB(255, 186, 237, 179),
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.black.withValues(alpha: 1.0),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              const Text(
                "WELCOME to \nDSA-SHOWCASER !!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 80, 199, 64),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const Text(
                "Let's explore the world of Data Structures and Algorithms with interactive examples.",
                style: TextStyle(
                  fontSize: 18,
                  color: Color.fromARGB(255, 120, 162, 178),
                ),
              ),
              const SizedBox(height: 70), // Space before the buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      print("Navigating to Data Structures...");
                    },
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/ds.jpg'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Data',
                            style: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            'Structures',
                            style: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),
                  InkWell(
                    onTap: () {
                      print("Navigating to Algorithms...");
                    },
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/algorithm.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Algorithms',
                          style: TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // A reusable widget to keep your code DRY (Don't Repeat Yourself)
}
