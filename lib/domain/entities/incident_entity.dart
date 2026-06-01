import 'package:equatable/equatable.dart';

class IncidentEntity extends Equatable {
  final String incidentId;
  final String userId;
  final String userName;
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final String status; // 'Active', 'Resolved'

  const IncidentEntity({
    required this.incidentId,
    required this.userId,
    required this.userName,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    required this.status,
  });

  @override
  List<Object?> get props => [incidentId, userId, userName, latitude, longitude, timestamp, status];
}
