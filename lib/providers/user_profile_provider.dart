import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user/user_profile.dart';
import '../services/user_service.dart';
import 'auth_providers.dart';

final userServiceProvider = Provider<UserService>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  return UserService(userId: userId);
});

final userProfileProvider = StreamProvider<UserProfile?>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return Stream.value(null);
  
  return ref.watch(userServiceProvider).watchUserProfile();
});

final userProfileNotifierProvider = StateNotifierProvider<UserProfileNotifier, AsyncValue<UserProfile?>>((ref) {
  final userService = ref.watch(userServiceProvider);
  return UserProfileNotifier(userService);
});

class UserProfileNotifier extends StateNotifier<AsyncValue<UserProfile?>> {
  final UserService _userService;

  UserProfileNotifier(this._userService) : super(const AsyncValue.loading());

  Future<void> createProfile({
    required String name,
    required String currency,
    String? phoneNumber,
    String? location,
    Map<String, dynamic>? preferences,
  }) async {
    try {
      state = const AsyncValue.loading();
      
      final profile = UserProfile(
        id: _userService.userId ?? '',
        name: name,
        currency: currency,
        phoneNumber: phoneNumber,
        location: location,
        preferences: preferences ?? {},
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _userService.createUserProfile(profile);
      state = AsyncValue.data(profile);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateProfile(UserProfile profile) async {
    try {
      state = const AsyncValue.loading();
      await _userService.updateUserProfile(profile);
      state = AsyncValue.data(profile);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
} 