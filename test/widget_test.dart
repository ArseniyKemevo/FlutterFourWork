import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:four_practic_work/di.dart';
import 'package:four_practic_work/main.dart';
import 'package:four_practic_work/token_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

void main() {
  setUp(() async {
    await getIt.reset();
  });

  test('DI настраивает Dio с интерцепторами', () {
    setupDi();

    final dio = getIt<Dio>();
    expect(dio.interceptors.any((i) => i is TokenInterceptor), isTrue);
    expect(dio.interceptors.any((i) => i is PrettyDioLogger), isTrue);
  });

  test('TokenInterceptor добавляет X-Api-Key', () {
    final interceptor = TokenInterceptor(apiKey: 'test-key');
    final options = RequestOptions(path: '/v1/trivia');
    final handler = RequestInterceptorHandler();

    interceptor.onRequest(options, handler);

    expect(options.headers['X-Api-Key'], 'test-key');
  });

  testWidgets('Экраны викторины, шуток и статистики открываются',
      (WidgetTester tester) async {
    setupDi();

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Загрузить вопрос'), findsOneWidget);

    await tester.tap(find.text('Шутки и факты'));
    await tester.pumpAndSettle();
    expect(find.text('Случайная шутка'), findsOneWidget);

    await tester.tap(find.text('Статистика'));
    await tester.pumpAndSettle();
    expect(find.text('Твои результаты'), findsOneWidget);
  });
}
