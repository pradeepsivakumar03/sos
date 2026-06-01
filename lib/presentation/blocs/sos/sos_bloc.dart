import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/sos_repository.dart';
import '../../../core/utils/location_service.dart';
import 'sos_event.dart';
import 'sos_state.dart';

class SOSBloc extends Bloc<SOSEvent, SOSState> {
  final SOSRepository sosRepository;
  final LocationService locationService;

  SOSBloc({
    required this.sosRepository,
    required this.locationService,
  }) : super(SOSInitial()) {
    on<TriggerSOS>(_onTriggerSOS);
    on<StopSOS>(_onStopSOS);
  }

  Future<void> _onTriggerSOS(TriggerSOS event, Emitter<SOSState> emit) async {
    emit(SOSLoading());
    try {
      final position = await locationService.getCurrentLocation();
      await sosRepository.triggerSOS(
        userId: event.userId,
        userName: event.userName,
        latitude: position.latitude,
        longitude: position.longitude,
      );
      // NOTE: SMS sending to emergency contacts logic would go here
      
      emit(const SOSActive('SOS Triggered! Location shared.'));
    } catch (e) {
      emit(SOSError(e.toString()));
    }
  }

  Future<void> _onStopSOS(StopSOS event, Emitter<SOSState> emit) async {
    emit(SOSLoading());
    try {
      await sosRepository.updateIncidentStatus(event.incidentId, 'Resolved');
      emit(SOSInitial());
    } catch (e) {
      emit(SOSError(e.toString()));
    }
  }
}
