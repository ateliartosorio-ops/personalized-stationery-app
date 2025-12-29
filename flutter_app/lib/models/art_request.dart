class ArtRequest {
  final String imagePath;
  final String? customText;
  final DateTime createdAt;

  ArtRequest({
    required this.imagePath,
    this.customText,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'imagePath': imagePath,
      'customText': customText,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class ArtResponse {
  final String base64Image;
  final String prompt;
  final DateTime generatedAt;

  ArtResponse({
    required this.base64Image,
    required this.prompt,
    required this.generatedAt,
  });

  factory ArtResponse.fromJson(Map<String, dynamic> json) {
    return ArtResponse(
      base64Image: json['base64Image'] ?? '',
      prompt: json['prompt'] ?? '',
      generatedAt: DateTime.parse(json['generatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
