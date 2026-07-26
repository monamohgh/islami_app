import 'package:shared_preferences/shared_preferences.dart';

//todo:save data =>write data
void saveLastSuraIndex(int newSuraIndex) async {
  ///creating object
  final SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
  //todo:get List from shared prefs
  /// If I open the app and i don't have most recent suras the list will be empty in the first time
  List<String> mostRecentList = sharedPrefs.getStringList('most_recent') ?? [];
  //todo:duplicate
  if (mostRecentList.contains('$newSuraIndex')) {
    mostRecentList.remove('$newSuraIndex');
    mostRecentList.insert(0, '$newSuraIndex');
  } else {
    //todo:add suraIndex in mostRecentList
    mostRecentList.insert(0, '$newSuraIndex');
  }
//todo:limit
  if(mostRecentList.length>5){
    mostRecentList.removeLast();
  }
  //todo:save suraIndex
  // I need list of int but i only have list of string i need to convert it to int
  sharedPrefs.setStringList('most_recent', mostRecentList);
}


