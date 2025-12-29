import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  late GenerativeModel _model;
  final String apiKey;

  // PROMPT MESTRE - Customize com seu próprio prompt
  static const String _systemPrompt = '''
Você é um especialista em design para papelaria personalizada.

Sua tarefa é:
1. Analisar a imagem fornecida
2. Extrair e limpar todos os elementos visuais da arte
3. Remover fundos, sombras e imperfeições
4. Recriar os elementos em um design limpo e profissional
5. Adaptar o texto fornecido pelo usuário se necessário
6. Gerar uma imagem pronta para impressão em A4 (210x297mm)
7. Otimizar para corte e acabamento

O design final deve:
- Ter fundo BRANCO
- Ser em alta resolução (300 DPI)
- Estar centrado na página A4
- Incluir o texto do usuário se fornecido
- Ser viável para corte e dobra
- Usar cores que se alinhem com a arte original
  ''';

  GeminiService({required this.apiKey}) {
    _initializeModel();
  }

  void _initializeModel() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
      systemPrompt: _systemPrompt,
    );
  }

  Future<String> generateArt({
    required File imageFile,
    required String? customText,
  }) async {
    try {
      // Converter imagem para base64
      final imageBytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(imageBytes);

      // Montar o prompt do usuário
      String userPrompt = 'Gere uma arte limpa e profissional para impressão em A4 baseada nesta imagem.';

      if (customText != null && customText.isNotEmpty) {
        userPrompt += '\n\nTexto para incluir na arte: $customText';
      }

      userPrompt += '\n\nGaranta que o resultado seja uma imagem PNG em alta resolução (300 DPI), pronta para impressão em papel A4.';

      // Enviar para a API Gemini
      final response = await _model.generateContent([
        Content.multi([
          TextPart(userPrompt),
          DataPart('image/jpeg', imageBytes),
        ]),
      ]);

      // Extrair e retornar a resposta
      if (response.text != null && response.text!.isNotEmpty) {
        return response.text!;
      } else {
        throw Exception('Nenhuma resposta válida da IA');
      }
    } catch (e) {
      throw Exception('Erro ao gerar arte: $e');
    }
  }

  Future<String> generateArtWithBase64({
    required String base64Image,
    required String? customText,
  }) async {
    try {
      String userPrompt = 'Gere uma arte limpa e profissional para impressão em A4 baseada nesta imagem.';

      if (customText != null && customText.isNotEmpty) {
        userPrompt += '\n\nTexto para incluir na arte: $customText';
      }

      userPrompt += '\n\nGaranta que o resultado seja uma imagem PNG em alta resolução (300 DPI), pronta para impressão em papel A4.';

      // Decodificar base64 para bytes
      final imageBytes = base64Decode(base64Image);

      final response = await _model.generateContent([
        Content.multi([
          TextPart(userPrompt),
          DataPart('image/jpeg', imageBytes),
        ]),
      ]);

      if (response.text != null && response.text!.isNotEmpty) {
        return response.text!;
      } else {
        throw Exception('Nenhuma resposta válida da IA');
      }
    } catch (e) {
      throw Exception('Erro ao gerar arte: $e');
    }
  }

  // Atualizar o System Prompt se necessário
  void updateSystemPrompt(String newPrompt) {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: apiKey,
      systemPrompt: newPrompt,
    );
  }
}
