import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart' as intl;

const String kStoreWhatsApp = '967773542908';
const String kDeveloperWhatsApp = '967773332124';
const String kDeveloperInstagram = 'https://www.instagram.com/sjn5t?gwpx=OTA0N2N1c250dGU3';
const String kOwnerAccessCode = '773331';

const Color kBgWhite = Color(0xFFFAF9F6);
const Color kSurfaceWhite = Color(0xFFFFFFFF);
const Color kSoftChampagne = Color(0xFFF6F1E3);
const Color kGoldAccent = Color(0xFFB88A1E);
const Color kDeepGold = Color(0xFF8C650C);
const Color kInkDark = Color(0xFF1A1918);
const Color kInkMuted = Color(0xFF635E56);
const Color kBorderGold = Color(0xFFE5D5A8);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const LuxuryGiftsApp());
}

class LuxuryGiftsApp extends StatelessWidget {
  const LuxuryGiftsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'بوتيك الهدايا الفاخرة',
      locale: const Locale('ar', 'YE'),
      supportedLocales: const [Locale('ar', 'YE'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: kBgWhite,
        colorScheme: const ColorScheme.light(
          primary: kGoldAccent,
          onPrimary: Colors.white,
          secondary: kDeepGold,
          onSecondary: Colors.white,
          surface: kSurfaceWhite,
          onSurface: kInkDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBgWhite,
          foregroundColor: kInkDark,
          elevation: 0,
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyle(
            color: kInkDark,
            fontSize: 19.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kSurfaceWhite,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: kBorderGold),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: kBorderGold),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: kGoldAccent, width: 1.8),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.4),
          ),
          labelStyle: const TextStyle(color: kInkMuted, fontSize: 13.5),
          hintStyle: const TextStyle(color: Color(0xFF9C9589), fontSize: 12.5),
          prefixIconColor: kGoldAccent,
        ),
      ),
      home: const MainHomeScreen(),
    );
  }
}

class GiftItem {
  final String id;
  final String category;
  final String title;
  final String subtitle;
  final String priceNote;
  final IconData icon;
  final List<String> features;

  const GiftItem({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.priceNote,
    required this.icon,
    required this.features,
  });
}

const List<String> kCategories = [
  'الكل',
  'بوكسات راقية',
  'باقات ورد',
  'عطور وساعات',
  'مناسبات وتخرج',
  'تصميم خاص',
];

const List<GiftItem> kGiftItems = [
  GiftItem(
    id: 'royal_ivory_box',
    category: 'بوكسات راقية',
    title: 'البوكس الملكي العاجي',
    subtitle: 'صندوق راقٍ بلمسات ذهبية مع عطر فاخر وشوكولاتة بلجيكية مختارة',
    priceNote: 'تحديد حسب المحتوى',
    icon: Icons.workspace_premium_rounded,
    features: ['صندوق فاخر متين', 'تنسيق ورد طبيعي', 'بطاقة إهداء ذهبية'],
  ),
  GiftItem(
    id: 'acrylic_gold_box',
    category: 'بوكسات راقية',
    title: 'بوكس الأكريليك والذهب',
    subtitle: 'صندوق أكريليك شفاف بحواف ذهبية أنيقة مع إمكانية كتابة الاسم',
    priceNote: 'تحديد حسب المحتوى',
    icon: Icons.diamond_rounded,
    features: ['تصميم عصري راقٍ', 'تنسيق متوازن', 'تغليف هدايا احترافي'],
  ),
  GiftItem(
    id: 'roses_bouquet',
    category: 'باقات ورد',
    title: 'باقة الورد والترف',
    subtitle: 'تنسيق ورد طبيعي مختار بعناية مع تغليف أوروبي ناعم وشريط ستان',
    priceNote: 'تحديد حسب الحجم',
    icon: Icons.local_florist_rounded,
    features: ['ورد طبيعي منتقى', 'تغليف أنيق', 'شريط ستان مخصص'],
  ),
  GiftItem(
    id: 'roses_choco_stand',
    category: 'باقات ورد',
    title: 'ستاند الورد والشوكولاتة',
    subtitle: 'تنسيق راقٍ يجمع بين الورد الطبيعي وأفخم أصناف الشوكولاتة',
    priceNote: 'تحديد حسب الحجم',
    icon: Icons.favorite_rounded,
    features: ['شوكولاتة مختارة', 'بطاقة تهنئة خاصة', 'توصيل آمن'],
  ),
  GiftItem(
    id: 'men_luxury_set',
    category: 'عطور وساعات',
    title: 'طقم النخبة الرجالي',
    subtitle: 'ساعة أنيقة، عطر شرقي أو فرنسي مميز، وقلم في علبة راقية',
    priceNote: 'تحديد حسب الاختيار',
    icon: Icons.watch_rounded,
    features: ['علبة عرض فاخرة', 'تنسيق متكامل', 'تغليف راقٍ'],
  ),
  GiftItem(
    id: 'women_luxury_set',
    category: 'عطور وساعات',
    title: 'طقم الأناقة النسائي',
    subtitle: 'عطر راقٍ مع إكسسوار ناعم وتنسيق ورد يليق بالمناسبات الخاصة',
    priceNote: 'تحديد حسب الاختيار',
    icon: Icons.spa_rounded,
    features: ['لمسة أنيقة وناعمة', 'تغليف مميز', 'عبارة إهداء مخصصة'],
  ),
  GiftItem(
    id: 'graduation_box',
    category: 'مناسبات وتخرج',
    title: 'بوكس التخرج والنجاح',
    subtitle: 'تنسيق خاص للاحتفال بالتخرج والنجاح مع بطاقة تهنئة وتغليف راقٍ',
    priceNote: 'تحديد حسب الطلب',
    icon: Icons.school_rounded,
    features: ['تنسيق احتفالي راقٍ', 'بطاقة تهنئة مخصصة', 'توصيل للمستلم'],
  ),
  GiftItem(
    id: 'custom_gift_design',
    category: 'تصميم خاص',
    title: 'صمّم هديتك من الصفر',
    subtitle: 'شاركنا فكرتك وميزانيتك وسننسق لك هدية متكاملة حسب ذوقك تمامًا',
    priceNote: 'حسب ميزانيتك',
    icon: Icons.auto_awesome_rounded,
    features: ['تنفيذ حسب الطلب', 'تنسيق مخصص بالكامل', 'توصيل سريع'],
  ),
];

