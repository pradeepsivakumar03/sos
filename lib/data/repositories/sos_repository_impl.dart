import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/incident_entity.dart';
import '../../domain/repositories/sos_repository.dart';
import '../models/incident_model.dart';

class SOSRepositoryImpl implements SOSRepository {
  final FirebaseFirestore firestore;

  SOSRepositoryImpl({required this.firestore});

  @override
  Future<void> triggerSOS({
    required String userId,
    required String userName,
    required double latitude,
    required double longitude,
  }) async {
    final docRef = firestore.collection('emergency_incidents').doc();
    final incident = IncidentModel(
      incidentId: docRef.id,
      userId: userId,
      userName: userName,
      latitude: latitude,
      longitude: longitude,
      timestamp: DateTime.now(),
      status: 'Active',
    );
    await docRef.set(incident.toMap());
  }

  @override
  Stream<List<IncidentEntity>> getEmergencyHistory(String userId) {
    return firestore
        .collection('emergency_incidents')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => IncidentModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  @override
  Future<void> updateIncidentStatus(String incidentId, String status) async {
    await firestore
        .collection('emergency_incidents')
        .doc(incidentId)
        .update({'status': status});
  }

  @override
  Future<void> updateLiveLocation(String userId, double latitude, double longitude) async {
    final docRef = firestore.collection('location_tracking').doc();
    await docRef.set({
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
