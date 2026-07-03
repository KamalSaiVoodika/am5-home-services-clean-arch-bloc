import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_service_details_usecase.dart';
import 'service_detail_event.dart';
import 'service_detail_state.dart';

class ServiceDetailBloc extends Bloc<ServiceDetailEvent, ServiceDetailState> {
  final GetServiceDetailsUseCase getServiceDetailsUseCase;

  ServiceDetailBloc({required this.getServiceDetailsUseCase}) : super(const ServiceDetailState()) {
    on<FetchServiceDetailEvent>(_onFetchDetails);
  }

  Future<void> _onFetchDetails(FetchServiceDetailEvent event, Emitter<ServiceDetailState> emit) async {
    emit(state.copyWith(status: DetailStatus.loading));
    try {
      final details = await getServiceDetailsUseCase(event.id);
      emit(state.copyWith(status: DetailStatus.success, details: details));
    } catch (e) {
      emit(state.copyWith(status: DetailStatus.failure, errorMessage: e.toString()));
    }
  }
}