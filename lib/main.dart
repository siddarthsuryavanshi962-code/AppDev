import 'package:flutter/material.dart';
//import 'package:scrren_cart/datasave.dart';
//import 'package:scrren_cart/demo.dart';
//import 'package:scrren_cart/book_detail_page.dart';
//import 'package:scrren_cart/fav.dart';
//import 'package:scrren_cart/first.dart';
//import 'package:google_fonts/google_fonts.dart';
//import 'package:scrren_cart/home.dart';
// import 'package:scrren_cart/login.dart';
// import 'package:scrren_cart/save.dart';
// import 'package:scrren_cart/search.dart';
//import 'package:scrren_cart/shopping_bag.dart';
// import 'package:scrren_cart/ss1.dart';
// import './search_functionality.dart';
// import 'package:scrren_cart/signup.dart';
// import 'dart:developer';
// import './ss.dart';
// import './bookspage.dart';
// import './save.dart';
// import './order_details_page.dart';

//import 'package:flutter/material.dart';
import 'package:scrren_cart/splash_screen.dart';
//import './showCustomSnackbar.dart';

import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:scrren_cart/signup.dart';
// import './animated.dart';
// import 'package:google_fonts/google_fonts.dart';
// import './shopingba.dart';
// import './optionspage.dart';
// import 'package:scrren_cart/appcolor.dart';
// import 'package:scrren_cart/fav.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// //import 'package:scrren_cart/login.dart';
// import 'package:scrren_cart/splash_screen.dart';

//import './optionspage.dart';
// import './ss1.dart';
// import 'book_detail_page.dart';
// //import './signup.dart';
// import './login.dart';
//import './fav.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyCIHA0hW4ZllfP2nq9hosaqsDtmRCWZLss",
      appId: "1:550488655642:android:3292a1090d5683ec3ecea3",
      messagingSenderId: "550488655642",
      projectId: "bookrentapp-beff5",
      storageBucket: "bookrentapp-beff5.firebasestorage.app",
    ),
  );

  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override 
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      
    );
  }
}
