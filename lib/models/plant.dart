class Plant {
  final int plantId;
  final int price;
  final String size;
  final double rating;
  final int humidity;
  final String temperature;
  final String category;
  final String plantName;
  final String imageUrl;
  final bool isFavorite;
  final String description;
  final bool isSelected;

  const Plant({
    required this.plantId,
    required this.price,
    required this.category,
    required this.plantName,
    required this.size,
    required this.rating,
    required this.humidity,
    required this.temperature,
    required this.imageUrl,
    required this.isFavorite,
    required this.description,
    required this.isSelected,
  });

  /// متد copyWith برای تغییر وضعیت به صورت immutable
  Plant copyWith({
    int? plantId,
    int? price,
    String? size,
    double? rating,
    int? humidity,
    String? temperature,
    String? category,
    String? plantName,
    String? imageUrl,
    bool? isFavorite,
    String? description,
    bool? isSelected,
  }) {
    return Plant(
      plantId: plantId ?? this.plantId,
      price: price ?? this.price,
      size: size ?? this.size,
      rating: rating ?? this.rating,
      humidity: humidity ?? this.humidity,
      temperature: temperature ?? this.temperature,
      category: category ?? this.category,
      plantName: plantName ?? this.plantName,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      description: description ?? this.description,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  /// لیست نمونه گیاهان با توضیحات منحصر به فرد
  static final List<Plant> plantList = [
    Plant(
      plantId: 0,
      price: 22,
      category: 'آپارتمانی',
      plantName: 'سانسویریا',
      size: 'کوچک',
      rating: 4.5,
      humidity: 34,
      temperature: '۲۳ - ۳۴',
      imageUrl: 'assets/images/plant-one.png',
      isFavorite: false,
      description: 'سانسویریا که به زبان مادرشوهر نیز معروف است، یکی از مقاوم‌ترین گیاهان آپارتمانی محسوب می‌شود. برگ‌های کشیده و عمودی این گیاه توانایی تصفیه هوای اتاق از مواد سمی مانند فرمالدئید و بنزن را دارند. نگهداری از آن بسیار آسان است و به نور کم و آبیاری کم نیاز دارد، به همین دلیل انتخابی ایده‌آل برای تازه‌کارها و محیط‌های کاری است.',
      isSelected: false,
    ),
    Plant(
      plantId: 1,
      price: 11,
      category: 'محل‌کار',
      plantName: 'فیلودندرون',
      size: 'متوسط',
      rating: 4.8,
      humidity: 56,
      temperature: '۱۹ - ۲۲',
      imageUrl: 'assets/images/plant-two.png',
      isFavorite: false,
      description: 'فیلودندرون گیاهی زیبا با برگ‌های قلبی‌شکل و براق است که به راحتی در شرایط آپارتمانی رشد می‌کند. این گیاه نور غیرمستقیم را ترجیح می‌دهد و با رطوبت‌دوستی خود، هوای خانه را تصفیه می‌کند. فیلودندرون هم به صورت رونده و هم بوته‌ای قابل پرورش است و می‌تواند به هر فضایی جلوه‌ای طبیعی و آرامش‌بخش ببخشد.',
      isSelected: false,
    ),
    Plant(
      plantId: 2,
      price: 18,
      category: 'آپارتمانی',
      plantName: 'دیزی ساحلی',
      size: 'بزرگ',
      rating: 4.7,
      humidity: 34,
      temperature: '۲۲ - ۲۵',
      imageUrl: 'assets/images/plant-three.png',
      isFavorite: false,
      description: 'دیزی ساحلی گیاهی گل‌دار و بسیار مقاوم است که با گل‌های کوچک سفید یا صورتی خود، زیبایی خاصی به باغچه، تراس و گلدان‌های آپارتمانی می‌بخشد. این گیاه نور آفتاب مستقیم را دوست دارد و در برابر خشکی و گرمای تابستان مقاومت خوبی نشان می‌دهد. گل‌دهی طولانی‌مدت آن از بهار تا پاییز ادامه دارد و نگهداری از آن بسیار آسان است.',
      isSelected: false,
    ),
    Plant(
      plantId: 3,
      price: 30,
      category: 'محل‌کار',
      plantName: 'بلوستم بزرگ',
      size: 'کوچک',
      rating: 4.5,
      humidity: 35,
      temperature: '۲۳ - ۲۸',
      imageUrl: 'assets/images/plant-one.png',
      isFavorite: false,
      description: 'بلوستم بزرگ گیاهی با ساقه‌های آبی‌رنگ و ظاهری منحصربه‌فرد است که جلوه‌ای مدرن و هنری به فضای خانه یا محل کار می‌دهد. این گیاه به نور متوسط و آبیاری منظم نیاز دارد و نباید در معرض نور مستقیم آفتاب قرار گیرد. با مراقبت صحیح، می‌تواند سال‌ها در فضای داخلی شما زندگی کند و به عنوان نقطه‌کانونی دکوراسیون عمل کند.',
      isSelected: false,
    ),
    Plant(
      plantId: 4,
      price: 24,
      category: 'پیشنهادی',
      plantName: 'بلوستم بزرگ',
      size: 'بزرگ',
      rating: 4.1,
      humidity: 66,
      temperature: '۱۲ - ۱۶',
      imageUrl: 'assets/images/plant-four.png',
      isFavorite: false,
      description: 'نوع بزرگ بلوستم با ارتفاع بیشتر و برگ‌های پهن‌تر، انتخابی عالی برای فضاهای باز یا اتاق‌های بزرگ است. این گیاه در دمای خنک‌تر بهتر رشد می‌کند و به رطوبت بالا نیاز دارد. ظاهر چشمگیر و رنگ منحصربه‌فرد ساقه‌های آن، آن را به یکی از پرطرفدارترین گیاهان در میان طراحان داخلی تبدیل کرده است.',
      isSelected: false,
    ),
    Plant(
      plantId: 5,
      price: 24,
      category: 'محل‌کار',
      plantName: 'مریم گلی',
      size: 'متوسط',
      rating: 4.4,
      humidity: 36,
      temperature: '۱۵ - ۱۸',
      imageUrl: 'assets/images/plant-five.png',
      isFavorite: false,
      description: 'مریم گلی گیاهی معطر با خواص دارویی و خوراکی فراوان است که برگ‌های مخملی و خاکستری-سبز آن عطر دلپذیری دارند. این گیاه علاوه بر زیبایی، در آشپزی و طب سنتی کاربرد دارد و گفته می‌شود برای تقویت حافظه و کاهش استرس مفید است. نور آفتاب مستقیم و خاک با زهکشی مناسب، شرایط ایده‌آل رشد آن را فراهم می‌کند.',
      isSelected: false,
    ),
    Plant(
      plantId: 6,
      price: 19,
      category: 'باغچه‌ایی',
      plantName: 'پلمباگو',
      size: 'کوچک',
      rating: 4.2,
      humidity: 46,
      temperature: '۲۳ - ۲۶',
      imageUrl: 'assets/images/plant-six.png',
      isFavorite: false,
      description: 'پلمباگو که به یاس آبی نیز معروف است، گیاهی با گل‌های آبی رنگ زیباست که از بهار تا پاییز شکوفا می‌شود. این گیاه مناسب باغچه، گلدان‌های بزرگ و حتی پرچین است و در برابر گرما و خشکی مقاومت خوبی دارد. پلمباگو پروانه‌ها را به خود جذب می‌کند و می‌تواند به باغ شما جلوه‌ای رویایی ببخشد.',
      isSelected: false,
    ),
    Plant(
      plantId: 7,
      price: 23,
      category: 'باغچه‌ایی',
      plantName: 'تریتونیا',
      size: 'متوسط',
      rating: 4.5,
      humidity: 34,
      temperature: '۲۱ - ۲۴',
      imageUrl: 'assets/images/plant-seven.png',
      isFavorite: false,
      description: 'تریتونیا گیاهی پیازدار با گل‌های ستاره‌ای و رنگارنگ است که در فصل بهار شکوفا می‌شود. گل‌های این گیاه در رنگ‌های نارنجی، قرمز و زرد موجود است و جلوه‌ای شاد و زنده به باغچه می‌دهد. تریتونیا نور آفتاب را دوست دارد و پس از گل‌دهی، پیاز آن را می‌توان برای سال‌های بعد نگهداری کرد.',
      isSelected: false,
    ),
    Plant(
      plantId: 8,
      price: 46,
      category: 'پیشنهادی',
      plantName: 'تریتونیا',
      size: 'متوسط',
      rating: 4.7,
      humidity: 46,
      temperature: '۲۱ - ۲۵',
      imageUrl: 'assets/images/plant-eight.png',
      isFavorite: false,
      description: 'نوع ویژه تریتونیا با ترکیب رنگی منحصربه‌فرد، انتخابی عالی برای کلکسیونرهای گیاه است. این گونه نادر با گل‌های درشت و رنگ‌آمیزی خاص خود، نقطه‌کانونی هر باغچه‌ای می‌شود. نگهداری آن مشابه تریتونیای معمولی است اما به دلیل کمیاب بودن، ارزش مادی و معنوی بیشتری دارد.',
      isSelected: false,
    ),
  ];

  /// دریافت گیاهان مورد علاقه
  static List<Plant> getFavoritePlants() {
    return plantList.where((plant) => plant.isFavorite).toList();
  }

  /// دریافت گیاهان موجود در سبد خرید
  static List<Plant> getCartPlants() {
    return plantList.where((plant) => plant.isSelected).toList();
  }
}