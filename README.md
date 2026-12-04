# Rotina Fácil — projeto Flutter acadêmico

Projeto-base desenvolvido para a atividade **Desenvolvimento Mobile II — Aplicação Flutter conectada**.

> **Estado honesto da entrega:** este pacote contém código-fonte, regras, testes e instruções. Não foi executado com Flutter neste ambiente. Firebase, Android SDK, credenciais, APK/AAB, instalação em dispositivo e evidências de execução ainda precisam ser configurados/verificados. Não use resultados fictícios no relatório.

## Funcionalidades previstas no código
- MVVM com `TasksPage` (View), `TaskViewModel` e `TaskRepository`.
- Estados loading, sucesso, vazio e erro com ação de retry.
- Serviço Web Open-Meteo com timeout e validação de resposta.
- Cache local por UID com SharedPreferences e fallback offline.
- Firebase Authentication: cadastro, login, restauração e logout.
- CRUD de tarefas em subcoleção por usuário.
- Regras Firestore que vinculam leitura/escrita ao UID autenticado.
- Seleção de imagem da galeria via `image_picker`, sem upload e sem alterar dados em caso de cancelamento.
- Testes unitários iniciais, widget e integração (integração depende de Firebase de teste).

## Pré-requisitos
- Flutter SDK compatível com Dart 3.3+
- Android Studio/Android SDK
- Projeto Firebase criado por você/professor, com Authentication (E-mail/Senha) e Cloud Firestore habilitados.
- `google-services.json` em `android/app/` (não versionar credenciais ou arquivos privados).

## Preparação
1. Gere a estrutura nativa padrão com `flutter create . --platforms=android` na raiz, se ela ainda não existir.
2. Configure Firebase para Android com FlutterFire CLI (`dart pub global activate flutterfire_cli`; `flutterfire configure`). Se o projeto gerar `firebase_options.dart`, adapte `main.dart` para `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)`.
3. Ative Email/Password no Firebase Authentication.
4. Publique `firestore.rules` no Firestore Rules.
5. Execute:
   - `flutter pub get`
   - `dart format .`
   - `flutter analyze`
   - `flutter test`
   - `flutter test integration_test/app_test.dart -d <device-id>`
   - `flutter run`
   - `flutter build apk --release`
   - `flutter build appbundle --release`

## Segurança e privacidade
- Nunca publique `google-services.json` de projeto privado, chaves de assinatura, tokens ou senhas.
- As regras devem ser implantadas e testadas no Firebase real/emulador; arquivo local sozinho não protege o banco.
- O app usa coordenadas fixas aproximadas de Lavras para demonstrar a consulta meteorológica; não solicita GPS.
- A imagem escolhida permanece local e não é enviada ao servidor.

## Limitações conhecidas para resolver antes da avaliação
- A configuração Firebase nativa não está incluída; é específica do projeto e pacote Android.
- O fluxo de integração precisa de conta/ambiente Firebase de teste.
- Os testes precisam ser executados e, se necessário, ajustados após a configuração.
- O cache local é simples; em cenários multi-dispositivo, sincronização/conflitos exigem validação adicional.
- A interface de anexos informa seleção/cancelamento; ainda não há persistência do arquivo em armazenamento durável.
- Gere a estrutura Android padrão com `flutter create .` antes de tentar compilar.
