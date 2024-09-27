import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_middle.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_event.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_state.dart';

class ProfilePage extends StatefulWidget {
  final ProfileBloc profileBloc;

  const ProfilePage({ super.key, required this.profileBloc });

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isLoading = false;
  UserDto? userDto;

  @override
  void initState() {
    super.initState();
    _getUser();
  }

  void _handleState(state){
    if(state is ProfileStateLoading){
      _isLoading = state.isLoading;
    }else if(state is ProfileStateError){
       _showAlert(state.message);
    }else if (state is ProfileStateSuccess){
      userDto = state.userDto;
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

  void _getUser(){
    widget.profileBloc.add(ProfileEventGetUser(userId: "1"));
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
          const TextHeader(text: "Profile")
        ],
      ),
    );
  }

  Widget _loadingWidget(){
    return Center(
      child: Container(
        child: const CircularProgressIndicator(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ProfileBloc, ProfileState>(
        bloc: widget.profileBloc,
        listener: (context, state) {
          _handleState(state);
        },
        builder: (context, state) {
          return  _isLoading ? _loadingWidget() : Stack(
            children: <Widget>[
              Positioned( //The align widget
                top: 24,
                left: 12,
                child: _headerWidget()
              ),
              Container(
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 36),
                    Image.asset(
                      'assets/images/profile.png',
                      width: 135,
                      height: 135,),
                    const SizedBox(height: 30),
                    TextMiddle(text: userDto?.name ?? ""),
                    const SizedBox(height: 12),
                    TextMiddle(text: userDto?.surname ?? ""),
                    const SizedBox(height: 55),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox(width: 25),
                        Image.asset(
                          'assets/images/icon_email.png',
                          width: 35,
                          height: 35,),
                        const SizedBox(width: 28),
                        Text(userDto?.email ?? "", style: const TextStyle(fontSize: 18))
                      ]
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox(width: 25),
                        Image.asset(
                          'assets/images/icon_location.png',
                          width: 35,
                          height: 35,),
                        const SizedBox(width: 28),
                        Text(userDto?.location ?? "", style: const TextStyle(fontSize: 18))
                      ]
                    )
                  ],
                )
              )
            ],
          );
        }
      )
    );
  }
}