import 'package:flutter/material.dart';
import 'package:news_app/core/modules/pages/splash_view.dart';
import 'package:news_app/core/routes/page_routes_name.dart';

import '../modules/home/pages/home_view.dart';


abstract class AppRouter {

  static Route<dynamic> onGenerateRoute(RouteSettings settings ){
    switch(settings.name){
      case PageRoutesName.initial:
        return MaterialPageRoute(builder: (context)=> const SplashView());

      case PageRoutesName.home:
        return MaterialPageRoute(builder: (context)=> const HomeView());

      default:
        return MaterialPageRoute(builder: (context)=> const SplashView());




    }


  }


}