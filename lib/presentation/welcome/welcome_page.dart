import 'package:flutter/material.dart';

import 'package:sell_products_flutter/presentation/common/widgets/primary_button.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';
import 'package:sell_products_flutter/presentation/navigation/router.dart';

class WelcomePage extends StatelessWidget {

  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildWelcomeForm(context),
    );
  }

  Widget _buildWelcomeForm(BuildContext context){
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 26),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 26),

                Image.asset('assets/images/sell_products_3.png'),

                const SizedBox(height: 126),

                const TextHeader(text: "Welcome To SellProducts"),

                const SizedBox(height: 16),

                const TextHeader(text: "Login or register in App"),

                const SizedBox(height: 79),

                PrimaryButton(
                  text: "Login",
                  onClick:() { Navigator.pushReplacementNamed(context, AppRouter.ROUTE_LOGIN); } ,
                ),

                const SizedBox(height: 26),

                PrimaryOutlinedButton(
                  text: "Registration",
                  onClick:() { Navigator.pushReplacementNamed(context, AppRouter.ROUTE_REGISTER); } ,
                ),
              ],
            ),
          )
        )
      )
    );
  }
}