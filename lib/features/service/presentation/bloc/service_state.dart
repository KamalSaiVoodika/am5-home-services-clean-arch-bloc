import 'package:am5_home_services_clean_arch_bloc/features/service/domain/entities/service_entity.dart';
import 'package:equatable/equatable.dart';

enum ServiceStatus { initial, loading, success, failure }

class ServiceState extends Equatable {
  final ServiceStatus status;
  final List<ServiceEntity> rawServices;
  final List<ServiceEntity> filteredServices;
  final bool hasReachedMax;
  final String errorMessage;
  final String searchQuery;
  final String selectedCategory;
  final double maxPriceFilter;
  final String sortBy;
  final bool isGridView;

  const ServiceState({
    this.status = ServiceStatus.initial,
    this.rawServices = const [],
    this.filteredServices = const [],
    this.hasReachedMax = false,
    this.errorMessage = '',
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.maxPriceFilter = 2000.0,
    this.sortBy = 'none',
    this.isGridView = false,
  });

  ServiceState copyWith({
    ServiceStatus? status,
    List<ServiceEntity>? rawServices,
    List<ServiceEntity>? filteredServices,
    bool? hasReachedMax,
    String? errorMessage,
    String? searchQuery,
    String? selectedCategory,
    double? maxPriceFilter,
    String? sortBy,
    bool? isGridView,
  }) {
    return ServiceState(
      status: status ?? this.status,
      rawServices: rawServices ?? this.rawServices,
      filteredServices: filteredServices ?? this.filteredServices,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      maxPriceFilter: maxPriceFilter ?? this.maxPriceFilter,
      sortBy: sortBy ?? this.sortBy,
      isGridView: isGridView ?? this.isGridView,
    );
  }

  @override
  List<Object?> get props => [
        status,
        rawServices,
        filteredServices,
        hasReachedMax,
        errorMessage,
        searchQuery,
        selectedCategory,
        maxPriceFilter,
        sortBy,
        isGridView,
      ];
}