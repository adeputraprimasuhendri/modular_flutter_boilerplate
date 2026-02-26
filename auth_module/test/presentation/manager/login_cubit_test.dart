import 'package:auth_module/presentation/manager/login_cubit.dart';
import 'package:auth_module/domain/usecases/login_usecase.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

void main() {
  late LoginCubit cubit;
  late MockLoginUseCase mockLoginUseCase;

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    cubit = LoginCubit(mockLoginUseCase);
  });

  tearDown(() {
    cubit.close();
  });

  registerFallbackValue(LoginParams('', ''));

  group('LoginCubit', () {
    const tEmail = 'test@example.com';
    const tPassword = 'password123';

    test('initial state should be LoginInitial', () {
      expect(cubit.state, LoginInitial());
    });

    blocTest<LoginCubit, LoginState>(
      'emits [LoginLoading, LoginSuccess] when login is successful',
      build: () {
        when(
          () => mockLoginUseCase(any()),
        ).thenAnswer((_) async => const Success(null));
        return cubit;
      },
      act: (cubit) => cubit.login(tEmail, tPassword),
      expect: () => [LoginLoading(), LoginSuccess()],
      verify: (_) {
        verify(() => mockLoginUseCase(any())).called(1);
      },
    );

    blocTest<LoginCubit, LoginState>(
      'emits [LoginLoading, LoginFailure] when login fails',
      build: () {
        when(
          () => mockLoginUseCase(any()),
        ).thenAnswer((_) async => FailureResult(Exception('Error')));
        return cubit;
      },
      act: (cubit) => cubit.login(tEmail, tPassword),
      expect: () => [LoginLoading(), const LoginFailure('Exception: Error')],
    );
  });
}
