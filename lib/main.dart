import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart'; // UNCOMMENT THIS
import 'firebase_options.dart'; // UNCOMMENT THIS - make sure this file exists

// Screens
import 'screens/dashboard_screen.dart';
import 'screens/tenant_management_screen.dart';
import 'screens/rent_finance_screen.dart';
import 'screens/repairs_screen.dart';
import 'screens/property_screen.dart';

// Providers
import 'providers/property_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ADD THIS
  await Firebase.initializeApp( // ADD THIS
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SmartStayApp());
}

class SmartStayApp extends StatelessWidget {
  const SmartStayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PropertyProvider(),
      child: MaterialApp(
        title: 'SmartStay',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          primaryColor: const Color(0xFF2E86AB),
          scaffoldBackgroundColor: const Color(0x0ff5f7fa),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Color(0xFF333333),
            elevation: 1,
          ),
        ),
        home: const MainNavigationScreen(),
        debugShowCheckedModeBanner: false,
      ),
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
    const DashboardScreen(),
    const TenantManagementScreen(),
    const RentFinanceScreen(),
    const RepairsScreen(),
    const PropertyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Tenants'),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Finance'),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Repairs'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Properties'),
        ],
      ),
    );
  }
}