import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_shopping_app/data/repositories/stock_repository.dart';
import 'package:my_shopping_app/logic/cubits/favourite_cubit.dart';
import 'package:my_shopping_app/logic/cubits/stock_cubit.dart';
import 'package:my_shopping_app/presentation/screens/favourite_screen.dart';
import 'package:my_shopping_app/presentation/screens/notification_screen.dart';
import 'package:my_shopping_app/presentation/screens/profile_screen.dart';
import 'package:my_shopping_app/presentation/screens/settings_screen.dart';
import 'package:my_shopping_app/presentation/screens/stock_screen.dart';

import 'data/models/product.dart';
import 'data/prefs/SharedPrefsHelper.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/product_repository.dart';
import 'logic/cubits/auth_cubit.dart';
import 'logic/cubits/cart_cubit.dart';
import 'logic/cubits/product_cubit.dart';
import 'logic/cubits/profile_cubit.dart';
import 'logic/cubits/splash_cubit.dart';
import 'presentation/screens/cart_details_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/product_detail_screen.dart';
import 'presentation/screens/product_list_screen.dart';
import 'presentation/screens/razor_pay_screen.dart';
import 'presentation/screens/signup_screen.dart';
import 'presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsHelper.init();
  runApp(const MyApp());
}

final _authRepository = AuthRepository();
final _productRepository = ProductRepository();
final _stockRepository = StockRepository();

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SplashCubit(_authRepository)..checkAuth()),
        BlocProvider(create: (_) => AuthCubit(_authRepository)),
        BlocProvider(create: (_) => ProductCubit(_productRepository)),
        BlocProvider(create: (_) => CartCubit()),
        BlocProvider(create: (_) => ProfileCubit(_productRepository)),
        BlocProvider(create: (_) => FavouriteCubit(_productRepository)),
        BlocProvider(create: (_) => StockCubit(_stockRepository))
      ],
      child: AppRouter(),
    );
  }
}

class AppRouter extends StatelessWidget {
  AppRouter({Key? key}) : super(key: key);

  final GoRouter _router = GoRouter(
    //initialLocation: '/splash',
    initialLocation: '/stock',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) =>
            SplashScreen(onAuthenticated: () => context.go('/products'), onUnauthenticated: () => context.go('/login')),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) =>
            LoginScreen(onLoginSuccess: () => context.go('/products'), onSignupTap: () => context.go('/signup')),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) =>
            SignupScreen(onSignupSuccess: () => context.go('/login'), onLoginTap: () => context.go('/login')),
      ),
      GoRoute(
        path: '/products',
        builder: (context, state) =>
            ProductListScreen(onProductTap: (product) => context.go('/products/detail', extra: product)),
        routes: [
          GoRoute(
            path: 'detail',
            builder: (context, state) {
              final product = state.extra as Product?;
              if (product == null) {
                return const Scaffold(body: Center(child: Text('No product selected')));
              }
              return ProductDetailScreen(product: product);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(path: '/settings', builder: (context, state) => SettingsScreen()),
      GoRoute(path: '/notification', builder: (context, state) => NotificationScreen()),
      GoRoute(path: '/favourite', builder: (context, state) => FavouriteScreen()),
      GoRoute(path: '/cart', builder: (context, state) => const CartDetailsScreen()),
      GoRoute(path: '/razorpay', builder: (context, state) => const RazorpayScreen()),
      GoRoute(path: '/stock', builder: (context, state) => StockScreen()),
    ],
    errorBuilder: (context, state) => const Scaffold(body: Center(child: Text('Page not found'))),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Shopping POC',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue, // AppBar background
          foregroundColor: Colors.white, // Title & icon color
          elevation: 2,
        ),
      ),
      routerConfig: _router,
    );
  }
}
