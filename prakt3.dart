import 'package:characters/characters.dart';
import 'dart:io';
import 'dart:math';
import 'dart:convert';

enum Mood{
  cool("\u{1F60E}", "взволнованный", 9),
  happy("\u{1F600}", "радостный", 8),
  sad("\u{1F622}", "грустный", 2);

  final String emoji;
  final String description;
  final int energy;

  const Mood(this.emoji, this.description, this.energy);
}

void main(){
  stdout.write("Введите ваше имя: ");
  String name = stdin.readLineSync(encoding: utf8) ?? "Гость";
  print("Генерируем случайное настроение...");

  var random=Random();
  var randomIndex=random.nextInt(Mood.values.length);
  Mood current=Mood.values[randomIndex];
  print("Привет, $name! Твое настроение: ${current.emoji} ${current.description} (энергия ${current.energy}/10)");

  String code=current.emoji.runes.first.toRadixString(16).toUpperCase();
  print("Юникод вашего эмодзи: U+$code");
  print("");

  stdout.write("Хотите просмотреть сложные эмодзи? (да/нет): ");
  String answer = stdin.readLineSync(encoding: utf8)?.toLowerCase() ?? "";
  if(answer=="да"){
    stdout.write("Введите комбинацию эмодзи: ");
    String complexEmoji = stdin.readLineSync(encoding: utf8) ?? "";
    print("\nАнализ строки \"$complexEmoji\":");
    print("- 16-битных единиц: ${complexEmoji.length}");
    print("- Кодовых точек: ${complexEmoji.runes.length}");
    print("- Реальных символов: ${complexEmoji.characters.length}");
       print("\nПодробный вывод юникода:");
    int counter = 1;
    for (int rune in complexEmoji.runes) {
      String char = String.fromCharCode(rune);
      String hex = rune.toRadixString(16).toUpperCase();
      print("Символ $counter: $char → U+$hex");
      counter++;
    }
    print("");
  }
  print("Спасибо, приходите снова!");
}
 
