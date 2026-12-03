# Ham Contest Parser
A simple parser for Ham radio contests. Hecho en Puerto Rico por Radames Jomuel Valentin Reyes

## Examples
### Adif
~~~dart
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
~~~
### Cabrillo
~~~dart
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
~~~