class OrderStatusHelper {
  static const List<String> statuses = [
    'قيد المراجعة',
    'جاري التجهيز والتنسيق',
    'خرج للتوصيل',
    'تم التسليم بنجاح',
    'ملغي',
  ];

  static Color getColor(String status) {
    switch (status) {
      case 'قيد المراجعة':
        return const Color(0xFFB26A00);
      case 'جاري التجهيز والتنسيق':
        return const Color(0xFF1565C0);
      case 'خرج للتوصيل':
        return const Color(0xFF6A1B9A);
      case 'تم التسليم بنجاح':
        return const Color(0xFF1E6F3B);
      case 'ملغي':
        return const Color(0xFFC62828);
      default:
        return kDeepGold;
    }
  }

  static Color getBgColor(String status) {
    return getColor(status).withOpacity(0.11);
  }

  static IconData getIcon(String status) {
    switch (status) {
      case 'قيد المراجعة':
        return Icons.hourglass_top_rounded;
      case 'جاري التجهيز والتنسيق':
        return Icons.auto_fix_high_rounded;
      case 'خرج للتوصيل':
        return Icons.local_shipping_rounded;
      case 'تم التسليم بنجاح':
        return Icons.check_circle_rounded;
      case 'ملغي':
        return Icons.cancel_rounded;
      default:
        return Icons.info_outline;
    }
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _currentIndex = 0;

  void _openOrderForm([String? preselectedType]) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => OrderFormScreen(initialGiftType: preselectedType),
          ),
        )
        .then((_) => setState(() {}));
  }

  void _openAdminDashboard() {
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => const AdminLoginOrDashboardScreen(),
          ),
        )
        .then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      StoreCatalogTab(onSelectGift: _openOrderForm),
      const CustomerOrdersTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'لوحة تحكم صاحب المحل',
          icon: const Icon(Icons.admin_panel_settings_rounded, color: kDeepGold),
          onPressed: _openAdminDashboard,
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.diamond_outlined, color: kGoldAccent, size: 21),
            SizedBox(width: 8),
            Text('بوتيك الهدايا الفاخرة'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'تواصل مع المحل عبر واتساب',
            icon: const Icon(Icons.chat_bubble_outline_rounded, color: kDeepGold),
            onPressed: () => _launchStoreWhatsApp(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: pages[_currentIndex]),
          const DeveloperFooter(),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => _openOrderForm(),
              backgroundColor: kGoldAccent,
              foregroundColor: Colors.white,
              elevation: 3,
              icon: const Icon(Icons.card_giftcard_rounded),
              label: const Text(
                'اطلب هديتك الآن',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            )
          : null,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: kBorderGold, width: 0.8)),
        ),
        child: NavigationBar(
          height: 68,
          backgroundColor: kSurfaceWhite,
          indicatorColor: kSoftChampagne,
          selectedIndex: _currentIndex,
          onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined, color: kInkMuted),
              selectedIcon: Icon(Icons.storefront_rounded, color: kDeepGold),
              label: 'المتجر والأقسام',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined, color: kInkMuted),
              selectedIcon: Icon(Icons.receipt_long_rounded, color: kDeepGold),
              label: 'طلباتي ومتابعتها',
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchStoreWhatsApp(BuildContext context) async {
    final msg = Uri.encodeComponent('السلام عليكم، أرغب بالاستفسار عن تنسيق هدية خاصة.');
    final url = Uri.parse('https://wa.me/$kStoreWhatsApp?text=$msg');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذّر فتح واتساب، تأكد من تثبيت التطبيق لديك.')),
        );
      }
    }
  }
}

