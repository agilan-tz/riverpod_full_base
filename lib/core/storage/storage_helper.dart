import 'package:shared_preferences/shared_preferences.dart';

class StorageHelper {
  static SharedPreferences? _prefs;

  /// Initialize once (optional, for better performance)
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Write data of any supported type
  static Future<void> write(String key, dynamic value) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();

    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    } else {
      throw Exception("Unsupported type for SharedPreferences: ${value.runtimeType}");
    }
  }

  /// Read data with correct type inference
  static Future<T?> read<T>(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();

    if (!prefs.containsKey(key)) return null;

    final value = prefs.get(key);

    // Type-safe cast
    if (value is T) {
      return value;
    } else {
      // Optional: warn if mismatched type is requested
      throw Exception(
        "Type mismatch: stored value for '$key' is ${value.runtimeType}, but requested as $T",
      );
    }
  }

  /// Read String directly (optional helper)
  static Future<String?> readString(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  /// Read Int directly
  static Future<int?> readInt(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  /// Read Bool directly
  static Future<bool?> readBool(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  /// Check if key exists
  static Future<bool> has(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    return prefs.containsKey(key);
  }

  /// Remove specific key
  static Future<void> remove(String key) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  /// Clear all storage
  static Future<void> clear() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
