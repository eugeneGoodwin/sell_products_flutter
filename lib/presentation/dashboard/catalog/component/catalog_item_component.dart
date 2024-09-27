import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';

class ProductItem extends StatelessWidget {
  final ProductDto productDto;
  final VoidCallback? click;
  const ProductItem({ super.key, required this.productDto, required this.click });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueGrey.shade200,//grey[300]
      child: InkWell(
        onTap: click,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              CachedNetworkImage(
                imageUrl: productDto.imageUrl ?? "",
                placeholder: (context, url) => const CircularProgressIndicator(),
                errorWidget: (context, url, error) => const Icon(Icons.error),
                width: 70,
                height: 70
              ),
              const SizedBox(width: 16), 
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productDto.title ?? "",
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                    ),
                    Text(productDto.description ?? "")
                  ],
                ),
                Expanded(
                  child: Text(
                    productDto.price ?? "",
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 16),
                    textAlign: TextAlign.end)
                )
            ]
          )
        ),
      )
    );
  }
}