extension StringExtensions on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get titleCase {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  bool get isValidUrl {
    return Uri.tryParse(this)?.hasAbsolutePath ?? false;
  }

  bool get isM3uUrl {
    final lower = toLowerCase();
    return lower.endsWith('.m3u') ||
        lower.endsWith('.m3u8') ||
        lower.contains('m3u') ||
        lower.contains('get.php') ||
        lower.contains('playlist');
  }
}