class StoreCatalogTab extends StatefulWidget {
  final void Function(String? giftType) onSelectGift;

  const StoreCatalogTab({super.key, required this.onSelectGift});

  @override
  State<StoreCatalogTab> createState() => _StoreCatalogTabState();
}

class _StoreCatalogTabState extends State<StoreCatalogTab> {
  String _selectedCategory = 'الكل';

  @override
  Widget build(BuildContext context) {
    final filteredItems = _selectedCategory == 'الكل'
        ? kGiftItems
        : kGiftItems.where((item) => item.category == _selectedCategory).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 92),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [kSurfaceWhite, kSoftChampagne],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            border: Border.all(color: kBorderGold, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: kGoldAccent.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: kSurfaceWhite,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: kBorderGold),
                    ),
                    child: const Icon(Icons.redeem_rounded, color: kGoldAccent, size: 28),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'أناقة الإهداء تبدأ من هنا',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: kInkDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'تصفح أقسامنا الراقية واختر الهدية المناسبة أو صمّم هديتك بالكامل، وسنعتني بالتنسيق والتوصيل بأرقى صورة.',
                style: TextStyle(color: kInkMuted, height: 1.55, fontSize: 13.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'أقسام الهدايا',
          style: TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
            color: kInkDark,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = kCategories[index];
              final isSelected = cat == _selectedCategory;
              return ChoiceChip(
                label: Text(cat),
                selected: isSelected,
                onSelected: (_) => setState(() => _selectedCategory = cat),
                selectedColor: kGoldAccent,
                backgroundColor: kSurfaceWhite,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : kInkDark,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  fontSize: 13,
                ),
                side: BorderSide(
                  color: isSelected ? kGoldAccent : kBorderGold,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        ...filteredItems.map(
          (item) => _GiftCard(
            item: item,
            onTap: () => widget.onSelectGift(item.title),
          ),
        ),
      ],
    );
  }
}

class _GiftCard extends StatelessWidget {
  final GiftItem item;
  final VoidCallback onTap;

