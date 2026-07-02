import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:unittestapi/Demo/Controller/postcontroller.dart';
import 'package:unittestapi/Demo/Model/User_Model.dart';
import 'package:unittestapi/Demo/Screen/Homescreen1.dart';
import 'package:unittestapi/Demo/Service/PostService.dart';

class FakePostService implements PostService {
  List<userapi> postsToReturn = [];
  bool shouldThrow = false;

  @override
  Future<List<userapi>> fetchPosts() async {
    if (shouldThrow) throw Exception("Network Error");
    return postsToReturn;
  }
}

void main() {
  late FakePostService fakeService;

  setUp(() {
    Get.testMode = true;
    fakeService = FakePostService();
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Shows ListView', (tester) async {
    fakeService.postsToReturn = [
      userapi(id: 1, title: "Flutter", body: "Testing"),
    ];

    // Controller created AFTER postsToReturn is set,
    // so onInit's automatic fetchPosts() picks it up correctly.
    final controller = Get.put(PostController(service: fakeService));

    await tester.pumpWidget(GetMaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text("Flutter"), findsOneWidget);
    expect(find.text("Testing"), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('Shows Error Text', (tester) async {
    fakeService.shouldThrow = true;

    final controller = Get.put(PostController(service: fakeService));

    await tester.pumpWidget(GetMaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text("Network Error"), findsOneWidget);
  });

  testWidgets('Shows loading indicator', (tester) async {
    final controller = Get.put(PostController(service: fakeService));
    controller.isLoading.value = true;

    await tester.pumpWidget(GetMaterialApp(home: HomeScreen()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}