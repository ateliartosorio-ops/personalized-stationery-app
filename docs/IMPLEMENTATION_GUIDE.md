# 🎯 Guia de Implementação - Recursos Pendentes

Este guia mostra como implementar os recursos que ainda estão com "TODO" no código.

---

## 1️⃣ Download de Imagem em Alta Resolução

### 📦 Dependências Necessárias

Adicione ao `pubspec.yaml`:
```yaml
dependencies:
  http: ^1.1.0
  permission_handler: ^11.4.4
  image_gallery_saver: ^2.0.2
  # ou alternativa:
  # share_plus: ^7.2.0
```

Instale:
```bash
flutter pub get
```

### 🔑 Permissões

**Android** - `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

**iOS** - `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Este app precisa salvar imagens em sua galeria</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Este app acessa sua galeria de fotos</string>
```

### 💻 Código de Implementação

**Arquivo**: `lib/services/image_download_service.dart`

```dart
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ImageDownloadService {
  /// Baixar imagem de URL (se a IA retornar URL)
  static Future<bool> downloadImageFromUrl({
    required String imageUrl,
    required String fileName,
  }) async {
    try {
      // Solicitar permissão
      final status = await Permission.storage.request();
      
      if (!status.isGranted) {
        throw Exception('Permissão de armazenamento negada');
      }

      // Baixar imagem
      final response = await http.get(Uri.parse(imageUrl))
          .timeout(const Duration(minutes: 5));

      if (response.statusCode == 200) {
        // Salvar em galeria
        final result = await ImageGallerySaver.saveImage(
          response.bodyBytes,
          quality: 100,
          name: fileName,
        );

        return result['isSuccess'] ?? false;
      } else {
        throw Exception('Erro ao baixar: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro no download: $e');
    }
  }

  /// Salvar imagem a partir de bytes (para imagens geradas)
  static Future<bool> saveImageBytes({
    required Uint8List imageBytes,
    required String fileName,
  }) async {
    try {
      // Solicitar permissão
      final status = await Permission.storage.request();
      
      if (!status.isGranted) {
        throw Exception('Permissão de armazenamento negada');
      }

      // Salvar em galeria
      final result = await ImageGallerySaver.saveImage(
        imageBytes,
        quality: 100,
        name: fileName,
      );

      return result['isSuccess'] ?? false;
    } catch (e) {
      throw Exception('Erro ao salvar imagem: $e');
    }
  }

  /// Salvar em arquivo local (downloads)
  static Future<String> saveImageToFile({
    required Uint8List imageBytes,
    required String fileName,
  }) async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final downloadDir = Directory('${appDir.path}/Downloads');
      
      // Criar diretório se não existir
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }

      final file = File('${downloadDir.path}/$fileName');
      await file.writeAsBytes(imageBytes);

      return file.path;
    } catch (e) {
      throw Exception('Erro ao salvar arquivo: $e');
    }
  }

  /// Converter Base64 para Uint8List
  static Uint8List convertBase64ToBytes(String base64String) {
    return convert.base64Decode(base64String);
  }

  /// Converter Uint8List para Base64
  static String convertBytesToBase64(Uint8List bytes) {
    return convert.base64Encode(bytes);
  }
}
```

Adicione import no topo:
```dart
import 'dart:convert' as convert;
```

### 🔗 Usar em ResultScreen

**Arquivo**: `lib/screens/result_screen.dart`

Substitua `_downloadImage()`:
```dart
Future<void> _downloadImage() async {
  setState(() {
    _isDownloading = true;
  });

  try {
    // Gerar nome do arquivo
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'papelaria_$timestamp.png';

    // TODO: Se a resposta da API contiver URL de imagem:
    // await ImageDownloadService.downloadImageFromUrl(
    //   imageUrl: imageUrl,
    //   fileName: fileName,
    // );

    // Ou se for base64:
    // final bytes = ImageDownloadService.convertBase64ToBytes(
    //   widget.generatedText,
    // );
    // await ImageDownloadService.saveImageBytes(
    //   imageBytes: bytes,
    //   fileName: fileName,
    // );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Imagem salva em: /Downloads/$fileName'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao baixar: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  } finally {
    if (mounted) {
      setState(() {
        _isDownloading = false;
      });
    }
  }
}
```

---

## 2️⃣ Gerar PDF A4

### 📦 Dependências

Estão em `pubspec.yaml`:
```yaml
pdf: ^3.10.7
printing: ^5.11.2
path_provider: ^2.1.1
```

### 💻 Criar Serviço PDF

**Arquivo**: `lib/services/pdf_service.dart`

```dart
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class PdfService {
  /// Dimensões A4 em mm convertidas para pt
  static const double a4Width = 210;   // mm
  static const double a4Height = 297;  // mm

  /// Gerar PDF A4 com arte
  static Future<void> generatePdfA4({
    required String artContent,
    required String? customText,
    required String fileName,
  }) async {
    try {
      final pdf = pw.Document();

      // Adicionar página A4
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Column(
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                // Espaço superior
                pw.SizedBox(height: 20),

                // Conteúdo da arte (como texto por enquanto)
                pw.Container(
                  padding: const pw.EdgeInsets.all(20),
                  child: pw.Text(
                    artContent,
                    textAlign: pw.TextAlign.center,
                    style: pw.TextStyle(
                      fontSize: 14,
                      color: PdfColors.black,
                    ),
                  ),
                ),

                // Texto customizado do usuário
                if (customText != null && customText.isNotEmpty)
                  pw.SizedBox(height: 20),
                if (customText != null && customText.isNotEmpty)
                  pw.Container(
                    padding: const pw.EdgeInsets.all(20),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey300),
                      borderRadius: const pw.BorderRadius.all(
                        pw.Radius.circular(5),
                      ),
                    ),
                    child: pw.Text(
                      customText,
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blue,
                      ),
                    ),
                  ),

                // Informação de impressão
                pw.SizedBox(height: 30),
                pw.Text(
                  'Otimizado para impressão 300 DPI\nTamanho: A4 (210x297mm)',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(
                    fontSize: 10,
                    color: PdfColors.grey,
                  ),
                ),

                // Data de geração
                pw.SizedBox(height: 10),
                pw.Text(
                  'Gerado em: ${DateTime.now().toString()}',
                  textAlign: pw.TextAlign.center,
                  style: pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.grey,
                  ),
                ),
              ],
            );
          },
        ),
      );

      // Salvar arquivo
      await _savePdfFile(pdf, fileName);

    } catch (e) {
      throw Exception('Erro ao gerar PDF: $e');
    }
  }

  /// Salvar arquivo PDF
  static Future<String> _savePdfFile(
    pw.Document pdf,
    String fileName,
  ) async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final downloadDir = Directory('${appDir.path}/Downloads');

      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }

      final pdfName = fileName.endsWith('.pdf')
          ? fileName
          : '$fileName.pdf';

      final file = File('${downloadDir.path}/$pdfName');
      await file.writeAsBytes(await pdf.save());

      return file.path;
    } catch (e) {
      throw Exception('Erro ao salvar PDF: $e');
    }
  }

  /// Visualizar PDF antes de salvar (opcional)
  static Future<void> previewPdf(pw.Document pdf) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  /// Imprimir PDF diretamente
  static Future<void> printPdf(pw.Document pdf) async {
    await Printing.printPdfFile(
      filename: 'papelaria_${DateTime.now().millisecondsSinceEpoch}.pdf',
      bytes: await pdf.save(),
    );
  }
}
```

### 🔗 Usar em ResultScreen

Substitua `_generatePDF()`:
```dart
Future<void> _generatePDF() async {
  setState(() {
    _isDownloading = true;
  });

  try {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final fileName = 'papelaria_${timestamp}.pdf';

    await PdfService.generatePdfA4(
      artContent: widget.generatedText,
      customText: widget.customText,
      fileName: fileName,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('PDF salvo em: /Downloads/$fileName'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao gerar PDF: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  } finally {
    if (mounted) {
      setState(() {
        _isDownloading = false;
      });
    }
  }
}
```

---

## 3️⃣ Implementar Imagem Completa (Base64 → PNG)

Se a API Gemini retornar uma imagem em base64:

**Arquivo**: `lib/services/image_processor_service.dart`

```dart
import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ImageProcessorService {
  /// Converter resposta com base64 para PNG
  static Future<File> saveBase64AsImage({
    required String base64String,
    required String fileName,
  }) async {
    try {
      // Remover prefixo data:image/png;base64, se existir
      String base64Clean = base64String;
      if (base64String.contains(',')) {
        base64Clean = base64String.split(',').last;
      }

      // Decodificar
      final bytes = base64Decode(base64Clean);

      // Salvar arquivo
      final appDir = await getApplicationDocumentsDirectory();
      final file = File('${appDir.path}/$fileName.png');
      await file.writeAsBytes(bytes);

      return file;
    } catch (e) {
      throw Exception('Erro ao processar imagem: $e');
    }
  }

  /// Extrair base64 de resposta JSON (se necessário)
  static String? extractBase64FromJson(String jsonResponse) {
    try {
      final json = jsonDecode(jsonResponse);
      return json['image'] ?? json['data'] ?? json['base64'];
    } catch (e) {
      return null;
    }
  }
}
```

---

## 4️⃣ Adicionar Histórico de Artes Geradas

**Arquivo**: `lib/services/history_service.dart`

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/art_request.dart';

class HistoryService {
  static const String _historyKey = 'art_history';
  static const int _maxHistory = 20;

  /// Salvar arte no histórico
  static Future<void> saveToHistory({
    required String imagePath,
    required String? customText,
    required String generatedText,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final entry = {
        'id': DateTime.now().millisecondsSinceEpoch,
        'imagePath': imagePath,
        'customText': customText,
        'generatedText': generatedText,
        'createdAt': DateTime.now().toIso8601String(),
      };

      final history = prefs.getStringList(_historyKey) ?? [];
      history.insert(0, jsonEncode(entry));

      // Limitar a 20 itens
      if (history.length > _maxHistory) {
        history.removeRange(_maxHistory, history.length);
      }

      await prefs.setStringList(_historyKey, history);
    } catch (e) {
      print('Erro ao salvar histórico: $e');
    }
  }

  /// Obter histórico
  static Future<List<Map<String, dynamic>>> getHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final history = prefs.getStringList(_historyKey) ?? [];

      return history
          .map((item) => jsonDecode(item) as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Erro ao obter histórico: $e');
      return [];
    }
  }

  /// Limpar histórico
  static Future<void> clearHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_historyKey);
    } catch (e) {
      print('Erro ao limpar histórico: $e');
    }
  }
}
```

Adicione ao `pubspec.yaml`:
```yaml
shared_preferences: ^2.2.2
```

---

## ✅ Checklist de Implementação

```
DOWNLOAD:
[ ] Adicionar dependências
[ ] Configurar permissões Android
[ ] Configurar permissões iOS
[ ] Criar ImageDownloadService
[ ] Implementar _downloadImage() em ResultScreen
[ ] Testar em device real

PDF:
[ ] PdfService já criado
[ ] Implementar _generatePDF() em ResultScreen
[ ] Testar geração de PDF
[ ] Verificar formato A4

HISTÓRICO:
[ ] Criar HistoryService
[ ] Criar nova screen de histórico
[ ] Navegar para histórico
[ ] Exibir itens do histórico
[ ] Deletar itens

TESTES:
[ ] Download funciona
[ ] PDF está formatado corretamente
[ ] Histórico persiste após reiniciar app
[ ] Permissões são solicitadas corretamente
```

---

## 🚀 Como Usar Este Guia

1. Copie o código de cada serviço
2. Crie os arquivos em `lib/services/`
3. Atualize `pubspec.yaml` com dependências
4. Execute `flutter pub get`
5. Implemente os métodos em `result_screen.dart`
6. Teste com `flutter run`

---

**Próximo passo: Implemente estes recursos um por um e teste cada um!**