  const _GiftCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: kSurfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorderGold),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: kSoftChampagne,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: kBorderGold),
                      ),
                      child: Icon(item.icon, color: kGoldAccent, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: kSoftChampagne,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: kBorderGold.withOpacity(0.7)),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                fontSize: 11,
                                color: kDeepGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                              color: kInkDark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            style: const TextStyle(
                              fontSize: 13,
                              color: kInkMuted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: item.features
                      .map(
                        (f) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: kBgWhite,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: kBorderGold),
                          ),
                          child: Text(
                            '✦ $f',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: kInkDark,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                const Divider(height: 1, color: kSoftChampagne),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.priceNote,
                      style: const TextStyle(fontSize: 12, color: kInkMuted),
                    ),
                    Row(
                      children: const [
                        Text(
                          'اطلب وخصّص الآن',
                          style: TextStyle(
                            color: kDeepGold,
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios_rounded, size: 13, color: kDeepGold),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrderFormScreen extends StatefulWidget {
  final String? initialGiftType;

  const OrderFormScreen({super.key, this.initialGiftType});

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _senderNameCtrl = TextEditingController();
  final _senderPhoneCtrl = TextEditingController();
  final _recipientNameCtrl = TextEditingController();
  final _recipientPhoneCtrl = TextEditingController();
  final _recipientCityCtrl = TextEditingController();
  final _recipientAddressCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _cardMessageCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  late String _selectedGiftType;
  String _selectedOccasion = 'عيد ميلاد';
  String _selectedWrapColor = 'أبيض لؤلؤي وذهبي';
  String _deliveryTimeSlot = 'مساءً (4:00 م - 9:00 م)';
  DateTime _deliveryDate = DateTime.now().add(const Duration(days: 1));
  bool _isSubmitting = false;

  final List<String> _occasions = [
    'عيد ميلاد',
    'تخرج',
    'زواج / خطوبة',
    'ذكرى سنوية',
    'مولود جديد',
    'شكر وتقدير',
    'مناسبة خاصة أخرى',
  ];

  final List<String> _wrapColors = [
    'أبيض لؤلؤي وذهبي',
    'أسود ملكي وذهبي',
    'وردي ناعم وذهبي',
    'أحمر مخملي',
    'كحلي راقٍ',
    'حسب ذوق المحل',
  ];

  final List<String> _timeSlots = [
    'صباحاً (9:00 ص - 1:00 م)',
    'عصراً (1:00 م - 4:00 م)',
    'مساءً (4:00 م - 9:00 م)',
    'توصيل عاجل (خلال ساعتين)',
  ];

  @override
  void initState() {
    super.initState();
    final validTitles = kGiftItems.map((e) => e.title).toList();
    if (widget.initialGiftType != null && validTitles.contains(widget.initialGiftType)) {
      _selectedGiftType = widget.initialGiftType!;
    } else {
      _selectedGiftType = validTitles.first;
    }
  }

  @override
  void dispose() {
    _senderNameCtrl.dispose();
    _senderPhoneCtrl.dispose();
    _recipientNameCtrl.dispose();
    _recipientPhoneCtrl.dispose();
    _recipientCityCtrl.dispose();
    _recipientAddressCtrl.dispose();
    _budgetCtrl.dispose();
    _cardMessageCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deliveryDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kGoldAccent,
              onPrimary: Colors.white,
              surface: kSurfaceWhite,
              onSurface: kInkDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _deliveryDate = picked);
    }
  }

  Future<void> _submitOrder() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final orderNumber = 'GF-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final formattedDate = intl.DateFormat('yyyy-MM-dd').format(_deliveryDate);

    final orderData = {
      'id': orderNumber,
      'status': 'قيد المراجعة',
      'createdAt': DateTime.now().toIso8601String(),
      'senderName': _senderNameCtrl.text.trim(),
      'senderPhone': _senderPhoneCtrl.text.trim(),
      'recipientName': _recipientNameCtrl.text.trim(),
      'recipientPhone': _recipientPhoneCtrl.text.trim(),
      'city': _recipientCityCtrl.text.trim(),
      'address': _recipientAddressCtrl.text.trim(),
      'giftType': _selectedGiftType,
      'occasion': _selectedOccasion,
      'wrapColor': _selectedWrapColor,
      'budget': _budgetCtrl.text.trim().isEmpty ? 'غير محدد' : _budgetCtrl.text.trim(),
      'deliveryDate': formattedDate,
      'deliveryTime': _deliveryTimeSlot,
      'cardMessage': _cardMessageCtrl.text.trim(),
      'notes': _notesCtrl.text.trim(),
    };

    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList('saved_gift_orders') ?? [];
      existing.insert(0, jsonEncode(orderData));
      await prefs.setStringList('saved_gift_orders', existing);

      final message = '''
🎁 *طلب هدية فاخرة جديد* 🎁
*رقم الطلب:* $orderNumber
*حالة الطلب:* ${orderData['status']}
━━━━━━━━━━━━━━━━━━
👤 *بيانات العميل (المرسل):*
• الاسم: ${orderData['senderName']}
• الهاتف: ${orderData['senderPhone']}

🎀 *تفاصيل الهدية والتنسيق:*
• الصنف: ${orderData['giftType']}
• المناسبة: ${orderData['occasion']}
• لون التغليف: ${orderData['wrapColor']}
• الميزانية التقريبية: ${orderData['budget']}

🚚 *بيانات المستلم والتوصيل:*
• اسم المستلم: ${orderData['recipientName']}
• هاتف المستلم: ${orderData['recipientPhone']}
• المدينة / الحي: ${orderData['city']}
• العنوان التفصيلي: ${orderData['address']}
• تاريخ التوصيل: $formattedDate
• وقت التوصيل: ${orderData['deliveryTime']}

💌 *عبارة بطاقة الإهداء:*
${orderData['cardMessage']!.isEmpty ? 'بدون عبارة' : orderData['cardMessage']}

📝 *ملاحظات ومحتويات إضافية:*
${orderData['notes']!.isEmpty ? 'لا توجد' : orderData['notes']}
━━━━━━━━━━━━━━━━━━
بوتيك الهدايا الفاخرة
''';

      final uri = Uri.parse(
        'https://wa.me/$kStoreWhatsApp?text=${Uri.encodeComponent(message)}',
      );

      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!mounted) return;
      if (launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم تسجيل طلبك وتحويلك إلى واتساب صاحب المحل'),
            backgroundColor: Color(0xFF1E6F3B),
          ),
        );
        Navigator.of(context).pop();
      } else {
        _showFallbackDialog(message);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ أثناء تجهيز الطلب: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showFallbackDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: kSurfaceWhite,
        title: const Text('تعذّر فتح واتساب تلقائيًا', style: TextStyle(color: kInkDark)),
        content: const Text(
          'تم حفظ طلبك في التطبيق. يمكنك نسخ تفاصيل الطلب وإرسالها يدويًا إلى واتساب المحل.',
          style: TextStyle(color: kInkMuted),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: message));
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم نسخ تفاصيل الطلب إلى الحافظة')),
              );
            },
            child: const Text('نسخ التفاصيل', style: TextStyle(color: kDeepGold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final validTitles = kGiftItems.map((e) => e.title).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('نموذج طلب هدية')),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _sectionHeader('1. تفاصيل الهدية والتغليف'),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _selectedGiftType,
                    dropdownColor: kSurfaceWhite,
                    decoration: const InputDecoration(
                      labelText: 'نوع الهدية المختارة',
                      prefixIcon: Icon(Icons.card_giftcard),
                    ),
                    items: validTitles
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedGiftType = v!),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedOccasion,
                    dropdownColor: kSurfaceWhite,
                    decoration: const InputDecoration(
                      labelText: 'المناسبة',
                      prefixIcon: Icon(Icons.celebration_outlined),
                    ),
                    items: _occasions
                        .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedOccasion = v!),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedWrapColor,
                    dropdownColor: kSurfaceWhite,
                    decoration: const InputDecoration(
                      labelText: 'لون التغليف المفضل',
                      prefixIcon: Icon(Icons.palette_outlined),
                    ),
                    items: _wrapColors
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedWrapColor = v!),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _budgetCtrl,
                    decoration: const InputDecoration(
                      labelText: 'الميزانية التقريبية (اختياري)',
                      hintText: 'مثال: 15000 ريال أو 50 دولار',
                      prefixIcon: Icon(Icons.payments_outlined),
                    ),
                  ),
                  const SizedBox(height: 22),
                  _sectionHeader('2. بيانات العميل (صاحب الطلب)'),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _senderNameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'اسم العميل *',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'يرجى إدخال اسمك' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _senderPhoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'رقم هاتف العميل (واتساب) *',
                      prefixIcon: Icon(Icons.phone_android_rounded),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 7) ? 'أدخل رقم هاتف صحيح' : null,
                  ),
                  const SizedBox(height: 22),
                  _sectionHeader('3. بيانات المستلم والتوصيل'),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _recipientNameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'اسم المستلم (المُهدى إليه) *',
                      prefixIcon: Icon(Icons.favorite_border_rounded),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'يرجى إدخال اسم المستلم' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _recipientPhoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'رقم هاتف المستلم للتنسيق *',
                      prefixIcon: Icon(Icons.call_outlined),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 7) ? 'أدخل رقم هاتف المستلم' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _recipientCityCtrl,
                    decoration: const InputDecoration(
                      labelText: 'المدينة / المنطقة *',
                      prefixIcon: Icon(Icons.location_city_rounded),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'يرجى تحديد المدينة' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _recipientAddressCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'العنوان التفصيلي للتوصيل *',
                      hintText: 'الشارع، المعلم القريب، رقم المنزل...',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'يرجى كتابة عنوان التوصيل' : null,
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(16),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'تاريخ التوصيل المطلوب',
                        prefixIcon: Icon(Icons.calendar_today_rounded),
                      ),
                      child: Text(
                        intl.DateFormat('yyyy-MM-dd').format(_deliveryDate),
                        style: const TextStyle(fontSize: 15, color: kInkDark),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _deliveryTimeSlot,
                    dropdownColor: kSurfaceWhite,
                    decoration: const InputDecoration(
                      labelText: 'فترة التوصيل المفضلة',
                      prefixIcon: Icon(Icons.access_time_rounded),
                    ),
                    items: _timeSlots
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => setState(() => _deliveryTimeSlot = v!),
                  ),
                  const SizedBox(height: 22),
                  _sectionHeader('4. بطاقة الإهداء والملاحظات'),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _cardMessageCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'عبارة بطاقة الإهداء',
                      hintText: 'اكتب الرسالة التي ستُطبع على البطاقة...',
                      prefixIcon: Icon(Icons.edit_note_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _notesCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'تفاصيل ومحتويات الهدية المطلوبة',
                      hintText: 'نوع العطر، الشوكولاتة، الورد، أو أي طلب خاص...',
                      prefixIcon: Icon(Icons.description_outlined),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _isSubmitting ? null : _submitOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kGoldAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.send_rounded),
                      label: Text(
                        _isSubmitting ? 'جاري الإرسال...' : 'إرسال الطلب إلى واتساب المحل',
                        style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          const DeveloperFooter(),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: kInkDark,
      ),
    );
  }
}

