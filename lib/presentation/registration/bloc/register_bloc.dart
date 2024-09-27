import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/set_current_userid_use_case.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/registration/register_use_case.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_event.dart';
import 'package:sell_products_flutter/presentation/registration/bloc/register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase registerUseCase;
  final SetCurrentUserIdUseCase setCurrentUserIdUseCase;

  RegisterBloc({required this.registerUseCase, required this.setCurrentUserIdUseCase}) : super(RegisterStateInit()){
    on<RegisterEventDoRegister>(_onRegister);
  }

  RegisterState _setIsLoading(bool isLoading) {
    return RegisterStateLoading(isLoading: isLoading);
  }

  Future<void> _onRegister(RegisterEventDoRegister event, Emitter<RegisterState> emit) async {
    emit(_setIsLoading(true));
    var result = await registerUseCase.call(event.registerDto);
    emit(_setIsLoading(false));
    await result.fold(
      (l) {
        emit(RegisterStateError(message: l.toString()));
      }, 
      (r) async {
        await setCurrentUserIdUseCase.call("141");
        emit(RegisterStateSuccess(registerResponseDto: r));
      }
    );
  }
}