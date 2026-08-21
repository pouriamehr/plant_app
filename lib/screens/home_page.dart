import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/widgets/extensions.dart';
import 'package:plant_app/widgets/plant_widget.dart';
import 'package:plant_app/screens/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.onPlantStateChanged,
  });

  /// Callback برای اطلاع به RootPage از تغییر وضعیت گیاهان
  final VoidCallback? onPlantStateChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedCategoryIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  /// لیست دسته‌بندی‌ها
  static const List<String> _plantTypes = [
    'همه',
    'پیشنهادی',
    'آپارتمانی',
    'محل‌کار',
    'باغچه‌ایی',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {}); // بازسازی UI هنگام تغییر جستجو
  }

  /// تغییر وضعیت علاقه‌مندی با استفاده از copyWith
  void _toggleFavorite(Plant plant) {
    final index = Plant.plantList.indexOf(plant);
    if (index != -1) {
      setState(() {
        Plant.plantList[index] = plant.copyWith(
          isFavorite: !plant.isFavorite,
        );
      });
      widget.onPlantStateChanged?.call();
    }
  }

  /// فیلتر کردن گیاهان بر اساس دسته‌بندی و جستجو
  List<Plant> _getFilteredPlants() {
    final query = _searchController.text.trim();
    final category = _plantTypes[_selectedCategoryIndex];

    return Plant.plantList.where((plant) {
      // فیلتر دسته‌بندی
      final matchesCategory = category == 'همه' || plant.category == category;

      // فیلتر جستجو
      final matchesSearch = query.isEmpty ||
          plant.plantName.contains(query) ||
          plant.category.contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredPlants = _getFilteredPlants();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(),
              const SizedBox(height: 15),
              _buildCategoryFilter(),
              const SizedBox(height: 20),
              _buildHorizontalPlantList(filteredPlants),
              const SizedBox(height: 20),
              _buildNewPlantsSection(filteredPlants),
            ],
          ),
        ),
      ),
    );
  }

  /// ساخت نوار جستجو
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
        decoration: BoxDecoration(
          color: Constants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: Constants.blackColor.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'جستجو...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsetsDirectional.only(start: 5),
                ),
                style: const TextStyle(
                  fontFamily: 'iranSans',
                  fontSize: 14,
                ),
              ),
            ),
            if (_searchController.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _searchController.clear();
                },
                child: Icon(
                  Icons.close,
                  color: Constants.blackColor.withOpacity(0.6),
                ),
              )
            else
              Icon(
                Icons.mic,
                color: Constants.blackColor.withOpacity(0.6),
              ),
          ],
        ),
      ),
    );
  }

  /// ساخت فیلترهای دسته‌بندی
  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _plantTypes.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final isSelected = index == _selectedCategoryIndex;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategoryIndex = index),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? Constants.primaryColor : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                '|  ${_plantTypes[index]}  |',
                style: TextStyle(
                  fontFamily: 'iranSans',
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w300,
                  color: isSelected ? Constants.primaryColor : Constants.blackColor,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// ساخت لیست افقی گیاهان
  Widget _buildHorizontalPlantList(List<Plant> plants) {
    if (plants.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'گیاهی یافت نشد',
            style: TextStyle(
              fontFamily: 'iranSans',
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 300,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: plants.length,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final plant = plants[index];
          return _buildPlantCard(plant);
        },
      ),
    );
  }

  /// ساخت کارت گیاه
  Widget _buildPlantCard(Plant plant) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageTransition(
            child: DetailPage(plantId: plant.plantId),
            type: PageTransitionType.topToBottom,
          ),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Constants.primaryColor.withOpacity(0.8),
        ),
        child: Stack(
          children: [
            // تصویر گیاه
            Positioned(
              left: 40,
              right: 40,
              top: 40,
              bottom: 40,
              child: Image.asset(
                plant.imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.eco,
                  size: 60,
                  color: Colors.white54,
                ),
              ),
            ),
            // گرادیان تیره برای خوانایی متن
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
            ),
            // نام و قیمت گیاه
            Positioned(
              bottom: 15,
              left: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  r'$' + plant.price.toString().farsiNumber,
                  style: const TextStyle(
                    color: Constants.primaryColor,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 15,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    plant.category,
                    style: const TextStyle(
                      fontFamily: 'yekanBakh',
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    plant.plantName,
                    style: const TextStyle(
                      fontFamily: 'yekanBakh',
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // دکمه علاقه‌مندی
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: IconButton(
                  onPressed: () => _toggleFavorite(plant),
                  icon: Icon(
                    plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: plant.isFavorite ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ساخت بخش گیاهان جدید
  Widget _buildNewPlantsSection(List<Plant> plants) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Text(
            'گیاهان جدید',
            style: TextStyle(
              fontFamily: 'lalezar',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 300,
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: plants.length,
            itemBuilder: (context, index) {
              return NewPlantWidget(
                plantList: plants,
                index: index,
                onToggleFavorite: () => _toggleFavorite(plants[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}