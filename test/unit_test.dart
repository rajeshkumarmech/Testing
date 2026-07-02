import 'package:flutter_test/flutter_test.dart';
import 'package:unittestapi/Demo/Service/Apicall.dart';

void main() {
  late Apicall apiService;
  setUp(() {
    apiService = Apicall();
  });
  group('Apicall-', () {
    test('getUserData returns a successful response', () async {
      final response = await apiService.getUserData();
      expect(response.statusCode, 200);
    });
  });
}



// import 'package:dio/dio.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';

// import 'package:users_http_example/services/user_repository.dart';
// import 'package:users_http_example/models/user_model.dart';

// import 'mocks/mock_dio.dart';

// void main() {
//   late MockDio mockDio;
//   late UserRepository repository;

//   setUp(() {
//     mockDio = MockDio();
//     repository = UserRepository(mockDio);
//   });

//   group("UserRepository", () {

//     test(
//       "Should return User when status code is 200",
//       () async {

//         // Arrange
//         when(
//           () => mockDio.get(
//             "https://jsonplaceholder.typicode.com/users/1",
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             requestOptions: RequestOptions(
//               path: "/users/1",
//             ),
//             statusCode: 200,
//             data: {
//               "id": 1,
//               "name": "Leanne Graham",
//               "username": "Bret",
//               "email": "Sincere@april.biz",
//               "website": "hildegard.org",
//             },
//           ),
//         );

//         // Act
//         final user = await repository.getUser();

//         // Assert
//         expect(user, isA<User>());
//         expect(user.id, 1);
//         expect(user.name, "Leanne Graham");
//       },
//     );

//     test(
//       "Should throw Exception when status code is not 200",
//       () async {

//         // Arrange
//         when(
//           () => mockDio.get(
//             "https://jsonplaceholder.typicode.com/users/1",
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             requestOptions: RequestOptions(
//               path: "/users/1",
//             ),
//             statusCode: 500,
//             data: {},
//           ),
//         );

//         // Act & Assert
//         expect(
//           repository.getUser(),
//           throwsException,
//         );
//       },
//     );
//   });
// }




// using http request and mocktail package to test the getUser function of UserRepository class


// import 'package:flutter_test/flutter_test.dart';
// import 'package:http/http.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:users_http_example/user_model.dart';
// import 'package:users_http_example/user_repository.dart';

// class MockHTTPClient extends Mock implements Client {}

// void main() {
//   late UserRepository userRepository;
//   late MockHTTPClient mockHTTPClient;

//   setUp(() {
//     mockHTTPClient = MockHTTPClient();
//     userRepository = UserRepository(mockHTTPClient);
//   });

//   group('UserRepository - ', () {
//     group('getUser function', () {
//       test(
//         'given UserRepository class when getUser function is called and status code is 200 then a usermodel should be returned',
//         () async {
//           // Arrange
//           when(
//             () => mockHTTPClient.get(
//               Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
//             ),
//           ).thenAnswer((invocation) async {
//             return Response('''
//             {
//               "id": 1,
//               "name": "Leanne Graham",
//               "username": "Bret",
//               "email": "Sincere@april.biz",
//               "website": "hildegard.org"
//             }
//             ''', 200);
//           });
//           // Act
//           final user = await userRepository.getUser();
//           // Assert
//           expect(user, isA<User>());
//         },
//       );

//       test(
//         'given UserRepository class when getUser function is called and status code is not 200 then an exception should be thrown',
//         () async {
//           // arrange
//           when(
//             () => mockHTTPClient.get(
//               Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
//             ),
//           ).thenAnswer((invocation) async => Response('{}', 500));
//           // act
//           final user = userRepository.getUser();
//           // assert
//           expect(user, throwsException);
//         },
//       );
//     });
//   });
// }