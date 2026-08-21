import 'package:flutter/material.dart';

class Constants {
  Constants._();

  /// رنگ اصلی اپلیکیشن
  static const Color primaryColor = Color(0xFF296E48);

  /// رنگ متن‌های ثانویه
  /// اگر می‌خواهید مشکی خالص باشد، از Color(0xFF000000) استفاده کنید.
  static const Color blackColor = Color(0x8A000000);

  /// نام پیشنهادی بهتر برای blackColor
  static const Color secondaryTextColor = blackColor;

  /// رنگ مشکی خالص در صورت نیاز
  static const Color blackTextColor = Color(0xFF000000);

  /// عنوان اپلیکیشن
  static const String appName = 'Plant App';

  /// Onboarding - صفحه اول
  static const String titleOne = 'گیاهان را بهتر از قبل درک کن';
  static const String descriptionOne =
      'درباره نگهداری گل و گیاهان می‌توانی اطلاعات کسب کنی.';

  /// Onboarding - صفحه دوم
  static const String titleTwo = 'با گیاهان جدید آشنا شو';
  static const String descriptionTwo =
      'گل رز مشکی یا گل رز معمولی؟ اینجا می‌توانی پیدایش کنی.';

  /// Onboarding - صفحه سوم
  static const String titleThree = 'با یک گل بهار نمی‌شود؛ گل بکار';
  static const String descriptionThree =
      'هر گلی که نیاز داشته باشید، در این اپلیکیشن پیدا می‌کنید.';
}