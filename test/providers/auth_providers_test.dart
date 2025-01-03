import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:suziwe/core/result.dart';
import 'package:suziwe/providers/auth_providers.dart';
import 'package:suziwe/services/auth_service.dart';


class MockAuthService extends Mock implements AuthService {}
class MockUserCredential extends Mock implements UserCredential {}
class MockUser extends Mock implements User {}

void main() {
  late ProviderContainer container;
  late MockAuthService mockAuthService;
  late MockUserCredential mockCredential;
  late MockUser mockUser;

  setUp(() {
    mockAuthService = MockAuthService();
    mockCredential = MockUserCredential();
    mockUser = MockUser();
    container = ProviderContainer(
      overrides: [
        authServiceProvider.overrideWithValue(mockAuthService),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('AuthNotifier', () {
    test('should handle successful sign in', () async {
      when(mockAuthService.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password123',
      )).thenAnswer((_) async => Result.success(mockCredential));

      final notifier = container.read(authNotifierProvider.notifier);
      await notifier.signIn('test@example.com', 'password123');

      expect(
        container.read(authNotifierProvider), 
        const AsyncValue<void>.data(null),
      );
    });

    test('should handle sign in failure', () async {
      when(mockAuthService.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'wrong',
      )).thenAnswer((_) async => const Result.failure('Invalid credentials'));

      final notifier = container.read(authNotifierProvider.notifier);
      
      try {
        await notifier.signIn('test@example.com', 'wrong');
      } catch (_) {}

      expect(
        container.read(authNotifierProvider),
        isA<AsyncError>(),
      );
    });

    test('should handle successful sign up', () async {
      when(mockAuthService.registerWithEmailAndPassword(
        email: 'new@example.com',
        password: 'password123',
      )).thenAnswer((_) async => Result.success(mockCredential));

      final notifier = container.read(authNotifierProvider.notifier);
      await notifier.signUp('new@example.com', 'password123');

      expect(
        container.read(authNotifierProvider),
        const AsyncValue<void>.data(null),
      );
    });

    test('should handle sign out', () async {
      when(mockAuthService.signOut())
          .thenAnswer((_) async => {});

      final notifier = container.read(authNotifierProvider.notifier);
      await notifier.signOut();

      expect(
        container.read(authNotifierProvider),
        const AsyncValue<void>.data(null),
      );
    });
  });

  group('CurrentUserProvider', () {
    test('should stream auth state changes', () async {
      when(mockUser.uid).thenReturn('test-user-id');
      final testUser = Stream.value(mockUser);
      when(mockAuthService.authStateChanges).thenAnswer((_) => testUser);

      final userAsync = await container.read(currentUserProvider.future);
      expect(userAsync?.uid, 'test-user-id');
    });

    test('should handle unauthenticated state', () async {
      final noUser = Stream<User?>.value(null);
      when(mockAuthService.authStateChanges).thenAnswer((_) => noUser);

      final userAsync = await container.read(currentUserProvider.future);
      expect(userAsync, isNull);
    });
  });
} 