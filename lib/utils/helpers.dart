class Helpers {
  static String formatTime(int sec) {
    int min = sec ~/ 60;
    int s = sec % 60;
    return "$min:${s.toString().padLeft(2, '0')}";
  }
}