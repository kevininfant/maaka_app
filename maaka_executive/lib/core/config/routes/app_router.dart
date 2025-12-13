import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/auth/presentation/screens/login_screen.dart';
import '../../../features/dashboard/presentation/screens/executive_dashboard.dart';
import '../../../features/order_flow/presentation/screens/pickup_details_screen.dart';
import '../../../features/order_flow/presentation/bloc/order_bloc.dart';
import '../../../features/order_flow/data/repositories/order_repository.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/dashboard':
        return MaterialPageRoute(builder: (_) => const ExecutiveDashboardScreen());
      case '/order/pickup':
        final orderId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => OrderBloc(repository: context.read<OrderRepository>()),
            child: PickupDetailsScreen(orderId: orderId),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
