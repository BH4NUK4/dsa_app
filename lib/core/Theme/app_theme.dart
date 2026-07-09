import 'package:flutter/material.dart';

class AppTheme {
  //background
  static const Decoration backgroundImage = BoxDecoration(
    image: DecorationImage(
      image: AssetImage('assets/images/back.png'),
      fit: BoxFit.cover, // Changed to cover so it fills the screen perfectly
      colorFilter: ColorFilter.mode(
        Color.fromARGB(140, 0, 0, 0),
        BlendMode.dstOut,
      ),
    ),
  );

  static final Decoration visualContainer = BoxDecoration(
    color: const Color.fromARGB(255, 37, 49, 36).withValues(alpha: 0.2),
    borderRadius: BorderRadius.circular(16),
    border: Border.all(
      color: AppTheme.visualBorderColor,
      width: 1.5,
      style: BorderStyle.solid,
    ),
  );

  // Text Styles for Data Structures Screens
  static const TextStyle dsTopicStyle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: Color.fromARGB(255, 121, 166, 195),
  );

  static const TextStyle dsTextStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.normal,
    color: Color.fromARGB(202, 255, 255, 255),
    letterSpacing: 0.7,
  );

  static final Decoration dsVisualContainerBlockDecoration = BoxDecoration(
    color: const Color.fromARGB(255, 119, 192, 208).withValues(alpha: 0.3),
    border: Border.all(color: Color.fromARGB(255, 119, 169, 181), width: 1.5),
    borderRadius: BorderRadius.circular(8),
  );

  //content page
  static const Color visualBorderColor = Color.fromARGB(126, 255, 255, 255);
  static const Color visualTextColor = Color.fromARGB(190, 255, 255, 255);

  static const Color visualBorderColorActive = Color.fromARGB(
    255,
    134,
    224,
    122,
  );
  static final Color visualButton1 = const Color.fromARGB(255, 65, 122, 58);
  static const Color visualButton2 = Color.fromARGB(255, 178, 97, 97);
  static const Color visualButton3 = Color.fromARGB(255, 77, 123, 152);
  static const Color visualButton4 = Color.fromARGB(255, 156, 175, 56);
}
