import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/screens/camera_page.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Constants.primaryColor.withOpacity(0.1),
                Colors.white,
              ],
            ),
          ),
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: _buildContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ساخت AppBar
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // دکمه بازگشت
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Constants.primaryColor.withOpacity(0.15),
              ),
              child: const Icon(
                Icons.close,
                color: Constants.primaryColor,
              ),
            ),
          ),

          // عنوان صفحه
          const Text(
            'اسکن گیاه',
            style: TextStyle(
              color: Constants.blackColor,
              fontFamily: 'iranSans',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          // دکمه اشتراک‌گذاری
          GestureDetector(
            onTap: _shareScanPage,
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Constants.primaryColor.withOpacity(0.15),
              ),
              child: const Icon(
                Icons.share_outlined,
                color: Constants.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ساخت محتوای اصلی
  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // آیکون اصلی اسکن
          GestureDetector(
            onTap: _navigateToCamera,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Constants.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Constants.primaryColor.withOpacity(0.3),
                  width: 3,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // دایره متحرک داخلی
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Constants.primaryColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                  ),
                  // آیکون اصلی
                  Image.asset(
                    'assets/images/code-scan.png',
                    height: 120,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.qr_code_scanner,
                      size: 80,
                      color: Constants.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          // عنوان
          Text(
            'اسکن کد QR گیاه',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: Constants.blackColor,
              fontFamily: 'yekanBakh',
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // توضیحات
          Text(
            'با اسکن کد QR روی گلدان، اطلاعات کامل گیاه را مشاهده کنید و آن را به مجموعه خود اضافه نمایید',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Constants.blackColor.withOpacity(0.6),
              fontFamily: 'iranSans',
              fontSize: 15,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 50),

          // دکمه شروع اسکن
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              onPressed: _navigateToCamera,
              icon: const Icon(Icons.camera_alt, size: 24),
              label: const Text(
                'شروع اسکن',
                style: TextStyle(
                  fontFamily: 'iranSans',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Constants.primaryColor,
                foregroundColor: Colors.white,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // گزینه‌های جایگزین
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAlternativeOption(
                icon: Icons.photo_library_outlined,
                label: 'انتخاب از گالری',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('این قابلیت در نسخه‌های آینده اضافه خواهد شد'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
              const SizedBox(width: 30),
              _buildAlternativeOption(
                icon: Icons.search,
                label: 'جستجوی دستی',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('این قابلیت در نسخه‌های آینده اضافه خواهد شد'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ساخت گزینه جایگزین
  Widget _buildAlternativeOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Constants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Constants.primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: Constants.blackColor.withOpacity(0.7),
              fontFamily: 'iranSans',
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  /// ناوبری به صفحه دوربین
  void _navigateToCamera() {
    Navigator.push(
      context,
      PageTransition(
        child: const CameraPage(),
        type: PageTransitionType.fade,
      ),
    );
  }

  /// اشتراک‌گذاری صفحه اسکن
  void _shareScanPage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('لینک اسکن کپی شد'),
        duration: Duration(seconds: 2),
        backgroundColor: Constants.primaryColor,
      ),
    );
    // در اینجا می‌توانید از پکیج share_plus استفاده کنید
  }
}