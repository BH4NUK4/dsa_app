import 'package:dsa_app/core/custom_widgets/bread_scrumbar.dart';
import 'package:flutter/material.dart';

import 'package:dsa_app/core/Theme/app_theme.dart';
import 'package:dsa_app/core/custom_widgets/my_appbar.dart';
import 'package:dsa_app/features/data_structures/visualizers/stack_visualizer.dart';

class StackScreen extends StatelessWidget {
  const StackScreen({super.key});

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
                    BreadcrumbBar(paths: ['Home', 'Data Structures', 'Stack']),
                    SizedBox(height: 20),
                    Text('Stacks : ', style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    Text(
                      'A Stack is a linear data structure that follows the "Last In, First Out (LIFO)" principle, meaning the last element added is the first one to be removed. All operations are performed at a single end called the top of the stack. The two primary operations are PUSH, which adds an element to the top, and POP, which removes the top element, while PEEK  allows viewing the top element without removing it. Because elements can only be accessed from the top, stack operations are simple and highly efficient. Stacks are widely using within computer science because of their simple design and efficient operations.', //what are stacks , things must mention , characteristics of stacks, how they work...
                      style: AppTheme.dsTextStyle,
                    ),
                    SizedBox(height: 50),
                    Text(
                      "Stack Visualizer :", //introduction to stacks , speciality,things must mention
                      style: AppTheme.dsTopicStyle,
                    ),
                    SizedBox(height: 20),
                    StackVisualizer(),
                    SizedBox(height: 50),
                    Text("Big O Notation :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• PUSH (Insert at Top) — O(1) : \nDropping a new piece of data onto the very top of the stack takes almost zero effort. It is instantaneous.\n\n"
                      "• POP (Delete from Top) — O(1): \nGrabbing the top item off the stack is equally instant. You don't have to shift any other items around.\n\n"
                      "• PEEK (Read Top) — O(1) : \nJust looking at the value of the top item without actually removing it takes no time at all.\n\n"
                      "• SEARCH — O(N) : \nIf you want to find a specific item hidden halfway down the stack, you have to individually remove every single item sitting on top of it first.\n\n",
                      style: AppTheme.dsTextStyle,
                    ),
                    SizedBox(height: 50),
                    Text("Here are some uses :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• The Undo Button (Ctrl + Z):\n"
                      "  Every time you type a word or draw a line in Photoshop, that action is pushed onto a stack. When you hit Undo, the software simply pops the most recent action off the top of the stack and reverses it.\n\n"
                      "• Web Browser Back Button:\n"
                      "  As you click through links on the internet, every page you visit is placed on a stack. When you click the back arrow, the browser pops your current page off, instantly revealing the previous page you were looking at.\n\n"
                      "• Programming Call Stacks:\n"
                      "  When your computer runs software, it uses a stack to remember what it was doing. If Function A needs to run Function B, the computer pauses A, pushes it onto a stack, runs B, and when B finishes, it pops A back off to finish the job.\n\n",
                      style: AppTheme.dsTextStyle,
                    ),
                    const SizedBox(height: 50),
                    Text("Don't Use When :", style: AppTheme.dsTopicStyle),
                    SizedBox(height: 20),
                    const Text(
                      "• You need to access data out of order: If you are building a music playlist where the user might want to jump around and pick random songs, a stack is a terrible choice. To play the 5th song, you would literally have to delete the top 4 songs first!\n\n"
                      "• You need a First Come, First Served system: If you are building software for a printer task list or a restaurant ticket system, a stack would mean the newest customer gets served immediately, while the person sitting at the bottom of the stack waits forever. (You want a Queue for this instead!)",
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
