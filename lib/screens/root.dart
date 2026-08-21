import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/screens/cart_page.dart';
import 'package:plant_app/screens/favorite_page.dart';
import 'package:plant_app/screens/home_page.dart';
import 'package:plant_app/screens/profile_page.dart';
import 'package:plant_app/screens/scan_page.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _currentIndex = 0;

  /// لیست‌های محلی برای نمایش در صفحات
  List<Plant> _favorites = [];
  List<Plant> _cartPlants = [];

  /// متد به‌روزرسانی لیست‌ها
  /// این متد را می‌توانید از سایر صفحات فراخوانی کنید تا تغییرات اعمال شود
  void _refreshLists() {
    setState(() {
      _favorites = Plant.getFavoritePlants();
      _cartPlants = Plant.getCartPlants();
    });
  }

  @override
  void initState() {
    super.initState();
    // بارگذاری اولیه لیست‌ها
    _favorites = Plant.getFavoritePlants();
    _cartPlants = Plant.getCartPlants();
  }

  /// لیست صفحات
  List<Widget> get _pages => [
    HomePage(onPlantStateChanged: _refreshLists),
    FavoritePage(favoritePlants: _favorites),
    CartPage(addedToCartPlants: _cartPlants),
    const ProfilePage(),
  ];

  /// آیکون‌های bottom navigation
  static const List<IconData> _iconList = [
    Icons.home_outlined,
    Icons.favorite_outline,
    Icons.shopping_cart_outlined,
    Icons.person_outline,
  ];

  /// آیکون‌های فعال bottom navigation
  static const List<IconData> _activeIconList = [
    Icons.home,
    Icons.favorite,
    Icons.shopping_cart,
    Icons.person,
  ];

  /// عنوان‌های AppBar برای هر صفحه
  static const List<String> _appBarTitles = [
    'خانه',
    'علاقه‌مندی‌ها',
    'سبد خرید',
    'پروفایل',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: _buildAppBar(),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  /// ساخت AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0.0,
      toolbarHeight: 80.0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildAppBarIcon(
              icon: Icons.notifications_outlined,
              onTap: () {
                // TODO: پیاده‌سازی صفحه اعلانات
              },
            ),
            Text(
              _appBarTitles[_currentIndex],
              style: const TextStyle(
                color: Constants.blackColor,
                fontFamily: 'Lalezar',
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            _buildAppBarIcon(
              icon: Icons.menu,
              onTap: () {
                // TODO: پیاده‌سازی منوی کناری
              },
            ),
          ],
        ),
      ),
    );
  }

  /// ساخت آیکون‌های AppBar
  Widget _buildAppBarIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(
          icon,
          color: Constants.blackColor,
          size: 28.0,
        ),
      ),
    );
  }

  /// ساخت Floating Action Button
  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          PageTransition(
            child: const ScanPage(),
            type: PageTransitionType.bottomToTop,
          ),
        ).then((_) => _refreshLists());
      },
      backgroundColor: Constants.primaryColor,
      elevation: 4.0,
      child: Image.asset(
        'assets/images/code-scan-two.png',
        height: 28.0,
        width: 28.0,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.qr_code_scanner,
          color: Colors.white,
        ),
      ),
    );
  }

  /// ساخت Bottom Navigation Bar
  Widget _buildBottomNavigationBar() {
    return AnimatedBottomNavigationBar(
      splashColor: Constants.primaryColor.withOpacity(0.3),
      activeColor: Constants.primaryColor,
      inactiveColor: Colors.black.withOpacity(0.4),
      activeIndex: _currentIndex,
      gapLocation: GapLocation.center,
      icons: _iconList,
      notchSmoothness: NotchSmoothness.softEdge,
      leftCornerRadius: 20.0,
      rightCornerRadius: 20.0,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
          _refreshLists();
        });
      },
    );
  }
}