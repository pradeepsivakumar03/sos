import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/incident_entity.dart';

class IncidentModel extends IncidentEntity {
  const IncidentModel({
    required super.incidentId,
    required super.userId,
    required super.userName,
    required super.latitude,
    required super.longitude,
    required super.timestamp,
    required super.status,
  });

  factory IncidentModel.fromMap(Map<String, dynamic> map, String docId) {
    return IncidentModel(
      incidentId: docId,
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      timestamp: map['createdAt'] != null 
          ? (map['createdAt'] as Timestamp).toDate() 
          : DateTime.now(),
      status: map['status'] ?? 'Active',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': Timestamp.fromDate(timestamp),
      'status': status,
    };
  }
}
