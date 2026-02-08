class Image {
  final String medium;
  final String original;

  Image({required this.medium, required this.original});

  factory Image.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Image(
        medium: 'https://via.placeholder.com/100x150',
        original: 'https://via.placeholder.com/300x450',
      );
    }

    return Image(
      medium: json['medium'] ?? 'https://via.placeholder.com/100x150',
      original: json['original'] ?? 'https://via.placeholder.com/300x450',
    );
  }
}