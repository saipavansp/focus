import 'package:shared_preferences/shared_preferences.dart';

class WhitelistRepo {
  static const _kPrefix = 'whitelist_';

  Future<void> setExpiry(String platformId, int epochMs) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setInt('$_kPrefix$platformId', epochMs);
  }

  Future<int?> getExpiry(String platformId) async {
    final sp = await SharedPreferences.getInstance();
    return sp.getInt('$_kPrefix$platformId');
  }

  Future<void> clear(String platformId) async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove('$_kPrefix$platformId');
  }
}
