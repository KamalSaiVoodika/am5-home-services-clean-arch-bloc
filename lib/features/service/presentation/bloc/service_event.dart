import 'package:equatable/equatable.dart';

abstract class ServiceEvent extends Equatable {
  const ServiceEvent();
  @override
  List<Object?> get props => [];
}

class FetchServicesEvent extends ServiceEvent {
  final bool isRefresh;
  const FetchServicesEvent({this.isRefresh = false});
}

class SearchServicesEvent extends ServiceEvent {
  final String query;
  const SearchServicesEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class ChangeCategoryFilterEvent extends ServiceEvent {
  final String category;
  const ChangeCategoryFilterEvent(this.category);
  @override
  List<Object?> get props => [category];
}

class ChangePriceFilterEvent extends ServiceEvent {
  final double maxPrice;
  final double maxPriceFilter;
  const ChangePriceFilterEvent(this.maxPrice, this.maxPriceFilter);
  @override
  List<Object?> get props => [maxPrice];
}

class ChangeSortEvent extends ServiceEvent {
  final String sortBy; // 'price_asc', 'price_desc', 'rating_desc'
  const ChangeSortEvent(this.sortBy);
  @override
  List<Object?> get props => [sortBy];
}

class ToggleViewModeEvent extends ServiceEvent {
  const ToggleViewModeEvent();
}