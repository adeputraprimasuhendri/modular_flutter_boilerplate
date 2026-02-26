import 'package:auth_module/domain/entities/session.dart';
import 'package:auth_module/domain/repositories/auth_repository.dart';
import 'package:auth_module/domain/usecases/login_usecase.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginUseCase(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tSession = Session(accessToken: 'access');

  test(
    'should call login on repository and return Success when successful',
    () async {
      // arrange
      when(
        () => mockRepository.login(tEmail, tPassword),
      ).thenAnswer((_) async => tSession);

      // act
      final result = await useCase(LoginParams(tEmail, tPassword));

      // assert
      expect(result, isA<Success<void>>());
      verify(() => mockRepository.login(tEmail, tPassword)).called(1);
    },
  );

  test(
    'should return FailureResult when repository throws an exception',
    () async {
      // arrange
      when(
        () => mockRepository.login(any(), any()),
      ).thenThrow(Exception('Login failed'));

      // act
      final result = await useCase(LoginParams(tEmail, tPassword));

      // assert
      expect(result, isA<FailureResult<void>>());
      verify(() => mockRepository.login(tEmail, tPassword)).called(1);
    },
  );
}
