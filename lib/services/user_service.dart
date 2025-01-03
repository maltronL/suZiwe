import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user/user_profile.dart';

class UserService {
  final String? userId;
  final FirebaseFirestore _firestore;

  UserService({
    this.userId,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  DocumentReference<Map<String, dynamic>> get _userDoc =>
      _usersCollection.doc(userId);

  Stream<UserProfile?> watchUserProfile() {
    if (userId == null) return Stream.value(null);

    return _userDoc.snapshots().map((snapshot) {
      if (!snapshot.exists) return null;
      return UserProfile.fromJson({
        'id': snapshot.id,
        ...snapshot.data() ?? {},
      });
    });
  }

  Future<UserProfile?> getUserProfile() async {
    if (userId == null) return null;

    final doc = await _userDoc.get();
    if (!doc.exists) return null;

    return UserProfile.fromJson({
      'id': doc.id,
      ...doc.data() ?? {},
    });
  }

  Future<void> createUserProfile(UserProfile profile) async {
    if (userId == null) throw Exception('User ID is required');

    await _userDoc.set(profile.toJson());
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    if (userId == null) throw Exception('User ID is required');

    await _userDoc.update(profile.toJson());
  }

  Future<void> deleteUserProfile() async {
    if (userId == null) throw Exception('User ID is required');

    await _userDoc.delete();
  }

  Future<void> updateUserPreferences(Map<String, dynamic> preferences) async {
    if (userId == null) throw Exception('User ID is required');

    await _userDoc.update({
      'preferences': preferences,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> updateUserCurrency(String currency) async {
    if (userId == null) throw Exception('User ID is required');

    await _userDoc.update({
      'currency': currency,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }
} 