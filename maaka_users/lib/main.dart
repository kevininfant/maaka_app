import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/data/datasources/mock_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/onboarding/presentation/screens/onboarding_screen.dart';
import 'core/constants/app_colors.dart';

import 'features/shop/data/datasources/mock_shop_datasource.dart';
import 'features/shop/data/repositories/shop_repository.dart';
import 'features/shop/presentation/bloc/shop_bloc.dart';
import 'features/cart/data/datasources/mock_cart_datasource.dart';
import 'features/cart/data/repositories/cart_repository.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/orders/data/datasources/mock_order_datasource.dart';
import 'features/orders/data/repositories/order_repository.dart';
import 'features/orders/presentation/bloc/order_bloc.dart';
import 'features/orders/presentation/bloc/order_event.dart';

void main() {
  runApp(const MaakaUsersApp());
}

class MaakaUsersApp extends StatelessWidget {
  const MaakaUsersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => AuthRepository(MockAuthDatasource()),
        ),
        RepositoryProvider(
          create: (context) => ShopRepository(MockShopDatasource()),
        ),
        RepositoryProvider(create: (context) => CartRepository(MockCartDatasource())),
        RepositoryProvider(create: (context) => OrderRepository(MockOrderDatasource())),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(context.read<AuthRepository>()),
          ),
          BlocProvider(
            create: (context) => ShopBloc(context.read<ShopRepository>()),
          ),
          BlocProvider(create: (context) => CartBloc(context.read<CartRepository>())..add(LoadCart())), // Load cart on app start
          BlocProvider(create: (context) => OrderBloc(context.read<OrderRepository>())..add(LoadOrders())),
        ],
        child: MaterialApp(
          title: 'Maaka Users',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.backgroundLight,
          ),
          home: const OnboardingScreen(),
        ),
      ),
    );
  }
}
