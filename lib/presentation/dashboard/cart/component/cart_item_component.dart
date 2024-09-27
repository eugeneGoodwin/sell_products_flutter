
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:sell_products_flutter/domain/entity/order/order_item_entity.dart';
import 'package:sell_products_flutter/presentation/common/widgets/counter_widget.dart';

class CartItem extends StatefulWidget {
  final OrderItemEntity orderItemEntity;
  final Function(OrderItemEntity) addCartCallback;

  const CartItem({ super.key, required this.orderItemEntity, required this.addCartCallback});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState  extends State<CartItem>  {

  OrderItemEntity? orderItemEntity;

  @override
  void initState() {
    super.initState();
    _initEntity();
  }

  _initEntity() {
    orderItemEntity = widget.orderItemEntity;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey.shade100,
      child: InkWell(
        onTap: null,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                flex: 25,
                child: Padding( 
                  padding: const EdgeInsets.only(right: 10),
                  child: Center(
                    child: CachedNetworkImage(
                      imageUrl: orderItemEntity?.productImageUrl ?? "",
                      placeholder: (context, url) => CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                      width: 70,
                      height: 70
                    ),
                  )
                )
              ),
              Expanded(
                flex: 40,
                child: Padding( 
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Id " + (orderItemEntity?.productId.toString() ?? "")),
                      const SizedBox(height: 15),
                      Text(orderItemEntity?.productDescription ?? ""),
                      const SizedBox(height: 15),
                      Text("Total price: " + (orderItemEntity?.totalPrice ?? "")),
                      const SizedBox(height: 15)
                    ],
                  ),
                )
              ),
              Expanded(
                flex: 35,
                child: Center(
                  child: SizedBox(
                    width: 130,
                    child: CounterWidget(
                      initNumber: orderItemEntity?.quantity ?? 0, 
                      counterCallback: (count) { 
                        setState(() => orderItemEntity?.quantity = count);
                        var entity = orderItemEntity;
                        if(entity != null) { widget.addCartCallback(entity); }
                        }, 
                      increaseCallback: () => { }, 
                      decreaseCallback: () => { },
                      minNumber: 0),
                  ),
                )
              )
            ]
          )
        ),
      )
    );
  }
}