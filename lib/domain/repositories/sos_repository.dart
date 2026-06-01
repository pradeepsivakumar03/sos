import '../entities/incident_entity.dart';

abstract class SOSRepository {
  Future<void> triggerSOS({
    required String userId,
    required String userName,
    required double latitude,
    required double longitude,
  });
  
  Stream<List<IncidentEntity>> getEmergencyHistory(String userId);
  
  Future<void> updateIncidentStatus(String incidentId, String status);
  
  Future<void> updateLiveLocation(String userId, double latitude, double longitude);
}
