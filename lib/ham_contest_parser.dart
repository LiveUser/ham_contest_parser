class HamContestEntry{
  new({
    required this.callSign,
    required this.dateTime,
    required this.band,
    required this.mode,
    required this.frequency,
  });
  final String callSign;
  final DateTime dateTime;
  final String band;
  final String mode;
  final String frequency;
}
DateTime _parseQsoDate(String qsoDate) {
  final year = int.parse(qsoDate.substring(0, 4));
  final month = int.parse(qsoDate.substring(4, 6));
  final day = int.parse(qsoDate.substring(6, 8));
  return DateTime.utc(year, month, day);
}

DateTime _parseQsoTime(String qsoTime) {
  final padded = qsoTime.padRight(6, '0');
  final hour = int.parse(padded.substring(0, 2));
  final minute = int.parse(padded.substring(2, 4));
  final second = int.parse(padded.substring(4, 6));

  return DateTime.utc(0, 0, 0, hour, minute, second);
}

List<HamContestEntry> parseAdif(String fileContents){
  List<HamContestEntry> parsedEntries = [];
  List<String> entries = fileContents.split(RegExp(r'(\r?\n){2,}'));
  for(String entry in entries){
    if(entry.contains("<CALL")){
      List<String> fields = entry.split("\n");
      String callSign = "";
      DateTime dateTime = DateTime(0);
      DateTime time = DateTime(0);
      String band = "";
      String mode = "";
      String frequency = "";
      //Parse fields
      for(String field in fields){
        if(field.startsWith("<CALL")){
          callSign = field.substring(field.lastIndexOf(">") + 1);
        }else if(field.startsWith("<QSO_DATE")){
          dateTime = _parseQsoDate(field.substring(field.lastIndexOf(">") + 1));
        }else if(field.startsWith("<TIME_ON")){
          time = _parseQsoTime(field.substring(field.lastIndexOf(">") + 1));
        }else if(field.startsWith("<BAND")){
          band = field.substring(field.lastIndexOf(">") + 1);
        }else if(field.startsWith("<MODE:3>")){
          mode = field.substring(field.lastIndexOf(">") + 1);
        }else if(field.startsWith("<FREQ")){
          frequency = field.substring(field.lastIndexOf(">") + 1);
        }else{
          //Do nothing
        }
      }
      //Add date and time together
      dateTime.add(Duration(
        hours: time.hour,
        minutes: time.minute,
        seconds: time.second,
      ));
      parsedEntries.add(HamContestEntry(
        callSign: callSign, 
        dateTime: dateTime, 
        band: band, 
        mode: mode, 
        frequency: frequency,
      ));
    }else{
      //Ignore block
    }
  }
  return parsedEntries;
}
List<HamContestEntry> parseCabrillo(String fileContents){
  List<HamContestEntry> parsedEntries = [];
  List<String> entries = fileContents.split("\n");
  for(String entry in entries){
    if(entry.startsWith("QSO:")){
      List<String> fields = entry.split(RegExp(r'\s+'));
      String callSign = fields[8];
      List<String> splitDate = fields[3].split("-");
      DateTime dateTime = DateTime.utc(int.parse(splitDate[0]),int.parse(splitDate[0]),int.parse(splitDate[0]));
      DateTime time = _parseQsoTime(fields[4]);
      //Add date and time together
      dateTime.add(Duration(
        hours: time.hour,
        minutes: time.minute,
        seconds: time.second,
      ));
      String band = "";
      String mode = fields[2];
      String frequency = fields[1];
      parsedEntries.add(HamContestEntry(
        callSign: callSign, 
        dateTime: dateTime, 
        band: band, 
        mode: mode, 
        frequency: frequency,
      ));
    }else{
      //Ignore block
    }
  }
  return parsedEntries;
}