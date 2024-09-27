import 'dart:ui';
import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';
import 'package:sell_products_flutter/domain/entity/order/order_item_entity.dart';
import 'package:sell_products_flutter/presentation/common/widgets/counter_widget.dart';
import 'package:sell_products_flutter/presentation/common/widgets/primary_button.dart';

class AddCartDialog extends StatefulWidget {
  final ProductDto productDto;
  final Function(OrderItemDto) addCartCallback;

  const AddCartDialog({ super.key, required this.productDto, required this.addCartCallback});

  @override
  State<AddCartDialog> createState() => _AddCartDialogState();
}

class _AddCartDialogState extends State<AddCartDialog> {
  
  ProductDto? productDto;
  OrderItemEntity? entity;

  @override
  void initState() {
    super.initState();
    productDto = widget.productDto;
    _initEntity();
  }

  _initEntity() {
    entity = OrderItemEntity(
          productId: int.parse( widget.productDto.id ?? "0"), 
          productDescription: widget.productDto.description ?? "", 
          productImageUrl: widget.productDto.imageUrl ?? "", 
          quantity: 0, 
          price: widget.productDto.price ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        backgroundColor: Color.fromARGB(166, 203, 201, 201),
        child: StatefulBuilder(  // You need this, notice the parameters below:
          builder: (BuildContext context, StateSetter setState) {
            return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () { Navigator.pop(context); }, // Image tapped
                        splashColor: Colors.white10, // Splash color over image
                        child: Ink.image(
                          fit: BoxFit.cover, // Fixes border issues
                          width: 35,
                          height: 35,
                          image: const AssetImage(
                            'assets/images/icon_cancel.png',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: CachedNetworkImage(
                        imageUrl: productDto?.imageUrl ?? "",
                        placeholder: (context, url) => const CircularProgressIndicator(),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                        width: 150,
                        height: 150
                      )
                    ),
                    const SizedBox(height: 16), 
                    Text(
                      productDto?.title ?? "",
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    Text(productDto?.description ?? "", style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 16), 
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const Text("Price: ", style: const TextStyle(fontSize: 18)),
                        const SizedBox(width: 25),
                        Text(productDto?.price ?? "", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400))
                      ]
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: SizedBox(
                        width: 146,
                        child: CounterWidget(
                          initNumber: int.parse("0"), 
                          counterCallback: (count) => { 
                            setState(() => entity?.quantity = count)
                            }, 
                          increaseCallback: () => { }, 
                          decreaseCallback: () => { },
                          minNumber: 0),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const Text("Total price: ", style: const TextStyle(fontSize: 18)),
                        const SizedBox(width: 25),
                        Text(entity?.totalPrice ?? "", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400))
                      ]
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      text: "Add To Cart",
                      onClick: () { 
                        var dto = entity?.toDto();
                        if(dto != null) {
                          widget.addCartCallback(dto);
                        }
                        Navigator.pop(context);
                      },
                    )
                  ]
                )
              );
            }
        )
      )
    );
  }
}