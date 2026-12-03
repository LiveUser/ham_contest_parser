import 'package:ham_contest_parser/ham_contest_parser.dart';
import 'package:test/test.dart';
import 'dart:io';

void main() {
  test('Parse Adif', () {
    String text = File("./files/test.adif").readAsStringSync();
    List<HamContestEntry> entries = parseAdif(text);
    for(HamContestEntry hamContestEntry in entries){
      print("-----------------------");
      print(hamContestEntry.callSign);
      print(hamContestEntry.dateTime.toString());
      print(hamContestEntry.band);
      print(hamContestEntry.mode);
      print(hamContestEntry.frequency);
    }
  });
  test('Parse Cabrillo', () {
    String text = File("./files/test.cbr").readAsStringSync();
    List<HamContestEntry> entries = parseCabrillo(text);
    for(HamContestEntry hamContestEntry in entries){
      print("-----------------------");
      print(hamContestEntry.callSign);
      print(hamContestEntry.dateTime.toString());
      print(hamContestEntry.band);
      print(hamContestEntry.mode);
      print(hamContestEntry.frequency);
    }
  });
}
