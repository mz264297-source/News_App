import 'package:flutter/material.dart';
import 'package:news_app/core/routes/app_router.dart';
import 'package:news_app/core/routes/page_routes_name.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontSize: 20,
        fontWeight: FontWeight.w500,
          color: Color(0xFF171717),
        ),
      ),
      ),
      initialRoute: PageRoutesName.initial,
      onGenerateRoute: AppRouter.onGenerateRoute,
      debugShowCheckedModeBanner: false,
      navigatorKey:navigatorKey ,
    );
  }
}
