import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _challenges = prefs.getStringList('ff_challenges') ?? _challenges;
    });
    _safeInit(() {
      _fontSizeFactor = prefs.getDouble('ff_fontSizeFactor') ?? _fontSizeFactor;
    });
    _safeInit(() {
      _userPin = prefs.getString('ff_userPin') ?? _userPin;
    });
    _safeInit(() {
      _pinEnabled = prefs.getBool('ff_pinEnabled') ?? _pinEnabled;
    });
    _safeInit(() {
      _showDevMenu = prefs.getBool('ff_showDevMenu') ?? _showDevMenu;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<String> _challenges = [
    '«Выпей любимый чай или кофе максимально медленно, чувствуя каждый глоток»',
    '«Открой окно прямо сейчас и сделай 3 глубоких вдоха»',
    '«Удали сегодня 5 ненужных скриншотов из галереи»',
    '«Проведи следующий час полностью без телефона»',
    '«Включи любимый трек прямо сейчас и просто потанцуй или подвигайся под него».',
    '«Сделай легкий самомассаж шеи и плеч в течение двух минут».',
    '«Запиши в заметки одну вещь, за которую ты искренне благодарен сегодняшнему дню».',
    '«Посиди 2 минуты в полной тишине с закрытыми глазами, просто слушая свое дыхание».',
    '«Выпрями спину прямо сейчас, расправь плечи и сделай мягкий выдох».',
    '«Напиши приятное сообщение или комплимент близкому человеку просто так».',
    '«Посмотри в окно и найди глазами 3 красивые или необычные вещи».',
    '«Сделай сегодня то маленькое дело, которое откладывал всю неделю».',
    '«Выпей за день на один стакан чистой воды больше, чем обычно».',
    '«Сделай 5 глубоких вдохов и долгих выдохов прямо сейчас, опустив плечи».',
    '«Найди глазами вокруг себя любой предмет зеленого цвета и посмотри на него 15 секунд».',
    '«Отправь любимый мем или смешное видео другу, чтобы поднять ему настроение».',
    '«Посиди минуту с закрытыми глазами, просто слушая звуки вокруг себя».',
    'Сделай сегодня легкую растяжку всего тела в течение 3 минут».',
    '«Похвали себя вслух за любое, даже самое маленькое достижение за сегодня».',
    '«Проведи следующие 15 минут в абсолютной тишине, без музыки, видео и фона».',
    '«Замени сегодня 10 минут бездумного листания ленты на чтение книги».',
    '«Умойся прохладной водой, чтобы освежиться и перезагрузить мысли».',
    '«Съешь сегодня свой обед или ужин без телефона и телевизора перед глазами».',
    '«Посмотри в зеркало, улыбнись себе и скажи: \"Я справляюсь отлично!\"».'
  ];
  List<String> get challenges => _challenges;
  set challenges(List<String> value) {
    _challenges = value;
    prefs.setStringList('ff_challenges', value);
  }

  void addToChallenges(String value) {
    challenges.add(value);
    prefs.setStringList('ff_challenges', _challenges);
  }

  void removeFromChallenges(String value) {
    challenges.remove(value);
    prefs.setStringList('ff_challenges', _challenges);
  }

  void removeAtIndexFromChallenges(int index) {
    challenges.removeAt(index);
    prefs.setStringList('ff_challenges', _challenges);
  }

  void updateChallengesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    challenges[index] = updateFn(_challenges[index]);
    prefs.setStringList('ff_challenges', _challenges);
  }

  void insertAtIndexInChallenges(int index, String value) {
    challenges.insert(index, value);
    prefs.setStringList('ff_challenges', _challenges);
  }

  double _fontSizeFactor = 26.0;
  double get fontSizeFactor => _fontSizeFactor;
  set fontSizeFactor(double value) {
    _fontSizeFactor = value;
    prefs.setDouble('ff_fontSizeFactor', value);
  }

  String _userPin = '';
  String get userPin => _userPin;
  set userPin(String value) {
    _userPin = value;
    prefs.setString('ff_userPin', value);
  }

  bool _pinEnabled = false;
  bool get pinEnabled => _pinEnabled;
  set pinEnabled(bool value) {
    _pinEnabled = value;
    prefs.setBool('ff_pinEnabled', value);
  }

  bool _showDevMenu = false;
  bool get showDevMenu => _showDevMenu;
  set showDevMenu(bool value) {
    _showDevMenu = value;
    prefs.setBool('ff_showDevMenu', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
