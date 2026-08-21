import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/screens/root.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 10,
      width: isActive ? 20 : 8,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: Constants.primaryColor,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  List<Widget> _buildIndicator() =>
      List.generate(3, (i) => _indicator(i == currentIndex));

  void _goToNextPage() {
    if (currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      _navigateToRoot();
    }
  }

  void _navigateToRoot() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const RootPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 20, right: 30),
            child: InkWell(
              onTap: _navigateToRoot, // دکمه رد کردن فعال شد
              child: Text(
                'رد کردن',
                style: TextStyle(
                  color: Colors.grey,
                  fontFamily: 'lalezar',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (page) => setState(() => currentIndex = page),
            children: [
              _buildPage(
                'assets/images/plant-one.png',
                Constants.titleOne,
                Constants.descriptionOne,
              ),
              _buildPage(
                'assets/images/plant-two.png',
                Constants.titleTwo,
                Constants.descriptionTwo,
              ),
              _buildPage(
                'assets/images/plant-three.png',
                Constants.titleThree,
                Constants.descriptionThree,
              ),
            ],
          ),
          Positioned(
            bottom: 90,
            left: 40,
            child: Row(children: _buildIndicator()),
          ),
          Positioned(
            bottom: 70,
            right: 40,
            child: Material(
              color: Constants.primaryColor,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: _goToNextPage,
                customBorder: const CircleBorder(),
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Icon(Icons.arrow_forward_ios, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(String image, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 350, child: Image.asset(image)),
          const SizedBox(height: 20),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: 'yekanBakh',
                  fontSize: 25,
                  color: Constants.primaryColor,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Text(description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: 'iranSans',
                  fontSize: 20,
                  color: Colors.grey,
                  fontWeight: FontWeight.w400)),
        ],
      ),
    );
  }
}

