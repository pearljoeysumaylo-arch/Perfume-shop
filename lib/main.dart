import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'newsstand.dart';
import 'profile.dart';
import 'shop.dart'; 
import 'cart.dart'; 

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      
      child: PerfumeShopApp(),
    )
  );


}


class PerfumeShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfume Shop',
      debugShowCheckedModeBanner: false,  
      theme: ThemeData(
        primarySwatch: Colors.purple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SplashScreen(),
      routes: {
        '/shop': (_) => ShopPage(),
        '/cart': (_) => CartPage(),
        '/news': (_) => NewsstandPage(),
        '/profile': (_) => ProfilePage(),
        '/info': (_) => ShopPage(),
        
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ShopPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?q=80&w=1400&auto=format&fit=crop&ixlib=rb-4.0.3&s=6f6b0f3e5e1a8d1f9b2b1c6c0e4d6b2a',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.black.withOpacity(0.4),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FlutterLogo(size: 80),
                SizedBox(height: 16),
                Text(
                  'Perfume House',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Find your signature scent',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}