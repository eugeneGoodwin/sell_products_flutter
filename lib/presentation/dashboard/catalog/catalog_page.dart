import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sell_products_flutter/domain/dto/order/order_item_dto.dart';

import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';
import 'package:sell_products_flutter/domain/dto/product/product_dto.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_event.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/bloc/catalog_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/component/add_cart_dialog.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/component/catalog_item_component.dart';

class CatalogPage extends StatefulWidget {
  final CatalogBloc catalogBloc;

  const CatalogPage({ super.key, required this.catalogBloc });

  @override
  _CatalogPageState createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  bool _isLoading = false;
  final _products = <ProductDto>[];
  int counter = 0;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  void _handleState(state){
    if(state is CatalogStateLoading){
      _isLoading = state.isLoading;
    }else if(state is CatalogStateError){
       _showAlert(state.message);
    }else if (state is CatalogStateSuccess){
      _products.clear();
      _products.addAll(state.products);
      _products.addAll(state.products);
    }
  }

  void _fetchProducts(){
    widget.catalogBloc.add(CatalogEventGetProducts());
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
  void _showGlassAddCartDialog(ProductDto dto, Function(OrderItemDto) addCartCallback) {
    showCupertinoDialog(
      context: context, 
      builder: (context) {
        return AddCartDialog(productDto: dto, addCartCallback: addCartCallback);
      }
    );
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
          const TextHeader(text: "Catalog")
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

  Widget _listWidget(){
    return Flexible(
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        physics: const ClampingScrollPhysics(),
        itemCount: _products.length,
        itemBuilder: (context, index) {
          return ProductItem(
            productDto: _products[index],
            click: () async {
              _showGlassAddCartDialog(_products[index], (OrderItemDto item) => {
                widget.catalogBloc.add(CatalogEventAddCart(item: item))
              });
            }
          );
        }
      )
    ); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CatalogBloc, CatalogState>(
        bloc: widget.catalogBloc,
        listener: (context, state) {
          _handleState(state);
        },
        builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 16),
                _headerWidget(),
                _isLoading ? _loadingWidget() : _listWidget()
              ],
          );
        },
      )
    );
  }
}