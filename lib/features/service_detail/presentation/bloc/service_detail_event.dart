import 'package:equatable/equatable.dart';

abstract class ServiceDetailEvent extends Equatable {
  const ServiceDetailEvent();
  @override
  List<Object?> get props => [];
}

class FetchServiceDetailEvent extends ServiceDetailEvent {
  final String id;
  const FetchServiceDetailEvent(this.id);

  @override
  List<Object?> get props => [id];
}