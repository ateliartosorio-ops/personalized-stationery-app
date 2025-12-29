// Constantes da aplicação

import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  // API - Carregada seguramente do arquivo .env
  static String get geminiApiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  // A chave real nunca fica no código!

  // Dimensões A4 em milímetros
  static const double a4Width = 210;
  static const double a4Height = 297;

  // DPI para impressão
  static const int printDPI = 300;

  // Tamanhos de imagem
  static const int maxImageSize = 5242880; // 5MB

  // Textos padrão
  static const String appTitle = 'Papelaria Personalizada';
  static const String appSubtitle = 'Crie designs profissionais com IA';
  
  // Mensagens
  static const String uploadSuccess = 'Imagem carregada com sucesso!';
  static const String generatingArt = 'Gerando sua arte...';
  static const String generationSuccess = 'Arte gerada com sucesso!';
  static const String generationError = 'Erro ao gerar arte. Tente novamente.';
  static const String downloadSuccess = 'Arquivo baixado com sucesso!';
  static const String downloadError = 'Erro ao baixar arquivo.';
}

class AppColors {
  static const int primaryColor = 0xFF6B4CE6;
  static const int accentColor = 0xFFFF6B6B;
  static const int backgroundColor = 0xFFF7F7F7;
  static const int textColor = 0xFF2D3436;
  static const int successColor = 0xFF27AE60;
  static const int errorColor = 0xFFE74C3C;
  static const int warningColor = 0xFFF39C12;
}
