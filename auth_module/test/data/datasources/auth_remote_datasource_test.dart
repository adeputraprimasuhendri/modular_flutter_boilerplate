import 'package:auth_module/data/datasources/auth_remote_datasource.dart';
import 'package:auth_module/data/models/session_model.dart';
import 'package:auth_module/data/constants/api_endpoints.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockHttpClient extends Mock implements HttpClient {}

void main() {
  late AuthRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = AuthRemoteDataSourceImpl(mockHttpClient);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tSessionMap = {'token': 'access'};
  final tApiResponse = ApiResponse<Map<String, dynamic>>(
    data: tSessionMap,
    statusCode: 200,
  );

  test(
    'should perform a POST request to login endpoint and return SessionModel',
    () async {
      // arrange
      when(
        () => mockHttpClient.post<Map<String, dynamic>>(any(), any()),
      ).thenAnswer((_) async => tApiResponse);

      // act
      final result = await dataSource.login(tEmail, tPassword);

      // assert
      expect(result, isA<SessionModel>());
      expect(result.accessToken, 'access');
      verify(
        () => mockHttpClient.post<Map<String, dynamic>>(ApiEndpoints.login, {
          'email': tEmail,
          'password': tPassword,
        }),
      ).called(1);
    },
  );

  test('should throw an exception when response data is null', () async {
    // arrange
    when(
      () => mockHttpClient.post<Map<String, dynamic>>(any(), any()),
    ).thenAnswer((_) async => const ApiResponse(data: null, statusCode: 200));

    // act & assert
    expect(() => dataSource.login(tEmail, tPassword), throwsException);
  });
}
