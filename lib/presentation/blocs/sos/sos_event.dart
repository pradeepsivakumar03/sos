import 'package:equatable/equatable.dart';

abstract class SOSEvent extends Equatable {
  const SOSEvent();

  @override
  List<Object> get props => [];
}

class TriggerSOS extends SOSEvent {
  final String userId;
  final String userName;

  const TriggerSOS({required this.userId, required this.userName});

  @override
  List<Object> get props => [userId, userName];
}

class StopSOS extends SOSEvent {
  final String incidentId;

  const StopSOS(this.incidentId);

  @override
  List<Object> get props => [incidentId];
}
