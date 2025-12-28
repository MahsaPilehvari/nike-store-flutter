import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/cart_repository.dart';
import 'package:nike_store/screens/home/home_screen.dart';
import 'package:nike_store/screens/profile/profile_screen.dart';
import 'package:nike_store/screens/shopping_cart/shopping_cart_screen.dart';
import 'package:nike_store/widgets/cart_badge.dart';

class BtmNavIndex {
  BtmNavIndex._();
  static const home = 0;
  static const cart = 1;
  static const profile = 2;
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<int> _routeHistory = [BtmNavIndex.home];

  int selectedIndex = BtmNavIndex.home;

  final GlobalKey<NavigatorState> _homeKey = GlobalKey();
  final GlobalKey<NavigatorState> _profileKey = GlobalKey();
  final GlobalKey<NavigatorState> _cartKey = GlobalKey();

  late final map = {
    BtmNavIndex.home: _homeKey,
    BtmNavIndex.cart: _cartKey,
    BtmNavIndex.profile: _profileKey,
  };

  Future<bool> _onWillPop() async {
    if (map[selectedIndex]!.currentState!.canPop()) {
      map[selectedIndex]!.currentState!.pop();
    } else {
      setState(() {
        _routeHistory.removeLast();
        selectedIndex = _routeHistory.last;
      });
    }
    return false;
  }

  void _handleCartItemsCount() {
    if (AuthRepository.authValueNotifier.value != null) {
      cartRepository.countcartItems();
    } else {
      CartRepository.cartItemsValueNotifier.value = 0;
    }
  }

  @override
  void initState() {
    AuthRepository.authValueNotifier.addListener((_handleCartItemsCount));

    super.initState();
  }

  @override
  void dispose() {
    AuthRepository.authValueNotifier.removeListener(_handleCartItemsCount);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (!didPop) {
          await _onWillPop();
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: selectedIndex,
          children: [
            Navigator(
              key: _homeKey,
              onGenerateRoute: (settings) =>
                  MaterialPageRoute(builder: (context) => HomeScreen()),
            ),
            Navigator(
              key: _cartKey,
              onGenerateRoute: (settings) =>
                  MaterialPageRoute(builder: (context) => ShoppingCartScreen()),
            ),
            Navigator(
              key: _profileKey,
              onGenerateRoute: (settings) =>
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'خانه',
            ),
            BottomNavigationBarItem(
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(CupertinoIcons.cart),
                  Positioned(
                    right: -5,
                    top: -5,
                    child: ValueListenableBuilder<int>(
                      valueListenable: CartRepository.cartItemsValueNotifier,
                      builder: (context, value, child) {
                        return CartBadge(value: value);
                      },
                    ),
                  ),
                ],
              ),
              label: 'سبد خرید',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              label: 'اطلاعات کاربری',
            ),
          ],
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              _routeHistory.add(selectedIndex);
              selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
