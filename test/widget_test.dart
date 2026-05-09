import 'package:flutter_test/flutter_test.dart';
import 'package:utsmuhamadnurwahid_app/main.dart';

void main() {
  testWidgets('Workshop page test', (WidgetTester tester) async {
    await tester.pumpWidget(const UtsMuhamadNurWahidApp());

    // cek apakah judul muncul
    expect(find.text('Workshop MuhamadNurWahid'), findsOneWidget);

    // cek workshop muncul
    expect(find.text('Flutter Mobile'), findsOneWidget);

    // cek tombol muncul
    expect(find.text('Gabung Workshop'), findsWidgets);
  });
}