class CustomerOrdersTab extends StatefulWidget {
  const CustomerOrdersTab({super.key});

  @override
  State<CustomerOrdersTab> createState() => _CustomerOrdersTabState();
}

class _CustomerOrdersTabState extends State<CustomerOrdersTab> {
  List<Map<String, dynamic>> _orders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('saved_gift_orders') ?? [];
    setState(() {
      _orders = raw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
      _loading = false;
    });
  }

  Future<void> _resendOrder(Map<String, dynamic> order) async {
    final message = '''
🎁 *متابعة / إعادة إرسال طلب هدية* 🎁
*رقم الطلب:* ${order['id']}
*الحالة الحالية:* ${order['status'] ?? 'قيد المراجعة'}
• العميل: ${order['senderName']} (${order['senderPhone']})
• الهدية: ${order['giftType']} - ${order['occasion']}
• المستلم: ${order['recipientName']} (${order['recipientPhone'] ?? ''})
• العنوان: ${order['city'] ?? ''} - ${order['address']}
• موعد التوصيل: ${order['deliveryDate']} (${order['deliveryTime'] ?? ''})
''';
    final uri = Uri.parse(
      'https://wa.me/$kStoreWhatsApp?text=${Uri.encodeComponent(message)}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: kGoldAccent));
    }

    if (_orders.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.inbox_outlined, size: 64, color: kBorderGold),
              SizedBox(height: 12),
              Text(
                'لا توجد طلبات مسجلة بعد',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kInkDark),
              ),
              SizedBox(height: 6),
              Text(
                'عند إرسال أي طلب هدية سيظهر هنا مع حالة التنفيذ والتوصيل.',
                textAlign: TextAlign.center,
                style: TextStyle(color: kInkMuted),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: kGoldAccent,
      onRefresh: _loadOrders,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final o = _orders[index];
          final status = (o['status'] ?? 'قيد المراجعة').toString();
          final statusColor = OrderStatusHelper.getColor(status);

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kSurfaceWhite,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: kBorderGold),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'طلب #${o['id']}',
                      style: const TextStyle(
                        color: kDeepGold,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: OrderStatusHelper.getBgColor(status),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: statusColor.withOpacity(0.45)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(OrderStatusHelper.getIcon(status), size: 14, color: statusColor),
                          const SizedBox(width: 5),
                          Text(
                            status,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'الهدية: ${o['giftType']} (${o['occasion']})',
                  style: const TextStyle(fontWeight: FontWeight.w700, color: kInkDark),
                ),
                const SizedBox(height: 4),
                Text(
                  'المستلم: ${o['recipientName']} | التوصيل: ${o['deliveryDate']}',
                  style: const TextStyle(color: kInkMuted, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () => _resendOrder(o),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kDeepGold,
                      side: const BorderSide(color: kGoldAccent),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.chat_outlined, size: 18),
                    label: const Text('متابعة الطلب عبر واتساب'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class AdminLoginOrDashboardScreen extends StatefulWidget {
  const AdminLoginOrDashboardScreen({super.key});

  @override
  State<AdminLoginOrDashboardScreen> createState() => _AdminLoginOrDashboardScreenState();
}

class _AdminLoginOrDashboardScreenState extends State<AdminLoginOrDashboardScreen> {
  bool _authenticated = false;
  final _pinCtrl = TextEditingController();

  void _verifyPin() {
    if (_pinCtrl.text.trim() == kOwnerAccessCode) {
      setState(() => _authenticated = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رمز الدخول غير صحيح'),
          backgroundColor: Color(0xFFC62828),
        ),
      );
    }
  }

  @override
  void dispose() {
    _pinCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_authenticated) {
      return const OwnerDashboardScreen();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('دخول صاحب المحل')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: kSurfaceWhite,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: kBorderGold),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.admin_panel_settings_rounded,
                          size: 56, color: kGoldAccent),
                      const SizedBox(height: 12),
                      const Text(
                        'لوحة تحكم صاحب المحل فقط',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: kInkDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'أدخل رمز المرور الخاص بصاحب المحل للمتابعة.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: kInkMuted),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _pinCtrl,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, letterSpacing: 6, color: kInkDark),
                        decoration: const InputDecoration(
                          labelText: 'رمز المرور',
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                        onSubmitted: (_) => _verifyPin(),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _verifyPin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kGoldAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'دخول لوحة التحكم',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const DeveloperFooter(),
        ],
      ),
    );
  }
}

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({super.key});

  @override
  State<OwnerDashboardScreen> createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  List<Map<String, dynamic>> _orders = [];
  String _filterStatus = 'الكل';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('saved_gift_orders') ?? [];
    setState(() {
      _orders = raw.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
      _loading = false;
    });
  }

  Future<void> _updateOrderStatus(int originalIndex, String newStatus) async {
    setState(() {
      _orders[originalIndex]['status'] = newStatus;
    });
    final prefs = await SharedPreferences.getInstance();
    final encoded = _orders.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('saved_gift_orders', encoded);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم تحديث حالة الطلب #${_orders[originalIndex]['id']} إلى: $newStatus'),
          backgroundColor: const Color(0xFF1E6F3B),
        ),
      );
    }
  }

  Future<void> _deleteOrder(int originalIndex) async {
    setState(() {
      _orders.removeAt(originalIndex);
    });
    final prefs = await SharedPreferences.getInstance();
    final encoded = _orders.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('saved_gift_orders', encoded);
  }

  Future<void> _notifyCustomerWhatsApp(Map<String, dynamic> order) async {
    String phone = (order['senderPhone'] ?? '').toString().replaceAll(RegExp(r'[^0-9]'), '');
    if (phone.startsWith('00')) {
      phone = phone.substring(2);
    } else if (phone.startsWith('0') && phone.length == 9) {
      phone = '967${phone.substring(1)}';
    } else if (phone.length == 9 && phone.startsWith('7')) {
      phone = '967$phone';
    }

    final status = order['status'] ?? 'قيد المراجعة';
    final msg = '''
مرحباً ${order['senderName']}
تحديث بخصوص طلبك من *بوتيك الهدايا الفاخرة*:
• رقم الطلب: ${order['id']}
• الهدية: ${order['giftType']}
• الحالة الحالية: *$status*

شكراً لثقتكم بنا
''';
    final uri = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(msg)}');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذّر فتح واتساب لمراسلة العميل.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalOrders = _orders.length;
    final pendingCount =
        _orders.where((o) => (o['status'] ?? 'قيد المراجعة') == 'قيد المراجعة').length;
    final inProgressCount = _orders
        .where((o) => o['status'] == 'جاري التجهيز والتنسيق' || o['status'] == 'خرج للتوصيل')
        .length;
    final completedCount = _orders.where((o) => o['status'] == 'تم التسليم بنجاح').length;

    final filterOptions = ['الكل', ...OrderStatusHelper.statuses];
    final displayedIndices = <int>[];
    for (int i = 0; i < _orders.length; i++) {
      final st = (_orders[i]['status'] ?? 'قيد المراجعة').toString();
      if (_filterStatus == 'الكل' || st == _filterStatus) {
        displayedIndices.add(i);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة تحكم صاحب المحل'),
      ),
      body: Column(
        children: [
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: kGoldAccent))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Row(
                        children: [
                          _statBox('إجمالي الطلبات', '$totalOrders', kDeepGold),
                          const SizedBox(width: 8),
                          _statBox('قيد المراجعة', '$pendingCount', const Color(0xFFB26A00)),
                          const SizedBox(width: 8),
                          _statBox('جاري التنفيذ', '$inProgressCount', const Color(0xFF1565C0)),
                          const SizedBox(width: 8),
                          _statBox('مكتملة', '$completedCount', const Color(0xFF1E6F3B)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 40,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: filterOptions.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, idx) {
                            final f = filterOptions[idx];
                            final selected = f == _filterStatus;
                            return ChoiceChip(
                              label: Text(f),
                              selected: selected,
                              onSelected: (_) => setState(() => _filterStatus = f),
                              selectedColor: kGoldAccent,
                              backgroundColor: kSurfaceWhite,
                              labelStyle: TextStyle(
                                color: selected ? Colors.white : kInkDark,
                                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                                fontSize: 12.5,
                              ),
                              side: BorderSide(color: selected ? kGoldAccent : kBorderGold),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (displayedIndices.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 48),
                          child: Center(
                            child: Text(
                              'لا توجد طلبات ضمن هذا التصنيف حالياً',
                              style: TextStyle(color: kInkMuted, fontSize: 15),
                            ),
                          ),
                        )
                      else
                        ...displayedIndices.map((originalIdx) {
                          final o = _orders[originalIdx];
                          final currentStatus = (o['status'] ?? 'قيد المراجعة').toString();
                          final statusColor = OrderStatusHelper.getColor(currentStatus);

                          return Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: kSurfaceWhite,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: kBorderGold),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'طلب #${o['id']}',
                                      style: const TextStyle(
                                        color: kDeepGold,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline,
                                          color: Color(0xFFC62828), size: 20),
                                      onPressed: () => _deleteOrder(originalIdx),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${o['giftType']} (${o['occasion']})',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                    color: kInkDark,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'التغليف: ${o['wrapColor']} | الميزانية: ${o['budget']}',
                                  style: const TextStyle(color: kDeepGold, fontSize: 13),
                                ),
                                const Divider(height: 20, color: kSoftChampagne),
                                Text(
                                  'العميل: ${o['senderName']} (${o['senderPhone']})',
                                  style: const TextStyle(fontSize: 13.5, color: kInkDark),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'المستلم: ${o['recipientName']} (${o['recipientPhone'] ?? ''})',
                                  style: const TextStyle(fontSize: 13.5, color: kInkDark),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'العنوان: ${o['city'] ?? ''} - ${o['address']} | ${o['deliveryDate']} (${o['deliveryTime'] ?? ''})',
                                  style: const TextStyle(color: kInkMuted, fontSize: 13),
                                ),
                                if ((o['cardMessage'] ?? '').toString().isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    'البطاقة: "${o['cardMessage']}"',
                                    style: const TextStyle(
                                      color: kInkDark,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                                if ((o['notes'] ?? '').toString().isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    'ملاحظات: ${o['notes']}',
                                    style: const TextStyle(color: kInkMuted, fontSize: 13),
                                  ),
                                ],
                                const SizedBox(height: 14),
                                Row(
                                  children: [
                                    Expanded(
                                      child: DropdownButtonFormField<String>(
                                        value: OrderStatusHelper.statuses.contains(currentStatus)
                                            ? currentStatus
                                            : OrderStatusHelper.statuses.first,
                                        dropdownColor: kSurfaceWhite,
                                        decoration: InputDecoration(
                                          labelText: 'تحديث حالة الطلب',
                                          contentPadding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                            borderSide:
                                                BorderSide(color: statusColor.withOpacity(0.7)),
                                          ),
                                        ),
                                        items: OrderStatusHelper.statuses
                                            .map(
                                              (st) => DropdownMenuItem(
                                                value: st,
                                                child: Text(
                                                  st,
                                                  style: TextStyle(
                                                    color: OrderStatusHelper.getColor(st),
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (val) {
                                          if (val != null) {
                                            _updateOrderStatus(originalIdx, val);
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    ElevatedButton.icon(
                                      onPressed: () => _notifyCustomerWhatsApp(o),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1E6F3B),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                      icon: const Icon(Icons.chat_rounded, size: 18),
                                      label: const Text('إشعار العميل',
                                          style: TextStyle(fontSize: 12.5)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }),
                    ],
                  ),
          ),
          const DeveloperFooter(),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: kSurfaceWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kBorderGold),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10.5, color: kInkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

class DeveloperFooter extends StatelessWidget {
  const DeveloperFooter({super.key});

  Future<void> _openUrl(BuildContext context, Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذّر فتح رابط التواصل')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final waUri = Uri.parse('https://wa.me/$kDeveloperWhatsApp');
    final igUri = Uri.parse(kDeveloperInstagram);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: const BoxDecoration(
        color: kSoftChampagne,
        border: Border(top: BorderSide(color: kBorderGold)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'BASHAR',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: kInkDark,
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () => _openUrl(context, waUri),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: kSurfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kBorderGold),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.chat_rounded, size: 15, color: Color(0xFF1E6F3B)),
                      SizedBox(width: 5),
                      Text(
                        'واتساب',
                        style: TextStyle(
                          color: kInkDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                onTap: () => _openUrl(context, igUri),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: kSurfaceWhite,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kBorderGold),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.camera_alt_outlined, size: 15, color: kDeepGold),
                      SizedBox(width: 5),
                      Text(
                        'انستا',
                        style: TextStyle(
                          color: kInkDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
