import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:rotina_facil/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('aplicativo inicia e apresenta fluxo de autenticação', (tester) async {
    app.main();
    await tester.pumpAndSettle(const Duration(seconds: 2));
    // Requer Firebase de teste configurado e serviço de autenticação habilitado.
    expect(find.text('Rotina Fácil'), findsOneWidget);
  });
}
