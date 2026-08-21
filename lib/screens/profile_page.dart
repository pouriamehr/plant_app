import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/widgets/profile_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 30),
              _buildStatsRow(),
              const SizedBox(height: 30),
              _buildMenuOptions(),
            ],
          ),
        ),
      ),
    );
  }

  /// ساخت هدر پروفایل
  Widget _buildProfileHeader() {
    return Column(
      children: [
        // تصویر پروفایل
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Constants.primaryColor.withOpacity(0.5),
              width: 5.0,
            ),
          ),
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.transparent,
            backgroundImage: const ExactAssetImage('assets/images/profile.jpg'),
            onBackgroundImageError: (_, __) {
              // در صورت خطا، آیکون پیش‌فرض نمایش داده می‌شود
            },
            child: Icon(
              Icons.person,
              size: 80,
              color: Constants.primaryColor.withOpacity(0.3),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // نام کاربر
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'ساناز امینی',
              style: TextStyle(
                color: Constants.blackColor,
                fontSize: 22,
                fontFamily: 'yekanBakh',
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            Image.asset(
              'assets/images/verified.png',
              height: 24,
              width: 24,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.verified,
                color: Colors.blue,
                size: 24,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // ایمیل کاربر
        Text(
          'sanazamini@gmail.com',
          style: TextStyle(
            color: Constants.blackColor.withOpacity(0.6),
            fontSize: 14,
            fontFamily: 'iranSans',
          ),
        ),
        const SizedBox(height: 15),

        // دکمه ویرایش پروفایل
        OutlinedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('صفحه ویرایش پروفایل در حال توسعه است'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          icon: const Icon(Icons.edit, size: 18),
          label: const Text('ویرایش پروفایل'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Constants.primaryColor,
            side: BorderSide(color: Constants.primaryColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
        ),
      ],
    );
  }

  /// ساخت ردیف آمار
  Widget _buildStatsRow() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Constants.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Constants.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            icon: Icons.eco,
            count: '۱۲',
            label: 'گیاه',
          ),
          Container(
            width: 1,
            height: 40,
            color: Constants.primaryColor.withOpacity(0.3),
          ),
          _buildStatItem(
            icon: Icons.favorite,
            count: '۸',
            label: 'علاقه‌مندی',
          ),
          Container(
            width: 1,
            height: 40,
            color: Constants.primaryColor.withOpacity(0.3),
          ),
          _buildStatItem(
            icon: Icons.shopping_cart,
            count: '۳',
            label: 'سفارش',
          ),
        ],
      ),
    );
  }

  /// ساخت آیتم آمار
  Widget _buildStatItem({
    required IconData icon,
    required String count,
    required String label,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: Constants.primaryColor,
          size: 32,
        ),
        const SizedBox(height: 8),
        Text(
          count,
          style: TextStyle(
            color: Constants.blackColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'iranSans',
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Constants.blackColor.withOpacity(0.6),
            fontSize: 12,
            fontFamily: 'iranSans',
          ),
        ),
      ],
    );
  }

  /// ساخت گزینه‌های منو
  Widget _buildMenuOptions() {
    return Column(
      children: [
        _buildMenuTile(
          icon: Icons.person_outline,
          title: 'پروفایل من',
          subtitle: 'مشاهده و ویرایش اطلاعات شخصی',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('صفحه پروفایل من در حال توسعه است'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
        _buildMenuTile(
          icon: Icons.settings_outlined,
          title: 'تنظیمات',
          subtitle: 'تنظیمات اپلیکیشن و حساب کاربری',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('صفحه تنظیمات در حال توسعه است'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
        _buildMenuTile(
          icon: Icons.notifications_outlined,
          title: 'اطلاع‌رسانی‌ها',
          subtitle: 'مدیریت اعلان‌ها و پیام‌ها',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('صفحه اطلاع‌رسانی‌ها در حال توسعه است'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
        _buildMenuTile(
          icon: Icons.share_outlined,
          title: 'شبکه‌های اجتماعی',
          subtitle: 'اتصال به شبکه‌های اجتماعی',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('صفحه شبکه‌های اجتماعی در حال توسعه است'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
        const SizedBox(height: 10),
        _buildMenuTile(
          icon: Icons.logout,
          title: 'خروج از حساب کاربری',
          subtitle: 'خروج از حساب و بازگشت به صفحه ورود',
          isDestructive: true,
          onTap: _showLogoutDialog,
        ),
      ],
    );
  }

  /// ساخت یک گزینه منو
  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withOpacity(0.1)
              : Constants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : Constants.primaryColor,
          size: 24,
        ),
      ),
      title: Text(
        title,
        textDirection: TextDirection.rtl,
        style: TextStyle(
          color: isDestructive ? Colors.red : Constants.blackColor,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'iranSans',
        ),
      ),
      subtitle: Text(
        subtitle,
        textDirection: TextDirection.rtl,
        style: TextStyle(
          color: Constants.blackColor.withOpacity(0.6),
          fontSize: 12,
          fontFamily: 'iranSans',
        ),
      ),
      trailing: Icon(
        Icons.chevron_left,
        color: isDestructive ? Colors.red : Constants.blackColor.withOpacity(0.4),
      ),
      onTap: onTap,
    );
  }

  /// نمایش Dialog تأیید خروج
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('خروج از حساب کاربری'),
          content: const Text(
            'آیا مطمئن هستید که می‌خواهید از حساب کاربری خود خارج شوید؟',
            textDirection: TextDirection.rtl,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('انصراف'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _performLogout();
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('خروج'),
            ),
          ],
        );
      },
    );
  }

  /// انجام عملیات خروج
  void _performLogout() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('با موفقیت خارج شدید'),
        backgroundColor: Constants.primaryColor,
      ),
    );
    // در اینجا می‌توانید به صفحه ورود برگردید
    // Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }
}