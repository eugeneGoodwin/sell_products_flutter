import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sell_products_flutter/domain/dto/order/order_dto.dart';
import 'package:sell_products_flutter/presentation/common/widgets/text_header.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_bloc.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_event.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/bloc/orders_state.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/component/order_item_component.dart';

class OrdersPage extends StatefulWidget {
  final OrdersBloc ordersBloc;

  const OrdersPage({ super.key, required this.ordersBloc });

  @override
  _OrdersPageState createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  bool _isLoading = false;
  final _orders = <OrderDto>[];

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  void _handleState(state){
    if(state is OrdersStateLoading){
      _isLoading = state.isLoading;
    }else if(state is OrdersStateError){
       _showAlert(state.message);
    }else if (state is OrdersStateSuccess){
      _orders.clear();
      _orders.addAll(state.orders);
    }
  }

  void _fetchOrders(){
    widget.ordersBloc.add(OrdersEventGetOrders());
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
          const TextHeader(text: "Orders")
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
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          return OrderItem(
            orderDto: _orders[index]
          );
        }
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<OrdersBloc, OrdersState>(
        bloc: widget.ordersBloc,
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