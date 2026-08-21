/// Extension تبدیل اعداد انگلیسی به فارسی روی String
extension FarsiNumberExtension on String {
  /// تبدیل اعداد انگلیسی به فارسی با روش بهینه
  String get farsiNumber {
    const Map<String, String> conversionMap = {
      '0': '۰',
      '1': '۱',
      '2': '۲',
      '3': '۳',
      '4': '۴',
      '5': '۵',
      '6': '۶',
      '7': '۷',
      '8': '۸',
      '9': '۹',
    };

    final buffer = StringBuffer();
    for (final char in split('')) {
      buffer.write(conversionMap[char] ?? char);
    }
    return buffer.toString();
  }

  /// تبدیل اعداد فارسی به انگلیسی (مفید برای parsing)
  String get englishNumber {
    const Map<String, String> conversionMap = {
      '۰': '0',
      '۱': '1',
      '۲': '2',
      '۳': '3',
      '۴': '4',
      '۵': '5',
      '۶': '6',
      '۷': '7',
      '۸': '8',
      '۹': '9',
    };

    final buffer = StringBuffer();
    for (final char in split('')) {
      buffer.write(conversionMap[char] ?? char);
    }
    return buffer.toString();
  }

  /// جداکننده هزارگان با نمایش فارسی
  /// مثال: "1000000" -> "۱٬۰۰۰٬۰۰۰"
  String get withThousandsSeparator {
    final englishNum = englishNumber;
    final parts = englishNum.split('.');
    final intPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) {
        buffer.write('٬'); // کامای فارسی
      }
      buffer.write(intPart[i]);
    }
    return (buffer.toString() + decimalPart).farsiNumber;
  }
}

/// Extension برای اعداد صحیح (int)
extension FarsiIntExtension on int {
  /// تبدیل به رشته فارسی
  String get farsiNumber => toString().farsiNumber;

  /// تبدیل به رشته فارسی با جداکننده هزارگان
  String get withThousandsSeparator => toString().withThousandsSeparator;
}

/// Extension برای اعداد اعشاری (double)
extension FarsiDoubleExtension on double {
  /// تبدیل به رشته فارسی با دو رقم اعشار
  String get farsiNumber => toStringAsFixed(2).farsiNumber;

  /// تبدیل به رشته فارسی با جداکننده هزارگان و دو رقم اعشار
  String get withThousandsSeparator => toStringAsFixed(2).withThousandsSeparator;
}