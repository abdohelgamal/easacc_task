// ignore_for_file: prefer_single_quotes
import 'package:flutter/material.dart';

extension StringExtensions on String {
  bool get isValidEmail => RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  ).hasMatch(this);

  bool get isValidUrl => RegExp(
    r'^(https?:\/\/)?' // Optional http:// or https://
    r'((([a-z\d]([a-z\d-]*[a-z\d])*)\.)+[a-z]{2,}|' // Domain name
    r'((\d{1,3}\.){3}\d{1,3}))' // OR IP (v4) address
    r'(\:\d+)?(\/[-a-z\d%_.~+]*)*' // Optional port and path
    r'(\?[;&a-z\d%_.~+=-]*)?' // Optional query string
    r'(\#[-a-z\d_]*)?$', // Optional fragment locator
    caseSensitive: false,
  ).hasMatch(this);

  String? get passwordValidationMessage {
    if (isEmpty) {
      return 'Password is required';
    }
    if (length < 8) {
      return 'Use at least 8 characters';
    }
    if (length > 50) {
      return 'Password must be at most 50 characters';
    }

    if (!RegExp(r"\d+").hasMatch(this)) {
      return 'Consider adding numbers for extra security';
    }
    if (!RegExp(r"[!@#$%^&*?_~\-()]").hasMatch(this)) {
      return 'Add special characters for increased strength';
    }
    if (!RegExp(r"^[^\s]+$").hasMatch(this)) {
      return 'Password should not contain space';
    }
    if (!RegExp(r"[a-z]").hasMatch(this)) {
      return 'Must include lowercase letters';
    }
    if (!RegExp(r"[A-Z]").hasMatch(this)) {
      return 'Must include uppercase letters';
    }
    return null;
  }

  String removeAllHtmlTags() {
    RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);

    return replaceAll(exp, ' ');
  }

  String get initials {
    String nameInitials = '';
    if (contains(' ')) {
      nameInitials = split(
        ' ',
      ).map((e) => e.characters.first.toUpperCase()).take(2).join();
    } else if (contains('.')) {
      nameInitials = split(
        '.',
      ).map((e) => e.characters.first.toUpperCase()).take(2).join();
    } else {
      nameInitials = characters.first.toUpperCase();
    }

    return nameInitials;
  }
}

extension NavExtensions on BuildContext {
  RouteSettings getRouteSettings() => ModalRoute.of(this)!.settings;
}

extension DatetimeExt on DateTime {
  String get formattedDate => '$day/$month/$year';
}

// extension TextDirectionExtension on AppLocalizations {
//   TextDirection get textDirection {
//     switch (localeName) {
//       case 'ar' || 'ku':
//         return TextDirection.rtl;
//       default:
//         return TextDirection.ltr;
//     }
//   }
// }

extension ColorExtenstion on Color {
  int get hex {
    final red = (r * 255.0).round() & 0xff;
    final green = (g * 255.0).round() & 0xff;
    final blue = (b * 255.0).round() & 0xff;
    final alpha = (a * 255.0).round() & 0xff;
    final hex = (alpha << 24) | (red << 16) | (green << 8) | blue;
    return hex;
  }
}

extension ColorAplhaExtenstion on num {
  int get toAlpha => (this * 255.0).round() & 0xff;
}

extension DateAndTimeExtensions on int {
  String get dateAndTimeFormatted {
    if (toString().length == 1) {
      return '0${toString()}';
    } else {
      return toString();
    }
  }
}

extension TimeStringFormattedExtention on Duration {
  DateTime get asDatetime {
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      inHours,
      inMinutes.remainder(60),
    );
  }

  String get asDatetimeFormatted {
    final hours = inHours.toString().padLeft(2, '0');
    final minutes = inMinutes.remainder(60).toString().padLeft(2, '0');

    return '$hours:$minutes';
  }
}

extension ListSeparator on List {
  static List<T> separated<T>(
    int count,
    T Function(int index) generator,
    T Function(int index) separator,
  ) {
    final List<T> result = [];
    for (int i = 0; i < count; i++) {
      result.add(generator(i));
      if (i < count - 1) {
        result.add(separator(i));
      }
    }
    return result;
  }
}
