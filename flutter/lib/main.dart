import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const ProjectWayApp());
}

class ProjectWayApp extends StatelessWidget {
  const ProjectWayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسار المشاريع',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'SA'),
      supportedLocales: const [Locale('ar', 'SA')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        fontFamily: 'Changa',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B4DF5),
          primary: const Color(0xFF0B4DF5),
          secondary: const Color(0xFF1C2539),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreenPlaceholder(),
    const ServicesScreenPlaceholder(),
    const BookingFormPlaceholder(),
    const MyBookingsPlaceholder(),
    const ContactScreenPlaceholder(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (idx) => setState(() => _currentIndex = idx),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0B4DF5),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'خدماتنا'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'حجز موعد'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'حجوزاتي'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_phone), label: 'تواصل'),
        ],
      ),
    );
  }
}

// Placeholders for modular screens
class HomeScreenPlaceholder extends StatelessWidget {
  const HomeScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('شركة مسار المشاريع')),
      body: const Center(child: Text('الرئيسية - مسار المشاريع بالرياض')),
    );
  }
}

class ServicesScreenPlaceholder extends StatelessWidget {
  const ServicesScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('خدماتنا')),
      body: const Center(child: Text('قائمة خدمات التصميم والتشطيبات والتأثيث')),
    );
  }
}

class BookingFormPlaceholder extends StatelessWidget {
  const BookingFormPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حجز موعد جديد')),
      body: const Center(child: Text('نموذج اختيار الموعد والمكان والمعاينة')),
    );
  }
}

class MyBookingsPlaceholder extends StatelessWidget {
  const MyBookingsPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حجوزاتي ومواعيدي')),
      body: const Center(child: Text('تتبع المواعيد والتذاكر')),
    );
  }
}

class ContactScreenPlaceholder extends StatelessWidget {
  const ContactScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تواصل معنا')),
      body: const Center(child: Text('المقر الرئيسي، الهاتف، والواتساب')),
    );
  }
}
