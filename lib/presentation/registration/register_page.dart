import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/dto/registration/register_dto.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/email_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/min_length_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/rules/no_empty_rule.dart';
import 'package:sell_products_flutter/presentation/common/validations/validation.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_bloc.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_event.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_state.dart';
import 'package:sell_products_flutter/presentation/navigation/router.dart';
import 'package:sell_products_flutter/presentation/common/widgets/primary_button.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';

class RegisterPage extends StatefulWidget {
  final RegisterBloc registerBloc;

  const RegisterPage({ super.key, required this.registerBloc });

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool _isLoading = false;
  bool _isObscurePassword = true;
  bool _isObscureConfirmPassword = true;
  final _formKey = GlobalKey<FormState>();
  final _nameInputController = TextEditingController();
  final _emailInputController = TextEditingController();
  final _passwordInputController = TextEditingController();
  final _passwordConfirmInputController = TextEditingController();


  void _handleState(state){
    if(state is RegisterStateLoading){
      _isLoading = state.isLoading;
    }else if(state is RegisterStateSuccess){
      Navigator.pushNamedAndRemoveUntil(context, AppRouter.ROUTE_DASHBOARD, (r) => false);
    }else if(state is RegisterStateError){
      _showAlert(state.message);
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

  void _doRegister(){
    if(_formKey.currentState!.validate()){
      String name = _nameInputController.text.toString().trim();
      String email = _emailInputController.text.toString().trim();
      String password = _passwordInputController.text.toString().trim();
      String confirmPassword = _passwordConfirmInputController.text.toString().trim();
      RegisterDto req = RegisterDto(username: name, email: email, password: password, confirmPassword: confirmPassword);
      widget.registerBloc.add(RegisterEventDoRegister(registerDto: req));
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
          const TextHeader(text: "Registration")
        ],
      ),
    );
  }

  Widget _loadingBar(){
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: LinearProgressIndicator(
        value: _isLoading ? null : 0,
      ),
    );
  }

  Widget _signUpForm(){
    Validation nameValidation = Validation()
        .addRule(NoEmptyRule(errorMessage: "Name cannot be empty"))
        .addRule(MinLengthRule(errorMessage: "Name must have at least 4 characters", minLength: 4));
    Validation emailValidation = Validation().addRule(EmailRule(errorMessage: "Email is not correct format"));
    Validation passwordValidation = Validation().addRule(MinLengthRule(errorMessage: "Password must have at least 6 characters", minLength: 6));
    Validation confirmPasswordValidation = Validation().addRule(MinLengthRule(errorMessage: "Confirm Password must have at least 6 characters", minLength: 6));

    return Container(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameInputController,
              decoration: const InputDecoration(
                hintText: "Name"
              ),
              validator: (v) {
                return nameValidation.validate(v);
              },
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: _emailInputController,
              decoration: const InputDecoration(
                hintText: "Email"
              ),
              validator: (v){
                return emailValidation.validate(v);
              },
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: _passwordInputController,
              decoration: InputDecoration(
                hintText: "Password",
                suffix: InkWell(
                  onTap: () {
                    setState(() {
                      _isObscurePassword = !_isObscurePassword;
                    });
                  },
                  child: _isObscurePassword ? const Icon(Icons.visibility_off) : const Icon(Icons.visibility),
                )
              ),
              obscureText: _isObscurePassword,
              validator: (v){
                return passwordValidation.validate(v);
              },
            ),

            const SizedBox(height: 25),

            TextFormField(
              controller: _passwordConfirmInputController,
              decoration: InputDecoration(
                hintText: "Confirm Password",
                suffix: InkWell(
                  onTap: () {
                    setState(() {
                      _isObscureConfirmPassword = !_isObscureConfirmPassword;
                    });
                  },
                  child: _isObscureConfirmPassword ? const Icon(Icons.visibility_off) : const Icon(Icons.visibility),
                )
              ),
              obscureText: _isObscureConfirmPassword,
              validator: (v){
                return confirmPasswordValidation.validate(v);
              },
            ),

            const SizedBox(height: 58),

            PrimaryButton(text: "Register", onClick: _isLoading ? null : _doRegister)
          ],
        )
      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: BlocConsumer<RegisterBloc, RegisterState>(
              bloc: widget.registerBloc,
              listener: (context, state) => {
                _handleState(state)
              },
              builder: (context, state){
                return Column(
                  children: [
                    _headerWidget(),
                    _loadingBar(),
                    _signUpForm()
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}