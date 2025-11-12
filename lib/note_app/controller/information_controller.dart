import 'package:shared_preferences/shared_preferences.dart';

class InformationController {
  List<String> list = [];

  Future<void> setData(List<String> newList) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setStringList('item' , newList);
  }

  Future<void> getData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
       list= sharedPreferences.getStringList('item',) ?? [];
  }

  // TODO aro onnovabe data get kora jay
  // Future<List<String>> getDataAnother() async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   return sharedPreferences.getStringList('item',) ?? [];
  // }
}