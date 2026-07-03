import 'package:equatable/equatable.dart';
import '../../domain/entities/service_detail_entity.dart';

enum DetailStatus { initial, loading, success, failure }

class ServiceDetailState extends Equatable {
  final DetailStatus status;
  final ServiceDetailEntity? details;
  final String errorMessage;

  const ServiceDetailState({this.status = DetailStatus.initial, this.details, this.errorMessage = ''});

  ServiceDetailState copyWith({DetailStatus? status, ServiceDetailEntity? details, String? errorMessage}) {
    return ServiceDetailState(status: status ?? this.status, details: details ?? this.details, errorMessage: errorMessage ?? this.errorMessage);
  }

  @override
  List<Object?> get props => [status, details, errorMessage];
}
