import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/favotite_manager.dart';
import 'package:nike_store/data/repository/auth_repository.dart';
import 'package:nike_store/data/repository/cart_repository.dart';
import 'package:nike_store/resources/shared_preferences_manager.dart';
import 'package:nike_store/screens/main_screen.dart';
import 'package:nike_store/screens/shopping_cart/bloc/shopping_cart_bloc.dart';

void main() async {
  await FavoriteManager.init();
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesManager().init();
  await AuthRepository.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShoppingCartBloc(cartRepository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Nike Store',
        theme: ThemeData(
          scaffoldBackgroundColor: Color.fromARGB(255, 250, 250, 250),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: const Color.fromARGB(255, 207, 203, 203),
                width: 1,
              ),
            ),
          ),
        ),
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: MainScreen(),
        ),
      ),
    );
  }
}
