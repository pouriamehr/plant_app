import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/widgets/extensions.dart';

class DetailPage extends StatefulWidget {
  final int plantId;
  final VoidCallback? onPlantStateChanged;

  const DetailPage({
    super.key,
    required this.plantId,
    this.onPlantStateChanged,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage>
    with SingleTickerProviderStateMixin {
  late Plant _plant;

  late AnimationController _heartAnimationController;
  late Animation<double> _heartAnimation;

  @override
  void initState() {
    super.initState();
    _plant = Plant.plantList.firstWhere(
          (p) => p.plantId == widget.plantId,
      orElse: () => Plant.plantList.first,
    );

    _heartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _heartAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _heartAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _heartAnimationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _heartAnimationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _heartAnimationController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    final index = Plant.plantList.indexOf(_plant);
    if (index != -1) {
      setState(() {
        Plant.plantList[index] = _plant.copyWith(
          isFavorite: !_plant.isFavorite,
        );
        _plant = Plant.plantList[index];
      });
      widget.onPlantStateChanged?.call();
      _heartAnimationController.forward(from: 0.0);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _plant.isFavorite
                ? '${_plant.plantName} به علاقه‌مندی‌ها اضافه شد ❤️'
                : '${_plant.plantName} از علاقه‌مندی‌ها حذف شد',
          ),
          duration: const Duration(seconds: 2),
          backgroundColor: _plant.isFavorite
              ? Constants.primaryColor
              : Colors.grey.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _toggleCart() {
    final index = Plant.plantList.indexOf(_plant);
    if (index != -1) {
      setState(() {
        Plant.plantList[index] = _plant.copyWith(
          isSelected: !_plant.isSelected,
        );
        _plant = Plant.plantList[index];
      });
      widget.onPlantStateChanged?.call();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _plant.isSelected
                ? '${_plant.plantName} به سبد خرید اضافه شد'
                : '${_plant.plantName} از سبد خرید حذف شد',
          ),
          duration: const Duration(seconds: 2),
          backgroundColor: _plant.isSelected
              ? Constants.primaryColor
              : Colors.grey.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _closePage() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // محتوای قابل اسکرول
          SingleChildScrollView(
            child: Column(
              children: [
                _buildTopSection(),
                _buildBottomSection(),
              ],
            ),
          ),

          // دکمه‌های بالا
          _buildTopAppBar(),

          // دکمه‌های پایین
          _buildBottomAction(),
        ],
      ),
    );
  }

  /// ⭐ بخش بالایی - اصلاح‌شده با Column برای رفع هم‌پوشانی
  Widget _buildTopSection() {
    final double topPadding = MediaQuery.of(context).padding.top;
    final Size size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Constants.primaryColor.withOpacity(0.15),
            Colors.white,
          ],
        ),
      ),
      child: Column(
        children: [
          // فضای خالی برای دکمه‌های شناور بالا
          SizedBox(height: topPadding + 70),

          // تصویر گیاه - بدون هم‌پوشانی
          SizedBox(
            height: size.height * 0.28,
            child: Image.asset(
              _plant.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(
                Icons.eco,
                size: 100,
                color: Constants.primaryColor.withOpacity(0.3),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // کارت‌های ویژگی - زیر تصویر و بدون هم‌پوشانی
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _PlantFeature(
                    title: 'اندازه',
                    plantFeature: _plant.size,
                    icon: Icons.straighten,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PlantFeature(
                    title: 'رطوبت',
                    plantFeature: '${_plant.humidity.toString().farsiNumber}%',
                    icon: Icons.water_drop,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _PlantFeature(
                    title: 'دما',
                    plantFeature: _plant.temperature,
                    icon: Icons.thermostat,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 10, 25, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, size: 24, color: Colors.amber),
                      const SizedBox(width: 5),
                      Text(
                        _plant.rating.toString().farsiNumber,
                        style: const TextStyle(
                          fontFamily: 'iranSans',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${_plant.price.toString().farsiNumber} تومان',
                    style: const TextStyle(
                      fontFamily: 'iranSans',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Constants.primaryColor,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _plant.plantName,
                    style: const TextStyle(
                      fontFamily: 'iranSans',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Constants.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _plant.category,
                    style: TextStyle(
                      fontFamily: 'iranSans',
                      fontSize: 14,
                      color: Constants.blackColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 25),
          Align(
            alignment: Alignment.centerRight,
            child: const Text(
              'درباره گیاه',
              style: TextStyle(
                fontFamily: 'iranSans',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Constants.blackColor,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _plant.description,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontFamily: 'iranSans',
              fontSize: 15,
              color: Constants.blackColor.withOpacity(0.75),
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 15,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _closePage,
              borderRadius: BorderRadius.circular(50),
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.close,
                  color: Constants.primaryColor,
                  size: 26,
                ),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _toggleFavorite,
              borderRadius: BorderRadius.circular(50),
              child: ScaleTransition(
                scale: _heartAnimation,
                child: Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    _plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _plant.isFavorite
                        ? Colors.red
                        : Constants.primaryColor,
                    size: 26,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAction() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          MediaQuery.of(context).padding.bottom + 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: Constants.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Constants.primaryColor.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: Constants.primaryColor,
                      size: 26,
                    ),
                  ),
                  if (Plant.getCartPlants().isNotEmpty)
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          Plant.getCartPlants().length.toString().farsiNumber,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: ElevatedButton(
                onPressed: _toggleCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _plant.isSelected
                      ? Colors.orange
                      : Constants.primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _plant.isSelected
                          ? Icons.check_circle
                          : Icons.add_shopping_cart,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _plant.isSelected
                          ? 'در سبد خرید'
                          : 'افزودن به سبد خرید',
                      style: const TextStyle(
                        fontFamily: 'iranSans',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlantFeature extends StatelessWidget {
  final String title;
  final String plantFeature;
  final IconData icon;

  const _PlantFeature({
    required this.title,
    required this.plantFeature,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Constants.primaryColor, size: 26),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              color: Constants.blackColor.withOpacity(0.6),
              fontSize: 12,
              fontFamily: 'iranSans',
            ),
          ),
          const SizedBox(height: 2),
          Text(
            plantFeature,
            style: const TextStyle(
              color: Constants.primaryColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              fontFamily: 'iranSans',
            ),
          ),
        ],
      ),
    );
  }
}