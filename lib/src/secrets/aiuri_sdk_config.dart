abstract interface class AiuriSDKConfig {
  AiuriSDKConfig({required this.supabaseUrl, required this.supabaseAnonKey});
  final String supabaseUrl;
  final String supabaseAnonKey;
}
