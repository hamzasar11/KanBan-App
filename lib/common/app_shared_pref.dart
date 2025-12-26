import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPref {
  //
  static AppSharedPref instance = AppSharedPref.init();

  AppSharedPref.init();

  AppSharedPref? appSharedPref;

  //
  setIsAppRunFirstTime(bool key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("is_app_run_first_time", key);
  }

  getIsAppRunFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var result = prefs.getBool("is_app_run_first_time") ?? true;
    return result;
  }
}
