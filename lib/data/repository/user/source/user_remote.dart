import 'package:sell_products_flutter/domain/dto/user/user_dto.dart';

abstract class UserRemote {
    Future<UserDto> getUser(String token, String userId);
}