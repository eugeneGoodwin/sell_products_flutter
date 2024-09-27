import 'package:flutter/material.dart';
import 'package:sell_products_flutter/di/injection/injection.dart';
import 'package:sell_products_flutter/presentation/dashboard/profile/profile_page.dart';
import 'package:sell_products_flutter/presentation/dashboard/cart/cart_page.dart';
import 'package:sell_products_flutter/presentation/dashboard/catalog/catalog_page.dart';
import 'package:sell_products_flutter/presentation/dashboard/orders/orders_page.dart';

class DashboardPage extends StatefulWidget {

  const DashboardPage({super.key});

  @override
  _DashboardPageState createState() => _DashboardPageState();

}

class _DashboardPageState extends State<DashboardPage> {

  final List<Widget> _pages = [
    CatalogPage(
      key: const PageStorageKey('CatalogPage'),
      catalogBloc: getIt.get()
    ),
    CartPage(
      key: const PageStorageKey('CartPage'),
      cartBloc: getIt.get()
    ),
    OrdersPage(
      key: const PageStorageKey('OrdersPage'),
      ordersBloc: getIt.get()
    ),
    ProfilePage(
      key: const PageStorageKey('ProfilePage'),
      profileBloc: getIt.get()
    ),
  ];

  int _selectedIndex = 0;

  final PageStorageBucket bucket = PageStorageBucket();

  @override
  void initState() {
    super.initState();
  }

  void _onBottomNavSelected(index){
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
    canPop: false,
    child: Scaffold(
        body: PageStorage(
          bucket: bucket,
          child: _pages[_selectedIndex],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.grey[300],
          unselectedItemColor: Colors.grey[600],
          selectedItemColor: Colors.blue[600],
          onTap: _onBottomNavSelected,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: "Catalog"
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.wallet),
              label: "Cart"
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory),
              label: "Orders"
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"
            )
          ],
        ),
      )
    );
  }
}