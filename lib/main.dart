
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const gold = Color(0xFFD4AF37);
const cream = Color(0xFFFFFCF4);
const dark = Color(0xFF493B20);
const lightGold = Color(0xFFF8F0D9);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const TaksarGoldApp());
}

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
        colorScheme: ColorScheme.fromSeed(seedColor: gold),
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: dark,
          centerTitle: true,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

String usernameEmail(String username) {
  return '${username.trim().toLowerCase()}@taksargold.app';
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();
  bool loading = false;
  bool hidePassword = true;

  Future<void> login() async {
    if (username.text.trim().isEmpty || password.text.isEmpty) {
      message('نام کاربری و رمز عبور را وارد کنید');
      return;
    }

    setState(() => loading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: usernameEmail(username.text),
        password: password.text,
      );

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } on FirebaseAuthException catch (e) {
      message(e.code == 'user-not-found' ||
              e.code == 'invalid-credential'
          ? 'نام کاربری یا رمز عبور اشتباه است'
          : 'ورود انجام نشد: ${e.message ?? e.code}');
    } catch (e) {
      message('خطا در اتصال: $e');
    }

    if (mounted) setState(() => loading = false);
  }

  void message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value)),
    );
  }

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(Icons.workspace_premium,
                    color: gold, size: 85),
                const SizedBox(height: 12),
                const Text(
                  'TAKSAR GOLD',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: dark,
                  ),
                ),
                const Text(
                  'سامانه خدمات دیجیتال و شارژ',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 35),
                TextField(
                  controller: username,
                  decoration: const InputDecoration(
                    labelText: 'نام کاربری',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: password,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'رمز عبور',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () => setState(
                          () => hidePassword = !hidePassword),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: dark,
                    ),
                    onPressed: loading ? null : login,
                    child: loading
                        ? const CircularProgressIndicator()
                        : const Text(
                            'ورود به حساب',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'برای دریافت حساب با مدیریت تماس بگیرید.',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;

  final pages = const [
    DashboardPage(),
    ServicesPage(),
    OrdersPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'TAKSAR GOLD',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          leading: const Icon(Icons.workspace_premium, color: gold),
        ),
        body: pages[selected],
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: lightGold,
          selectedIndex: selected,
          onDestinationSelected: (value) {
            setState(() => selected = value);
          },
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: dark),
                label: 'خانه'),
            NavigationDestination(
                icon: Icon(Icons.grid_view),
                label: 'خدمات'),
            NavigationDestination(
                icon: Icon(Icons.receipt_long),
                label: 'سفارش‌ها'),
            NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'حساب من'),
          ],
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data()
            as Map<String, dynamic>? ?? {};

        final balance = data['balance'] ?? 0;
        final name = data['name'] ?? 'مشتری عزیز';
        final debt = data['debt'] ?? 0;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFF1C5), Color(0xFFFFFFFF)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: gold),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('خوش آمدید، $name',
                      style: const TextStyle(
                          color: dark,
                          fontWeight: FontWeight.bold,
                          fontSize: 19)),
                  const SizedBox(height: 20),
                  const Text('موجودی کیف پول',
                      style: TextStyle(color: dark)),
                  const SizedBox(height: 5),
                  Text('$balance افغانی',
                      style: const TextStyle(
                          fontSize: 27,
                          color: dark,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: infoCard('بدهی', '$debt AFN',
                      Icons.account_balance_wallet),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: infoCard('وضعیت', 'فعال',
                      Icons.verified_user),
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text('خدمات پرطرفدار',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: dark)),
            const SizedBox(height: 12),
            serviceTile(context, 'الماس IMO',
                Icons.diamond, 'IMO'),
            serviceTile(context, 'پابجی UC',
                Icons.sports_esports, 'PUBG'),
            serviceTile(context, 'فری فایر',
                Icons.local_fire_department, 'Free Fire'),
            serviceTile(context, 'شارژ و اینترنت',
                Icons.phone_android, 'Mobile'),
            serviceTile(context, 'کارت هدیه',
                Icons.card_giftcard, 'Gift Cards'),
          ],
        );
      },
    );
  }
}

Widget infoCard(String title, String value, IconData icon) {
  return Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: lightGold),
    ),
    child: Column(
      children: [
        Icon(icon, color: gold, size: 27),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(color: dark)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                color: dark, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}

Widget serviceTile(BuildContext context, String title,
    IconData icon, String service) {
  return Card(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
      side: const BorderSide(color: lightGold),
    ),
    child: ListTile(
      leading: Icon(icon, color: gold, size: 29),
      title: Text(title,
          style: const TextStyle(
              color: dark, fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios,
          size: 15, color: gold),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrderFormPage(service: service),
          ),
        );
      },
    ),
  );
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('انتخاب خدمات',
            style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: dark)),
        serviceTile(context, 'الماس IMO', Icons.diamond, 'IMO'),
        serviceTile(context, 'پابجی UC',
            Icons.sports_esports, 'PUBG'),
        serviceTile(context, 'فری فایر',
            Icons.local_fire_department, 'Free Fire'),
        serviceTile(context, 'شارژ موبایل و اینترنت',
            Icons.phone_android, 'Mobile'),
        serviceTile(context, 'کارت هدیه دیجیتال',
            Icons.card_giftcard, 'Gift Cards'),
      ],
    );
  }
}

class OrderFormPage extends StatefulWidget {
  final String service;
  const OrderFormPage({super.key, required this.service});

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final target = TextEditingController();
  final amount = TextEditingController();
  bool loading = false;

  Future<void> submit() async {
    if (target.text.trim().isEmpty ||
        amount.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تمام معلومات را وارد کنید')),
      );
      return;
    }

    final number = double.tryParse(amount.text.trim());
    if (number == null || number <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('مبلغ معتبر وارد کنید')),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance.collection('orders').add({
        'userId': uid,
        'service': widget.service,
        'target': target.text.trim(),
        'amount': number,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('سفارش ثبت شد و منتظر بررسی است')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ثبت سفارش ناموفق بود: $e')),
      );
    }

    if (mounted) setState(() => loading = false);
  }

  @override
  void dispose() {
    target.dispose();
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('سفارش ${widget.service}')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: target,
                decoration: const InputDecoration(
                  labelText: 'آیدی یا شماره تلفن',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: amount,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'مبلغ یا تعداد',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: dark,
                  ),
                  onPressed: loading ? null : submit,
                  child: Text(loading ? 'لطفاً صبر کنید' : 'ثبت سفارش'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('خطا در دریافت سفارش‌ها'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('هنوز سفارشی ثبت نشده است'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data =
                  docs[index].data() as Map<String, dynamic>;
              return Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(Icons.receipt_long, color: gold),
                  title: Text(data['service'] ?? 'سفارش'),
                  subtitle: Text(
                    'مقدار: ${data['amount']} - وضعیت: ${data['status']}',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Icon(Icons.account_circle, color: gold, size: 85),
          const SizedBox(height: 12),
          const Center(
            child: Text('حساب کاربری',
                style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: dark)),
          ),
          const SizedBox(height: 15),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.person, color: gold),
              title: const Text('شناسه حساب'),
              subtitle: Text(user?.uid ?? ''),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: dark,
            ),
            icon: const Icon(Icons.logout),
            label: const Text('خروج از حساب'),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
