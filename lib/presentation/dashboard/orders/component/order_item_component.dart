import 'package:flutter/material.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';

class OrderItem extends StatelessWidget {
  final OrderDto orderDto;

  const OrderItem({ super.key, required this.orderDto });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[200],
      child: InkWell(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(orderDto.id ?? ""),
                  const SizedBox(width: 25),
                  Text(orderDto.orderDate ?? "")
                ]
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  const Text("Status: "),
                  const SizedBox(width: 25),
                  Text(orderDto.status ?? "")
                ]
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                itemCount: orderDto.listOrderItems?.length ?? 0,
                itemBuilder: (context, index) {
                  return Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(orderDto.listOrderItems?[index].productDescription ?? ""),
                      const SizedBox(width: 25),
                      Text(orderDto.listOrderItems?[index].quantity ?? ""),
                      const SizedBox(width: 25),
                      Text(orderDto.listOrderItems?[index].totalPrice ?? "")
                    ]
                  );
                }
              ),
              const SizedBox(height: 16), 
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  const Text("Total Price:"),
                  const SizedBox(width: 25),
                  Text(orderDto.totalPrice ?? "")
                ]
              )
            ]
          )
        ),
      )
    );
  }
}