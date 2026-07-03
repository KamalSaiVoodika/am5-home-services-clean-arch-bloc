import 'package:am5_home_services_clean_arch_bloc/core/di/injection_container.dart';
import 'package:am5_home_services_clean_arch_bloc/core/storage/hive_storage.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_event.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/view/home_screen.view.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/bloc/service_detail_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveStorage.init();

  await init();

  runApp(const HomeServicesApp());
}

class HomeServicesApp extends StatelessWidget {
  const HomeServicesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(create: (_) => sl<HomeBloc>()..add(const FetchHomeDataEvent())),
        BlocProvider<CartBloc>(create: (_) => sl<CartBloc>()),
        BlocProvider<ServiceBloc>(create: (_) => sl<ServiceBloc>()),
        BlocProvider<ServiceDetailBloc>(create: (_) => sl<ServiceDetailBloc>()),
        BlocProvider<BookingBloc>(create: (_) => sl<BookingBloc>()),
      ],
      child: MaterialApp(
        title: 'Home Services Solution',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50],
        ),
        home: const HomePage(), // Entry dashboard view routing
      ),
    );
  }
}
