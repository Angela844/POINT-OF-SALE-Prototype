import 'package:flutter/material.dart';
import 'package:pos_project/views/cart_display.dart';
import 'package:pos_project/views/offline_queue.dart';
import 'package:pos_project/views/payment.dart';
import 'package:pos_project/views/product_listings.dart';
import 'package:pos_project/views/receipt.dart';
import 'package:pos_project/views/report_dashboard.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/cart_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CartService().init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mpepo POS System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA), // soft professional background
        primaryColor: const Color(0xFF3B4CCA), // deep indigo
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3B4CCA),
        ).copyWith(
          secondary: const Color(0xFF00C853), // green accent for highlights
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          const TextTheme(
            bodyMedium: TextStyle(color: Colors.black87),
            bodySmall: TextStyle(color: Colors.grey),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3B4CCA),
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3B4CCA),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF3B4CCA),
          foregroundColor: Colors.white,
        ),
      ),

      // Define navigation routes
      routes: {
        '/product': (context) => const ProductListings(),
        '/cart': (context) => const CartDisplay(),
        '/payment': (context) => const Payment(),
        '/receipt': (context) => const Receipt(),
        '/report': (context) => const ReportDashboard(),
        '/offline': (context) => const OfflineQueue(),
      },
      home: const ProductListings(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Username',
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/product');
                },
                child: const Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
