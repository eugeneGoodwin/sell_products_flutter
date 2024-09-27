import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/login/login_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/set_current_userid_use_case.dart';
import 'package:sell_products_flutter/presentation/login/bloc/login_event.dart';
import 'package:sell_products_flutter/presentation/login/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final SetCurrentUserIdUseCase setCurrentUserIdUseCase;

  LoginBloc({required this.loginUseCase, required this.setCurrentUserIdUseCase}) : super(LoginStateInit()){
    on<LoginEventDoLogin>(_onLogin);
  }

  LoginState _setIsLoading(bool isLoading) {
    return LoginStateLoading(isLoading: isLoading);
  }

  Future<void> _onLogin(LoginEventDoLogin event, Emitter<LoginState> emit) async {
    emit(_setIsLoading(true));
    var result = await loginUseCase.call(event.loginDto);
    emit(_setIsLoading(false));
    await result.fold(
      (l) {
        emit(LoginStateErrorLogin(message: l.toString()));
      }, 
      (r) async {
        await setCurrentUserIdUseCase.call("141");
        emit(LoginStateSuccessLogin(loginResponseDto: r));
      }
    );
  }
}