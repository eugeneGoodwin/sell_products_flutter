import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/interactor/usecases/user/get_user_use_case.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/bloc/profile_event.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserUseCase getUserUseCase;

  ProfileBloc({required this.getUserUseCase}) : super(ProfileStateInit()){
    on<ProfileEventGetUser>(_onProfile);
  }

  ProfileState _setIsLoading(bool isLoading) {
    return ProfileStateLoading(isLoading: isLoading);
  }

  Future<void> _onProfile(ProfileEventGetUser event, Emitter<ProfileState> emit) async {
    emit(_setIsLoading(true));
    var result = await getUserUseCase.call(event.userId);
    emit(_setIsLoading(false));
    result.fold(
      (l) {
        emit(ProfileStateError(message: l.toString()));
      }, 
      (r) {
       emit(ProfileStateSuccess(userDto: r));
      }
    );
  }
}