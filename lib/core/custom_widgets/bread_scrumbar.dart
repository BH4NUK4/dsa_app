import 'package:flutter/material.dart';

class BreadcrumbBar extends StatelessWidget {
  /// A list of the page names to display in the breadcrumb trail.
  /// Example: ['Home', 'Data Structures', 'Array']
  final List<String> paths;

  const BreadcrumbBar({super.key, required this.paths});

  @override
  Widget build(BuildContext context) {
    return Row(
      // We use mainAxisSize.min so the row only takes up the space it needs
      mainAxisSize: MainAxisSize.min,
      children: paths.asMap().entries.map((entry) {
        int index = entry.key;
        String path = entry.value;
        bool isLast = index == paths.length - 1;

        return Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(4),
              // Disable tapping on the current (last) page
              onTap: isLast
                  ? null
                  : () {
                      // If they click 'Home' (index 0), pop everything until the first screen
                      if (index == 0) {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      } else {
                        // Otherwise, just pop the current screen
                        Navigator.pop(context);
                      }
                    },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 4.0,
                  horizontal: 2.0,
                ),
                child: Text(
                  path,
                  style: TextStyle(
                    // Highlight the active page in your theme's light blue, others in faded white
                    color: isLast
                        ? const Color.fromARGB(255, 96, 128, 102)
                        : const Color.fromARGB(179, 204, 187, 187),
                    fontWeight: isLast ? FontWeight.bold : FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            // Add the chevron arrow if it's not the last item in the list
            if (!isLast)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(
                  Icons.chevron_right,
                  color: Colors.white54,
                  size: 20,
                ),
              ),
          ],
        );
      }).toList(),
    );
  }
}
