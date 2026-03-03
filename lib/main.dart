import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/orders_repository.dart';
import 'domain/repositories/products_repository.dart';
import 'domain/repositories/staff_repository.dart';
import 'domain/repositories/user_repository.dart';
import 'presentation/presentation.dart';
import 'ui/core/routes/app_router.dart';
import 'ui/core/routes/app_router_name.dart';
import 'ui/cubit/generic_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.black,
      systemNavigationBarContrastEnforced: true,
      systemStatusBarContrastEnforced: true,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => StaffRepository()),
        RepositoryProvider(create: (context) => ProductsRepository()),
        RepositoryProvider(create: (context) => OrdersRepository()),
        RepositoryProvider(create: (context) => UserRepository()),
        RepositoryProvider(create: (context) => AuthRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => GenericCubit(
              RepositoryProvider.of(context),
              RepositoryProvider.of(context),
              RepositoryProvider.of(context),
              RepositoryProvider.of(context),
            ),
          ),
        ],
        child: MaterialApp(
          title: 'Reservas',
          theme: AppTheme.light,
          debugShowCheckedModeBanner: false,
          locale: const Locale('es'),
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: AppRouterName.splash,
        ),
      ),
    );
  }
}
