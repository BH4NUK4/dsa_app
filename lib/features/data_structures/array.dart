import 'package:dsa_app/core/custom_widgets/bread_scrumbar.dart';
import 'package:flutter/material.dart';

import 'package:dsa_app/core/Theme/app_theme.dart';
import 'package:dsa_app/core/custom_widgets/my_appbar.dart';
import 'package:dsa_app/features/data_structures/visualizers/array_visualizer.dart';

class ArrayScreen extends StatelessWidget {
  const ArrayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.backgroundImage,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const CustomAppBar(), // Reusing the same AppBar for consistency
        body: Padding(
          padding: EdgeInsets.all(20.0),
          child: SafeArea(
            child: ScrollConfiguration(
              behavior: ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    BreadcrumbBar(paths: ['Home', 'Data Structures', 'Array']),
                    SizedBox(height: 20),
                    Text('Arrays : ', style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    Text(
                      'An array is a linear data structure that stores a fixed-size collection of elements of the same data type in contiguous memory locations. Each element is identified by a unique index, starting from 0, allowing direct and efficient access to any element. Arrays provide fast random access and are one of the most fundamental data structures, serving as the building block for many advanced data structures and algorithms.', //what are arrays , things must mention , characteristics of arrays, how they work...
                      style: AppTheme.dsTextStyle,
                    ),
                    SizedBox(height: 50),
                    Text(
                      "Array Visualizer :", //introduction to arrays , speciality,things must mention
                      style: AppTheme.dsTopicStyle,
                    ),
                    SizedBox(height: 20),
                    ArrayVisualizer(),
                    SizedBox(height: 50),
                    Text("Big O Notation :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• ACCESS— O(1) : \nBecause memory is continuous, the computer can directly calculate the address of any element using its index.\n\n"
                      "• INSERT/DELETE at the End— O(1): \nAppending an element is efficient, provided there is available capacity.\n\n"
                      "• INSERT/DELETE at the Middle/Start— O(N) : \nElements must be shifted to maintain contiguous memory.\n\n"
                      "• SEARCH— O(N) : \nIf the index is unknown, each element must be checked until the target is found.",
                      style: AppTheme.dsTextStyle,
                    ),
                    SizedBox(height: 50),
                    Text("Here are some uses :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• Digital Screens & Images :\n"
                      "  Every digital image is stored as a two-dimensional array of pixels. Each pixel holds color information (such as RGB values), allowing computers to display, edit, and render images accurately.\n\n"
                      "• Spreadsheets :\n"
                      "  Spreadsheet applications organize data into rows and columns, which are internally managed using array-like structures. This enables quick access to any cell using its row and column indices.\n\n"
                      "• Game Development :\n"
                      "  Arrays are used to represent game maps, tile grids, player inventories, and object collections. Each element in the array corresponds to a specific position or game object, making updates and rendering efficient.\n\n"
                      "• Media Buffering :\n"
                      "  Audio and video players temporarily store incoming data in arrays called buffers. As one portion of the buffer is played, new data is loaded into it, ensuring smooth playback without interruptions.\n\n"
                      "• AI & ML :\n"
                      "  Machine learning models use arrays to store datasets, feature values, images, and neural network parameters. Operations on these arrays enable training, prediction, and data analysis.\n\n"
                      "• Mathematical Computations :\n"
                      "  Arrays are used to represent vectors, matrices, and multidimensional data. Scientific computing, computer graphics, simulations, and engineering applications rely on array operations for efficient calculations.",
                      style: AppTheme.dsTextStyle,
                    ),
                    const SizedBox(height: 50),
                    Text("Don't Use When :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• You need to constantly add or remove items from the beginning or middle: Remember the locker analogy. If you force someone into locker #1, everyone else has to move their stuff to the next locker. If your app requires constant shifting (like a real-time feed of stock market trades where the newest item is always at the top), arrays will heavily slow down your software.\n\n"
                      "• You don't know how much data you'll have: Standard arrays have a fixed size. If you declare an array to hold 100 items, and you need to add a 101st, the computer has to find a brand new, larger block of memory, copy all 100 original items over to it, and then add the new one. This is expensive for performance. (Note: Dynamic arrays like lists in Dart handle this behind the scenes, but the performance cost still exists!)",
                      style: AppTheme.dsTextStyle,
                    ),
                    SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
