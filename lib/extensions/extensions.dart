extension StringExtension on String {
  String get capitalized =>
      isEmpty ? this : this[0].toUpperCase() + substring(1);

  String get imageUriFormat => '${replaceAll(' ', '-')}.png'.removePolishChars;

  String get capitalizedWords => split(
    ' ',
  ).map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1)).join(' ');
  String get removePolishChars {
    const map = {
      'ą': 'a', 'ć': 'c', 'ę': 'e', 'ł': 'l', 'ń': 'n',
      'ó': 'o', 'ś': 's', 'ź': 'z', 'ż': 'z',
      'Ą': 'A', 'Ć': 'C', 'Ę': 'E', 'Ł': 'L', 'Ń': 'N',
      'Ó': 'O', 'Ś': 'S', 'Ź': 'Z', 'Ż': 'Z',
    };
    return map.entries.fold(this, (s, e) => s.replaceAll(e.key, e.value));
  }
}
