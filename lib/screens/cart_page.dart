import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';
import 'package:plant_app/models/plant.dart';
import 'package:plant_app/widgets/extensions.dart';
import 'package:plant_app/widgets/plant_widget.dart';

class CartPage extends StatefulWidget {
  final List<Plant> addedToCartPlants;

  /// Callback برای اطلاع به RootPage از تغییرات
  final VoidCallback? onPlantStateChanged;

  const CartPage({
    super.key,
    required this.addedToCartPlants,
    this.onPlantStateChanged,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  /// ⭐ خواندن لیست به‌روز از مدل برای جلوگیری از خطای Dismissible
  List<Plant> get _cartPlants => Plant.getCartPlants();

  /// جمع جزء
  int get _totalPrice =>
      _cartPlants.fold(0, (sum, plant) => sum + plant.price);

  /// هزینه ارسال (رایگان برای خرید بالای ۱۰۰)
  int get _shippingCost => _totalPrice > 100 ? 0 : 15;

  /// مالیات (۹٪)
  int get _tax => (_totalPrice * 0.09).round();

  /// مبلغ نهایی
  int get _finalPrice => _totalPrice + _shippingCost + _tax;

  /// جستجوی ایندکس بر اساس plantId
  int _indexOf(Plant plant) =>
      Plant.plantList.indexWhere((p) => p.plantId == plant.plantId);

  /// حذف از سبد خرید + به‌روزرسانی tree در همان فریم
  void _removeFromCart(Plant plant) {
    final index = _indexOf(plant);
    if (index == -1) return;

    setState(() {
      Plant.plantList[index] = plant.copyWith(isSelected: false);
    });

    widget.onPlantStateChanged?.call();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${plant.plantName} از سبد خرید حذف شد'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.grey.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// تغییر وضعیت علاقه‌مندی
  void _toggleFavorite(Plant plant) {
    final index = _indexOf(plant);
    if (index == -1) return;

    setState(() {
      Plant.plantList[index] =
          plant.copyWith(isFavorite: !plant.isFavorite);
    });

    widget.onPlantStateChanged?.call();
  }

  /// تأیید قبل از حذف
  Future<bool> _confirmRemove(Plant plant) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('حذف از سبد خرید'),
          content: Text(
            'آیا مطمئن هستید که می‌خواهید ${plant.plantName} را از سبد خرید حذف کنید؟',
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
    final cartPlants = _cartPlants;

    return Scaffold(
      body: cartPlants.isEmpty
          ? _buildEmptyState()
          : _buildCartContent(cartPlants),
    );
  }

  /// ساخت حالت خالی
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 120,
            color: Constants.primaryColor.withOpacity(0.3),
          ),
          const SizedBox(height: 20),
          const Text(
            'سبد خرید شما خالی است',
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
              'گیاهان مورد علاقه خود را از صفحه خانه به سبد خرید اضافه کنید',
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

  /// ساخت محتوای سبد خرید
  Widget _buildCartContent(List<Plant> cartPlants) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            _buildHeader(cartPlants),
            const SizedBox(height: 10),
            Expanded(child: _buildList(cartPlants)),
            _buildOrderSummary(),
            _buildCheckoutButton(),
          ],
        ),
      ),
    );
  }

  /// ساخت هدر با تعداد آیتم‌ها
  Widget _buildHeader(List<Plant> cartPlants) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'سبد خرید شما',
            style: TextStyle(
              color: Constants.blackColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'iranSans',
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Constants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${cartPlants.length.toString().farsiNumber} آیتم',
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
    );
  }

  /// ساخت لیست آیتم‌ها با قابلیت Swipe to Delete
  Widget _buildList(List<Plant> cartPlants) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: cartPlants.length,
      itemBuilder: (context, index) {
        final plant = cartPlants[index];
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
          onDismissed: (_) => _removeFromCart(plant),
          child: NewPlantWidget(
            plantList: cartPlants,
            index: index,
            onToggleFavorite: () => _toggleFavorite(plant),
            onPlantStateChanged: widget.onPlantStateChanged,
          ),
        );
      },
    );
  }

  /// ساخت خلاصه سفارش
  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Constants.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Constants.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          _buildSummaryRow(
            'جمع جزء',
            '${_totalPrice.toString().farsiNumber} تومان',
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            'هزینه ارسال',
            _shippingCost == 0
                ? 'رایگان'
                : '${_shippingCost.toString().farsiNumber} تومان',
          ),
          const SizedBox(height: 8),
          _buildSummaryRow(
            'مالیات (۹٪)',
            '${_tax.toString().farsiNumber} تومان',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(thickness: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'جمع کل',
                style: TextStyle(
                  fontFamily: 'iranSans',
                  color: Constants.blackColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${_finalPrice.toString().farsiNumber} تومان',
                style: const TextStyle(
                  fontFamily: 'iranSans',
                  color: Constants.primaryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ساخت یک ردیف خلاصه سفارش
  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'iranSans',
            color: Constants.blackColor.withOpacity(0.7),
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'iranSans',
            color: Constants.blackColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  /// ساخت دکمه پرداخت
  Widget _buildCheckoutButton() {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: _showCheckoutDialog,
          style: ElevatedButton.styleFrom(
            backgroundColor: Constants.primaryColor,
            foregroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.payment, size: 24),
              SizedBox(width: 10),
              Text(
                'ادامه و پرداخت',
                style: TextStyle(
                  fontFamily: 'iranSans',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// نمایش Dialog تأیید پرداخت
  void _showCheckoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('تأیید سفارش'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: TextDirection.rtl,
            children: [
              const Text('آیا از خرید خود مطمئن هستید؟'),
              const SizedBox(height: 10),
              Text(
                'مبلغ قابل پرداخت: ${_finalPrice.toString().farsiNumber} تومان',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('انصراف'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _processPayment();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Constants.primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('تأیید و پرداخت'),
            ),
          ],
        );
      },
    );
  }

  /// پردازش پرداخت (نمونه)
  void _processPayment() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('در حال انتقال به درگاه پرداخت...'),
        duration: const Duration(seconds: 2),
        backgroundColor: Constants.primaryColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}