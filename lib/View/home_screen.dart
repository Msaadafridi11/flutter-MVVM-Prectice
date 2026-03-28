import 'package:flutter/material.dart';
import 'package:flutter_mvvm/Utils/ulits.dart';
import 'dart:ui';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: TextButton(onPressed: () {
              Utils.flushBarErrorMessage('hello', context);
              Utils.snackBar('is this snackBar working', context);
              Utils.toastMessage('is this moving');
              // Navigator.pushNamed(context, RoutesName.login);
            }, child: Text('Click to navigate',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),)),
          )

        ],
      ),
    );
  }
}

