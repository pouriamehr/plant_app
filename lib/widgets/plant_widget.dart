import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/screens/detail_page.dart';
import 'package:plant_app/widgets/extensions.dart';

class NewPlantWidget extends StatelessWidget {
  final List<Plant> plantList;
  final int index;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onPlantStateChanged;

  const NewPlantWidget({
    super.key,
    required this.plantList,
    required this.index,
    this.onToggleFavorite,
    this.onPlantStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    final plant = plantList[index];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageTransition(
            child: DetailPage(
              plantId: plant.plantId,
              onPlantStateChanged: onPlantStateChanged,
            ),
            type: PageTransitionType.rightToLeft,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Constants.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(10),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              // تصویر گیاه
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Constants.primaryColor.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                  ),
                  ClipOval(
                    child: Image.asset(
                      plant.imageUrl,
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.eco,
                        size: 40,
                        color: Constants.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 15),

              // مشخصات گیاه
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      plant.plantName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: 'yekanBakh',
                        color: Constants.blackColor,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      plant.category,
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'yekanBakh',
                        color: Constants.blackColor.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),

              // دکمه علاقه‌مندی
              if (onToggleFavorite != null)
                Container(
                  width: 36,
                  height: 36,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: plant.isFavorite
                        ? Colors.red.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: onToggleFavorite,
                    icon: Icon(
                      plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: plant.isFavorite ? Colors.red : Colors.grey,
                    ),
                  ),
                ),

              // قیمت
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Constants.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      plant.price.toString().farsiNumber,
                      style: const TextStyle(
                        fontFamily: 'iranSans',
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'تومان',
                      style: TextStyle(
                        fontFamily: 'iranSans',
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}