import 'dart:io';
import 'dart:math';
import 'dart:convert';
import 'package:characters/characters.dart';

enum Mood {
    happy,
    sad,
    excited,
    tired,
    calm,
    angry,
    loved,
    cool
    }

void main() {
    print('Введите ваше имя:');
    String? name = stdin.readLineSync(encoding:utf8);
    name = name != null && name.isNotEmpty ? name : 'Гость';
    
    print('\nГенерируем случайное настроение...');
    
    final random = Random();
    final moods = Mood.values;
    final randomMood = moods[random.nextInt(moods.length)];
    
    String emoji = getMoodEmoji(randomMood);
    String description = getMoodDescription(randomMood);
    int energy = getMoodEnergy(randomMood);
    
    print('Привет, $name! Твое настроение: $emoji $description (энергия: $energy/10)');
    
    int codePoint = emoji.runes.first;
    String unicodeFormatted = 'U+${codePoint.toRadixString(16).toUpperCase()}';
    print('\nЮникод вашего эмодзи: $unicodeFormatted');
    
    while (true) {

        print('\nХотите просмотреть сложные эмодзи? (да/нет):');
        String? answer = stdin.readLineSync(encoding:utf8)?.toLowerCase();

        if (answer == 'нет' || answer == 'no') {
            print('\nСпасибо, приходите снова!');
            return;

        } else if (answer == 'да' || answer == 'yes') {
            print('Введите комбинацию эмодзи:');
            String? input = stdin.readLineSync(encoding:utf8);
            
            if (input == null || input.isEmpty) {
                print('Строка не может быть пустой!');
                continue;
            }
            
            String cleanInput = input.replaceAll('\u{FFFD}', '');

            print('\nАнализ строки "$cleanInput":');
            print('- 16-битных единиц: ${cleanInput.length}');
            print('- Кодовых точек: ${cleanInput.runes.length}');
            print('- Реальных символов: ${cleanInput.characters.length}');
            
            print('\nПодробный вывод юникода:');
            
            int index = 0;
            for (var rune in cleanInput.runes) {
                index++;
                String char = String.fromCharCode(rune);
                String unicode = 'U+${rune.toRadixString(16).toUpperCase()}';
                print('Символ $index: $char → $unicode');
            }
            print('\nСпасибо, приходите снова!');
            return;

        } else {
            print('Неизвестная команда');
            continue;
        }
    }
}

String getMoodEmoji(Mood mood) {
    switch (mood) {
        case Mood.happy: return '\u{1F600}';
        case Mood.sad: return '\u{1F622}';
        case Mood.excited: return '\u{1F603}';
        case Mood.tired: return '\u{1F634}';
        case Mood.calm: return '\u{1F60C}';
        case Mood.angry: return '\u{1F620}';
        case Mood.loved: return '\u{1F60D}';
        case Mood.cool: return '\u{1F60E}';
    }
}

String getMoodDescription(Mood mood) {
    switch (mood) {
        case Mood.happy: return 'счастливый';
        case Mood.sad: return 'грустный';
        case Mood.excited: return 'восторженный';
        case Mood.tired: return 'уставший';
        case Mood.calm: return 'спокойный';
        case Mood.angry: return 'злой';
        case Mood.loved: return 'влюбленный';
        case Mood.cool: return 'взволнованный';
    }
}

int getMoodEnergy(Mood mood) {
    switch (mood) {
        case Mood.happy: return 8;
        case Mood.sad: return 3;
        case Mood.excited: return 10;
        case Mood.tired: return 2;
        case Mood.calm: return 6;
        case Mood.angry: return 4;
        case Mood.loved: return 9;
        case Mood.cool: return 9;
    }
}
