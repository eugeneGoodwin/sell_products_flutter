import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sell_products_flutter/domain/entity/order/order_entity.dart';
import 'package:sell_products_flutter/domain/entity/order/order_item_entity.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_event.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/bloc/cart_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/component/cart_item_component.dart';
import 'package:sell_products_flutter/presentation/common/widgets/primary_button.dart';

class CartPage extends StatefulWidget {
  final CartBloc cartBloc;

  const CartPage({ super.key, required this.cartBloc });

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool _isLoading = false;
  bool _isEmpty = false;
  OrderEntity? _orderEntity;

  @override
  void initState() {
    super.initState();
    _fetchCart();
  }

  void _handleState(state){
    if(state is CartStateLoading){
      _isLoading = state.isLoading;
    }else if(state is CartStateError){
       _showAlert(state.message);
    }else if(state is CartStateEmpty){
       _isEmpty = true;
    }else if (state is CartStateSuccess){
      _orderEntity = OrderEntity.fromDto(state.order);
    }
  }

  void _fetchCart(){
    widget.cartBloc.add(CartEventGetOrder());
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

   Widget _headerWidget(){
    return Container(
      margin: const EdgeInsets.only(top: 36, left: 16, right: 16),
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(width: 5, color: Colors.orange),
          const SizedBox(width: 16),
          const TextHeader(text: "Cart")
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

  Widget _emptyWidget(){
    return Container(
      margin: const EdgeInsets.only(top: 36, left: 16, right: 16),
      height: 50,
      child: const SafeArea(
        child: Center(
          child: Text("Empty CART"),
        )
      ),
    );
  }

   Widget _listWidget(){
    return Flexible( 
      child: Column(
        children: [
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _orderEntity?.listOrderItems.length ?? 0,
              itemBuilder: (context, index) {
                return CartItem(
                  orderItemEntity: _orderEntity?.listOrderItems[index] ?? OrderItemEntity(productId: 0, productDescription: "", productImageUrl: "", quantity: 0, price: ""),
                  addCartCallback: (OrderItemEntity entity) async {
                    setState(() => _orderEntity?.listOrderItems[index] = entity);
                  }
                );
              }
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.blueGrey.shade100,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Text("Status: "),
                      const SizedBox(width: 25),
                      Text(_orderEntity?.status ?? "")
                    ]
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const Text("Total price: "),
                      const SizedBox(width: 25),
                      Text(_orderEntity?.totalPrice ?? "")
                    ]
                  )
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          const PrimaryButton(
                text: "CHECKOUT",
                onClick: null,
              ),
          const SizedBox(height: 10),
        ]
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CartBloc, CartState>(
        bloc: widget.cartBloc,
        listener: (context, state) {
          _handleState(state);
        },
        builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 16),
                _headerWidget(),
                _isLoading ? _loadingWidget() : (_isEmpty ? _emptyWidget() : _listWidget())
              ],
          );
        },
      )
    );
  }
}