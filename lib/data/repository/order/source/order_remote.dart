import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

abstract class OrderRemote {
    Future<List<OrderDto>> getOrders(String token);
    Future<bool> sendOrder(String token, OrderDto orderDto);
}