import 'package:am5_home_services_clean_arch_bloc/core/storage/hive_storage.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/data/datasources/booking_remote_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/domain/repositories/booking_repository.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/domain/usecases/confirm_booking_usecase.dart';
import 'package:am5_home_services_clean_arch_bloc/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/domain/repositories/cart_repository.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/domain/usecases/cart_usecases.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/data/datasources/home_local_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/data/datasources/home_remote_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/data/repositories/home_repository_impl.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/domain/repositories/home_data_repository.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/domain/usecases/get_home_details_usecase.dart';
import 'package:am5_home_services_clean_arch_bloc/features/home/presentation/bloc/home_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/data/datasources/services_remote_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/data/repositories/services_repository_impl.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service/presentation/bloc/service_bloc.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/data/datasources/service_detail_remote_data_source.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/data/repositories/service_detail_repository_impl.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/domain/repositories/service_detail_repository.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/domain/usecases/get_service_details_usecase.dart';
import 'package:am5_home_services_clean_arch_bloc/features/service_detail/presentation/bloc/service_detail_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import '../../core/network/dio_client.dart';
import '../../features/service/domain/repositories/service_repository.dart';
import '../../features/service/domain/usecases/get_services_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<Box>(() => HiveStorage.getCartBox());
  sl.registerLazySingleton(() => DioClient(Dio()));

  // ==========================================
  // 1. CART FEATURE
  // ==========================================
  sl.registerLazySingleton<CartLocalDataSource>(() => CartLocalDataSourceImpl());
  sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetCartItemsUseCase(sl()));
  sl.registerLazySingleton(() => SaveCartItemsUseCase(sl()));
  sl.registerLazySingleton(() => CartBloc(getCartItemsUseCase: sl(), saveCartItemsUseCase: sl()));

  // ==========================================
  // 2. HOME / DASHBOARD FEATURE
  // ==========================================
  sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(dioClient: sl()));
  sl.registerLazySingleton<HomeLocalDataSource>(() => HomeLocalDataSourceImpl(locationBox: sl()));
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));
  sl.registerLazySingleton(() => GetHomeDataUseCase(sl()));
  sl.registerFactory(() => HomeBloc(getHomeDataUseCase: sl()));

  // ==========================================
  // 3. SERVICE LISTING FEATURE
  // ==========================================
  sl.registerLazySingleton<ServiceRemoteDataSource>(() => ServiceRemoteDataSourceImpl(dioClient: sl()));
  sl.registerLazySingleton<ServiceRepository>(() => ServiceRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton(() => GetServicesUseCase(sl()));
  sl.registerFactory(() => ServiceBloc(getServicesUseCase: sl()));

  // ==========================================
  // 4. SERVICE DETAILS FEATURE
  // ==========================================
  sl.registerLazySingleton<ServiceDetailRemoteDataSource>(() => ServiceDetailRemoteDataSourceImpl(dioClient: sl()));
  sl.registerLazySingleton<ServiceDetailRepository>(() => ServiceDetailRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton(() => GetServiceDetailsUseCase(sl()));
  sl.registerFactory(() => ServiceDetailBloc(getServiceDetailsUseCase: sl()));

  // ==========================================
  // 5. BOOKING FEATURE
  // ==========================================
  sl.registerLazySingleton<BookingRemoteDataSource>(() => BookingRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<BookingRepository>(() => BookingRepositoryImpl(sl()));
  sl.registerLazySingleton(() => ConfirmBookingUseCase(sl()));
  sl.registerFactory(() => BookingBloc(confirmBookingUseCase: sl()));
}
