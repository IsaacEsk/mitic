import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

class RealtimeDatabaseService {
  RealtimeDatabaseService._();

  static DatabaseReference? _currentVisitRef;
  static Future<void>? _visitCreation;

  static final FirebaseDatabase database = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://mitic-8cddc-default-rtdb.firebaseio.com/',
  );

  static Future<User> ensureSignedIn() async {
    final auth = FirebaseAuth.instance;
    final currentUser = auth.currentUser;
    if (currentUser != null) return currentUser;

    final credentials = await auth.signInAnonymously();
    return credentials.user ??
        (throw StateError('Firebase no devolvió un usuario autenticado.'));
  }

  static Future<void> logVisit() {
    final visitRef = _currentVisitRef ??= ref('logs/visitas').push();
    return _visitCreation ??= _createVisit(visitRef);
  }

  static Future<void> _createVisit(DatabaseReference visitRef) async {
    await ensureSignedIn();

    await visitRef.set({
      'timestamp': ServerValue.timestamp,
      'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
      'locale': PlatformDispatcher.instance.locale.toLanguageTag(),
    });
  }

  static Future<void> logSelectedLanguage(String language) async {
    if (!const {'es', 'en', 'fr'}.contains(language)) {
      throw ArgumentError.value(language, 'language', 'Idioma no soportado.');
    }

    try {
      await logVisit();
      await _currentVisitRef!.child('selectedLanguage').set(language);
    } on FirebaseException catch (error, stackTrace) {
      debugPrint(
        'No se pudo registrar el idioma seleccionado: ${error.message}',
      );
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  static Future<void> logTutorialChoice(String choice) async {
    if (!const {'skip', 'how_to_play'}.contains(choice)) {
      throw ArgumentError.value(
        choice,
        'choice',
        'Opción del tutorial no soportada.',
      );
    }

    try {
      await logVisit();
      await _currentVisitRef!.child('tutorialChoice').set(choice);
    } on FirebaseException catch (error, stackTrace) {
      debugPrint(
        'No se pudo registrar la opción del tutorial: ${error.message}',
      );
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  static Future<void> logGameModeChoice(String choice) async {
    if (!const {'computer', 'online'}.contains(choice)) {
      throw ArgumentError.value(
        choice,
        'choice',
        'Modo de juego no soportado.',
      );
    }

    try {
      await logVisit();
      await _currentVisitRef!.child('gameModeChoice').set(choice);
    } on FirebaseException catch (error, stackTrace) {
      debugPrint(
        'No se pudo registrar el modo de juego seleccionado: ${error.message}',
      );
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  static DatabaseReference ref(String path) => database.ref(path);
}
