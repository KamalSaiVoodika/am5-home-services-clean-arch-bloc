import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/usecases/get_services_usecase.dart';
import 'service_event.dart';
import 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final GetServicesUseCase getServicesUseCase;
  static const _limit = 10;

  ServiceBloc({required this.getServicesUseCase}) : super(const ServiceState()) {
    on<FetchServicesEvent>(_onFetchServices);

    on<SearchServicesEvent>(_onSearchServices, transformer: (events, mapper) => events.debounceTime(const Duration(milliseconds: 500)).switchMap(mapper));

    on<ChangeCategoryFilterEvent>(_onChangeCategoryFilter);
    on<ChangePriceFilterEvent>(_onChangePriceFilter);
    on<ChangeSortEvent>(_onChangeSort);
    on<ToggleViewModeEvent>(_onToggleViewMode);
  }

  Future<void> _onFetchServices(FetchServicesEvent event, Emitter<ServiceState> emit) async {
    if (state.hasReachedMax && !event.isRefresh) return;

    try {
      if (state.status == ServiceStatus.initial || event.isRefresh) {
        emit(state.copyWith(status: ServiceStatus.loading, rawServices: [], filteredServices: [], hasReachedMax: false));
        final services = await getServicesUseCase(limit: _limit, skip: 0, searchQuery: state.searchQuery, category: state.selectedCategory);

        final processed = _applyLocalFiltersAndSort(services, state.maxPriceFilter, state.sortBy);
        return emit(state.copyWith(status: ServiceStatus.success, rawServices: services, filteredServices: processed, hasReachedMax: services.length < _limit));
      }

      final services = await getServicesUseCase(limit: _limit, skip: state.rawServices.length, searchQuery: state.searchQuery, category: state.selectedCategory);

      if (services.isEmpty) {
        emit(state.copyWith(hasReachedMax: true));
      } else {
        final updatedRaw = List<ServiceEntity>.from(state.rawServices)..addAll(services);
        final processed = _applyLocalFiltersAndSort(updatedRaw, state.maxPriceFilter, state.sortBy);
        emit(state.copyWith(status: ServiceStatus.success, rawServices: updatedRaw, filteredServices: processed, hasReachedMax: services.length < _limit));
      }
    } catch (e) {
      emit(state.copyWith(status: ServiceStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> _onSearchServices(SearchServicesEvent event, Emitter<ServiceState> emit) async {
    emit(state.copyWith(searchQuery: event.query, status: ServiceStatus.initial));
    add(const FetchServicesEvent(isRefresh: true));
  }

  Future<void> _onChangeCategoryFilter(ChangeCategoryFilterEvent event, Emitter<ServiceState> emit) async {
    emit(state.copyWith(selectedCategory: event.category, status: ServiceStatus.initial));
    add(const FetchServicesEvent(isRefresh: true));
  }

  void _onChangePriceFilter(ChangePriceFilterEvent event, Emitter<ServiceState> emit) {
    final processed = _applyLocalFiltersAndSort(state.rawServices, event.maxPriceFilter, state.sortBy);
    emit(state.copyWith(maxPriceFilter: event.maxPriceFilter, filteredServices: processed));
  }

  void _onChangeSort(ChangeSortEvent event, Emitter<ServiceState> emit) {
    final processed = _applyLocalFiltersAndSort(state.rawServices, state.maxPriceFilter, event.sortBy);
    emit(state.copyWith(sortBy: event.sortBy, filteredServices: processed));
  }

  void _onToggleViewMode(ToggleViewModeEvent event, Emitter<ServiceState> emit) {
    emit(state.copyWith(isGridView: !state.isGridView));
  }

  List<ServiceEntity> _applyLocalFiltersAndSort(List<ServiceEntity> list, double maxPrice, String sortOption) {
    // 1. Filter by Price Range
    List<ServiceEntity> output = list.where((item) => item.price <= maxPrice).toList();

    // 2. Sort by Option
    if (sortOption == 'price_asc') {
      output.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortOption == 'price_desc') {
      output.sort((a, b) => b.price.compareTo(a.price));
    } else if (sortOption == 'rating_desc') {
      output.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return output;
  }
}
