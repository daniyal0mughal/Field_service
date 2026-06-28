import 'package:cloud_firestore/cloud_firestore.dart';

/// Firestore Service manages all database operations
///
/// Collections:
/// - users: Contains user profile information
/// - service_requests: Contains service request details
/// - service_reports: Contains technician reports
class FirestoreService {
  static final FirestoreService _instance = FirestoreService._internal();

  factory FirestoreService() {
    return _instance;
  }

  FirestoreService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection references
  CollectionReference<Map<String, dynamic>> get usersCollection =>
      _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get serviceRequestsCollection =>
      _firestore.collection('service_requests');

  CollectionReference<Map<String, dynamic>> get serviceReportsCollection =>
      _firestore.collection('service_reports');

  /// Users Collection Schema:
  /// {
  ///   uid: String,
  ///   fullName: String,
  ///   email: String,
  ///   phoneNumber: String,
  ///   role: String ('technician' or 'customer'),
  ///   createdAt: Timestamp,
  /// }

  /// Service Requests Collection Schema:
  /// {
  ///   requestId: String,
  ///   customerId: String,
  ///   customerName: String,
  ///   serviceType: String,
  ///   issueDescription: String,
  ///   status: String ('pending', 'assigned', 'in-progress', 'completed', 'cancelled'),
  ///   assignedTechnician: String,
  ///   serviceDate: Timestamp,
  ///   createdAt: Timestamp,
  /// }

  /// Service Reports Collection Schema:
  /// {
  ///   reportId: String,
  ///   requestId: String,
  ///   technicianId: String,
  ///   findings: String,
  ///   actionsTaken: String,
  ///   completionNotes: String,
  ///   timestamp: Timestamp,
  /// }

  /// Get user by UID
  Future<DocumentSnapshot<Map<String, dynamic>>> getUser(String uid) async {
    return await usersCollection.doc(uid).get();
  }

  /// Update user profile
  Future<void> updateUserProfile(String uid, Map<String, dynamic> data) async {
    await usersCollection.doc(uid).update(data);
  }

  /// Create service request
  Future<DocumentReference<Map<String, dynamic>>> createServiceRequest({
    required String customerId,
    required String customerName,
    required String serviceType,
    required String issueDescription,
    required DateTime serviceDate,
  }) async {
    return await serviceRequestsCollection.add({
      'customerId': customerId,
      'customerName': customerName,
      'serviceType': serviceType,
      'issueDescription': issueDescription,
      'status': 'pending',
      'assignedTechnician': '',
      'serviceDate': serviceDate,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get all service requests for a customer
  Future<QuerySnapshot<Map<String, dynamic>>> getCustomerServiceRequests(
    String customerId,
  ) async {
    return await serviceRequestsCollection
        .where('customerId', isEqualTo: customerId)
        .get();
  }

  /// Get all pending service requests (for technician assignment)
  Future<QuerySnapshot<Map<String, dynamic>>>
  getPendingServiceRequests() async {
    return await serviceRequestsCollection
        .where('status', isEqualTo: 'pending')
        .get();
  }

  /// Update service request status
  Future<void> updateServiceRequestStatus(
    String requestId,
    String status,
  ) async {
    await serviceRequestsCollection.doc(requestId).update({'status': status});
  }

  /// Assign technician to service request
  Future<void> assignTechnician(String requestId, String technicianId) async {
    await serviceRequestsCollection.doc(requestId).update({
      'assignedTechnician': technicianId,
      'status': 'assigned',
    });
  }

  /// Get service requests assigned to a technician
  Future<QuerySnapshot<Map<String, dynamic>>> getTechnicianServiceRequests(
    String technicianId,
  ) async {
    return await serviceRequestsCollection
        .where('assignedTechnician', isEqualTo: technicianId)
        .get();
  }

  /// Create service report
  Future<DocumentReference<Map<String, dynamic>>> createServiceReport({
    required String requestId,
    required String technicianId,
    required String findings,
    required String actionsTaken,
    required String completionNotes,
  }) async {
    return await serviceReportsCollection.add({
      'requestId': requestId,
      'technicianId': technicianId,
      'findings': findings,
      'actionsTaken': actionsTaken,
      'completionNotes': completionNotes,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// Get service report for a request
  Future<QuerySnapshot<Map<String, dynamic>>> getServiceReport(
    String requestId,
  ) async {
    return await serviceReportsCollection
        .where('requestId', isEqualTo: requestId)
        .get();
  }

  /// Get all reports from a technician
  Future<QuerySnapshot<Map<String, dynamic>>> getTechnicianReports(
    String technicianId,
  ) async {
    return await serviceReportsCollection
        .where('technicianId', isEqualTo: technicianId)
        .get();
  }

  /// Listen to real-time updates for service requests
  Stream<QuerySnapshot<Map<String, dynamic>>> watchServiceRequests(
    String customerId,
  ) {
    return serviceRequestsCollection
        .where('customerId', isEqualTo: customerId)
        .snapshots();
  }

  /// Listen to real-time updates for technician's assigned requests
  Stream<QuerySnapshot<Map<String, dynamic>>> watchTechnicianRequests(
    String technicianId,
  ) {
    return serviceRequestsCollection
        .where('assignedTechnician', isEqualTo: technicianId)
        .snapshots();
  }
}
