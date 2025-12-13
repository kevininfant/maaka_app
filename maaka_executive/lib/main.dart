import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/config/routes/app_router.dart';
import 'core/config/theme/app_theme.dart';
import 'features/auth/data/datasources/mock_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/dashboard/data/datasources/mock_dashboard_datasource.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/order_flow/data/datasources/mock_order_datasource.dart';
import 'features/order_flow/data/repositories/order_repository.dart';
import 'features/wallet/data/datasources/mock_wallet_datasource.dart';
import 'features/wallet/data/repositories/wallet_repository_impl.dart';
import 'features/wallet/presentation/bloc/wallet_bloc.dart';
import 'features/profile/data/datasources/mock_profile_datasource.dart';
import 'features/profile/data/repositories/profile_repository.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';

void main() {
  runApp(const MaakaExecutiveApp());
}

class MaakaExecutiveApp extends StatelessWidget {
  const MaakaExecutiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Dependency Injection (Repositories)
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (context) => AuthRepository(MockAuthDatasourceImpl()),
        ),
        RepositoryProvider<DashboardRepository>(
          create: (context) => DashboardRepository(MockDashboardDatasourceImpl()),
        ),
        RepositoryProvider<OrderRepository>(
          create: (context) => OrderRepository(MockOrderDatasourceImpl()),
        ),
        RepositoryProvider<WalletRepository>(
          create: (context) => WalletRepositoryImpl(MockWalletDatasourceImpl()),
        ),
        RepositoryProvider<ProfileRepository>(
          create: (context) => ProfileRepository(MockProfileDatasourceImpl()),
        ),
      ],
      // 2. State Management (Global BLoCs if needed or scoped)
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
            ),
          ),
          BlocProvider<DashboardBloc>(
            create: (context) => DashboardBloc(
              repository: context.read<DashboardRepository>(),
            ),
          ),
          BlocProvider<WalletBloc>(
            create: (context) => WalletBloc(
              repository: context.read<WalletRepository>(),
            ),
          ),
           BlocProvider<ProfileBloc>(
            create: (context) => ProfileBloc(
              repository: context.read<ProfileRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'Maaka Executive',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: '/',
        ),
      ),
    );
  }
}
