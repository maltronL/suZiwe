import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<void> signIn(String email, String password) async {
    try {
      state = const AsyncValue.loading();
      final result = await _ref.read(authServiceProvider).signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      result.when(
        success: (_) => state = const AsyncValue.data(null),
        failure: (error) => state = AsyncValue.error(error, StackTrace.current),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  Future<void> signUp(String email, String password, {String? displayName}) async {
    try {
      state = const AsyncValue.loading();
      final result = await _ref.read(authServiceProvider).registerWithEmailAndPassword(
        email: email,
        password: password,
      );

      result.when(
        success: (_) => state = const AsyncValue.data(null),
        failure: (error) => state = AsyncValue.error(error, StackTrace.current),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      state = const AsyncValue.loading();
      await _ref.read(authServiceProvider).signOut();
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier(ref);
});

// Current user provider
final currentUserProvider = StreamProvider((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});