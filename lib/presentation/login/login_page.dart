import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/dto/login/login_dto.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/email_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/min_length_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/no_empty_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/validation.dart';
import 'package:sell_products_flutter/presentation/navigation/router.dart';
import 'package:sell_products_flutter/presentation/login/bloc/login_bloc.dart';
import 'package:sell_products_flutter/presentation/login/bloc/login_event.dart';
import 'package:sell_products_flutter/presentation/login/bloc/login_state.dart';
import 'package:sell_products_flutter/presentation/common/widgets/primary_button.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';

class LoginPage extends StatefulWidget {
  final LoginBloc loginBloc;
  const LoginPage({super.key, required this.loginBloc});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _isShowPassword = false;
  final _formKey = GlobalKey<FormState>();
  final _emailTextFieldController = TextEditingController();
  final _passwordTextFieldController = TextEditingController();


  void _handleState(state){
    if(state is LoginStateSuccessLogin){
      Navigator.pushReplacementNamed(context, AppRouter.ROUTE_DASHBOARD);
    }else if(state is LoginStateErrorLogin){
      _showAlert(state.message);
    }else if(state is LoginStateLoading){
      _isLoading = state.isLoading;
    }
  }

  void _showAlert(String message){
    showCupertinoDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: const Text("OK")
            )
          ],
        );
      }
    );
  }


  void _doLogin(){
    if (_formKey.currentState!.validate()) {
      String email = _emailTextFieldController.text.toString().trim();
      String password = _passwordTextFieldController.text.toString().trim();
      widget.loginBloc.add(LoginEventDoLogin(loginDto: LoginDto(username: email, password: password)));
    }
  }

  Widget _headerWidget(){
    return Container(
      margin: const EdgeInsets.only(top: 36, left: 16, right: 16),
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(width: 5, color: Colors.orange),
          const SizedBox(width: 16),
          const TextHeader(text: "Login")
        ],
      ),
    );
  }

  Widget _loadingBar(){
    return Container(
      margin: const EdgeInsets.only(top: 24, bottom: 28, left: 16, right: 16),
      child: LinearProgressIndicator(
        value: _isLoading ? null : 0,
        color: Colors.blue,
      ),
    );
  }

  Widget _signInForm(){
    Validation emailValidation = Validation().addRule(EmailRule(errorMessage: "Email is not correct format"));
    Validation passwordValidation = Validation().addRule(MinLengthRule(errorMessage: "Password must have at least 6 characters", minLength: 6));
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 25),
            TextFormField(
              controller: _emailTextFieldController,
              decoration: const InputDecoration(
                hintText: "Email",
              ),
              validator: (value) {
                return emailValidation.validate(value);
              },
            ),

            const SizedBox(height: 25),

            TextFormField(
              obscureText: !_isShowPassword,
              controller: _passwordTextFieldController,
              decoration: InputDecoration(
                hintText: "Password",
                suffixIcon: InkWell(
                  onTap: () => {
                    setState(() {
                      _isShowPassword = !_isShowPassword;
                    })
                  },
                  child: _isShowPassword ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
                )
              ),
              validator: (value) {
                return passwordValidation.validate(value);
              },
            ),

            const SizedBox(height: 68),
            
            PrimaryButton(
              text: "Login",
              onClick: _isLoading ? null : _doLogin,
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              child: BlocConsumer<LoginBloc, LoginState>(
                bloc: widget.loginBloc,
                listener: (context, state){
                  _handleState(state);
                },
                builder: (context, state) {
                  return Column(
                    children: [
                      _headerWidget(),
                      _loadingBar(),
                      _signInForm()
                    ],
                );
                },
              )
            )
          )
      )
    );
  }
}