
import 'package:flutter/material.dart';

void main() {
  runApp(const TaksarGoldApp());
}

const Color gold = Color(0xFFD4AF37);
const Color cream = Color(0xFFFFFCF4);
const Color dark = Color(0xFF493B20);

class TaksarGoldApp extends StatelessWidget {
  const TaksarGoldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TAKSAR GOLD',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          surface: cream,
        ),
        fontFamily: 'Roboto',
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainPage(),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<String> titles = [
    'خانه',
    'خدمات',
    'سفارش‌ها',
    'حساب من',
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.workspace_premium, color: gold, size: 30),
            SizedBox(width: 8),
            Text(
              'تکسار طلایی',
              style: TextStyle(
                color: dark,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showMessage('بخش اعلان‌ها به‌زودی فعال می‌شود'),
            icon: const Icon(Icons.notifications_outlined, color: dark),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          homePage(),
          servicesPage(),
          simplePage('سفارش‌های من', Icons.receipt_long),
          simplePage('حساب کاربری', Icons.person_outline),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFF0C2),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: dark),
            label: 'خانه',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view),
            label: 'خدمات',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'سفارش‌ها',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'حساب من',
          ),
        ],
      ),
    );
  }

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'خوش آمدید 👋',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'به فروشگاه دیجیتال تکسار طلایی خوش آمدید',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),

        // Wallet card
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF4D77B), Color(0xFFD4AF37)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.account_balance_wallet_outlined,
                      color: dark, size: 25),
                  SizedBox(width: 8),
                  Text(
                    'موجودی کیف پول',
                    style: TextStyle(
                      color: dark,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                '۰ افغانی',
                style: TextStyle(
                  color: dark,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => showMessage(
                    'اتصال کیف پول و پرداخت در مرحله بعد انجام می‌شود',
                  ),
                  icon: const Icon(Icons.add, color: dark),
                  label: const Text(
                    'افزایش موجودی',
                    style: TextStyle(color: dark),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: dark),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Statistics
        Row(
          children: [
            Expanded(
              child: statCard('فروش امروز', '۰', Icons.trending_up),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: statCard('سود امروز', '۰', Icons.payments_outlined),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: statCard('بدهی', '۰', Icons.money_off),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: statCard('سفارش‌ها', '۰', Icons.shopping_bag_outlined),
            ),
          ],
        ),

        const SizedBox(height: 25),
        sectionTitle('خدمات پرطرفدار'),
        const SizedBox(height: 12),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.35,
          children: [
            serviceCard('الماس IMO', Icons.diamond, () {
              showMessage('بخش خرید الماس IMO به‌زودی فعال می‌شود');
            }),
            serviceCard('PUBG UC', Icons.sports_esports, () {
              showMessage('بخش PUBG به‌زودی فعال می‌شود');
            }),
            serviceCard('Free Fire', Icons.local_fire_department, () {
              showMessage('بخش Free Fire به‌زودی فعال می‌شود');
            }),
            serviceCard('شارژ و اینترنت', Icons.phone_android, () {
              showMessage('بخش شارژ و اینترنت به‌زودی فعال می‌شود');
            }),
            serviceCard('کارت هدیه', Icons.card_giftcard, () {
              showMessage('بخش کارت هدیه به‌زودی فعال می‌شود');
            }),
            serviceCard('حواله پول', Icons.send, () {
              showMessage('حواله پس از اتصال به شرکت مجاز فعال می‌شود');
            }),
          ],
        ),

        const SizedBox(height: 22),
        sectionTitle('دسترسی سریع'),
        const SizedBox(height: 12),
        quickButton(
          Icons.support_agent,
          'ارتباط با پشتیبانی',
          () => showMessage('راه ارتباطی پشتیبانی بعداً تنظیم می‌شود'),
        ),
        const SizedBox(height: 10),
        quickButton(
          Icons.receipt_long,
          'مشاهده سفارش‌ها',
          () => setState(() => selectedIndex = 2),
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'TAKSAR GOLD • تکسار طلایی',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget servicesPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'تمام خدمات',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: dark,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'خدمات دیجیتال تکسار طلایی',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        serviceCard('الماس IMO', Icons.diamond,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('PUBG UC', Icons.sports_esports,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('Free Fire', Icons.local_fire_department,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('شارژ موبایل', Icons.phone_android,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('بسته اینترنت', Icons.wifi,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('کارت هدیه', Icons.card_giftcard,
            () => showMessage('به‌زودی فعال می‌شود')),
        serviceCard('حواله پول', Icons.send,
            () => showMessage('نیازمند همکاری با شرکت مجاز است')),
      ],
    );
  }

  Widget simplePage(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 65, color: gold),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'این بخش در مرحله بعد تکمیل می‌شود',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFF0E6CC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: gold, size: 25),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: dark,
      ),
    );
  }

  Widget serviceCard(
      String title, IconData icon, VoidCallback onTap) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: Color(0xFFF0E6CC)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(17),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: gold, size: 29),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: dark,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios,
                  size: 13, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  Widget quickButton(
      IconData icon, String title, VoidCallback onTap) {
    return Card(
      color: Colors.white,
      elevation: 0,
      child: ListTile(
        leading: Icon(icon, color: gold),
        title: Text(title, style: const TextStyle(color: dark)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: onTap,
      ),
    );
  }
}
