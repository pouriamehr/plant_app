import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/widgets/plant_widget.dart';

class FavoritePage extends StatefulWidget {
  final List<Plant> favoritePlants;
  final VoidCallback? onPlantStateChanged;

  const FavoritePage({
    super.key,
    required this.favoritePlants,
    this.onPlantStateChanged,
  });

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  /// ⭐ خواندن لیست همیشه به‌روز از مدل
  List<Plant> get _favorites => Plant.getFavoritePlants();

  /// جستجو بر اساس plantId (نه بر اساس مرجع شیء)
  int _indexOf(Plant plant) =>
      Plant.plantList.indexWhere((p) => p.plantId == plant.plantId);

  /// حذف از علاقه‌مندی‌ها + به‌روزرسانی tree در همان فریم
  void _removeFromFavorites(Plant plant) {
    final index = _indexOf(plant);
    if (index == -1) return;

    setState(() {
      Plant.plantList[index] = plant.copyWith(isFavorite: false);
    });

    widget.onPlantStateChanged?.call();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${plant.plantName} از علاقه‌مندی‌ها حذف شد'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.grey.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// تأیید حذف
  Future<bool> _confirmRemove(Plant plant) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('حذف از علاقه‌مندی‌ها'),
          content: Text(
            'آیا مطمئن هستید که می‌خواهید ${plant.plantName} را حذف کنید؟',
            textDirection: TextDirection.rtl,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('انصراف'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // ⭐ خواندن مستقیم از مدل در هر build
    final favorites = _favorites;

    return Scaffold(
      body: favorites.isEmpty ? _buildEmptyState() : _buildList(favorites),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 120,
            color: Constants.primaryColor.withOpacity(0.3),
          ),
          const SizedBox(height: 20),
          const Text(
            'لیست علاقه‌مندی‌ها خالی است',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: Constants.blackColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'iranSans',
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'گیاهان مورد علاقه خود را با کلیک روی آیکون قلب اضافه کنید',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Constants.blackColor.withOpacity(0.6),
                fontSize: 14,
                fontFamily: 'iranSans',
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<Plant> favorites) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'علاقه‌مندی‌های شما',
                  style: TextStyle(
                    color: Constants.blackColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'iranSans',
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Constants.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${favorites.length.toString()} گیاه',
                    style: TextStyle(
                      color: Constants.primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'iranSans',
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final plant = favorites[index];
                return Dismissible(
                  key: ValueKey(plant.plantId),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  confirmDismiss: (_) => _confirmRemove(plant),
                  // ⭐ حذف هم‌زمان از مدل و tree
                  onDismissed: (_) => _removeFromFavorites(plant),
                  child: NewPlantWidget(
                    plantList: favorites,
                    index: index,
                    onToggleFavorite: () => _removeFromFavorites(plant),
                    onPlantStateChanged: widget.onPlantStateChanged,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}