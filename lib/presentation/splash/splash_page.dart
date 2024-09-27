import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sell_products_flutter/presentation/navigation/router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({ Key? key }) : super(key: key);

  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  _startSplash() async {
    return Timer(const Duration(seconds: 3), (){
      Navigator.pushReplacementNamed(context, AppRouter.ROUTE_WELCOME);
    });
  }

  @override
  void initState() {
    super.initState();
    _startSplash();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 26),
        child: Center(
          child: Column( 
            mainAxisAlignment: MainAxisAlignment.center, 
              children: <Widget>[  
                Image.asset('assets/images/sell_products_3.png') 
              ],  
            ),  
        )
      ),
    );
  }
}