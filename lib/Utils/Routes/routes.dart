import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mvvm/Utils/Routes/routes_name.dart';
import 'package:flutter_mvvm/View/home_screen.dart';
import 'package:flutter_mvvm/View/login_view.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RoutesName.home:
        return MaterialPageRoute(builder: (context) => HomeScreen(),);

      case RoutesName.login:
        return MaterialPageRoute(builder: (context) => LoginView(),);

      default:
        return MaterialPageRoute(builder: (_) {
          return Scaffold(
            body: Center(child: Text('No routes defined')),
          );
        },);
    }

  }
}
