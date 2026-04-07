import 'package:aiuri_sdk/src/secrets/aiuri_sdk_config.dart';
import 'package:iod/iod.dart';
import 'package:aiuri_sdk/src/contracts/contracts.dart';
import 'package:aiuri_sdk/src/implementations/auth_implementation.dart';
import 'package:aiuri_sdk/src/implementations/database_implementations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AiuriSDK {
  Future<void> init(AiuriSDKConfig config) async {
    final instance = await Supabase.initialize(
      url: config.supabaseUrl,
      anonKey: config.supabaseAnonKey,
    );

    IoD.register<DatabaseContract>(DatabaseImplementations(instance));
    IoD.register<AuthContract>(AuthImplementation(instance));
  }

  /// return an instance from database, certified that the repository was instantiated before.
  DatabaseContract get database {
    try {
      return IoD.read<DatabaseContract>();
    } catch (_) {
      throw Exception(
        "Repository not instantiated, please, call the init function before use it.",
      );
    }
  }

  /// return an instance from authentication service, certified that the repository was instantiated before.
  AuthContract get authentication {
    try {
      return IoD.read<AuthContract>();
    } catch (_) {
      throw Exception(
        "Repository not instantiated, please, call the init function before use it.",
      );
    }
  }
}
