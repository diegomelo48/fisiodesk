import 'dart:convert';
import 'dart:io';

/// Guarda fotos SEM usar o Firebase Storage (que exige o plano pago Blaze).
///
/// A imagem (já reduzida pelo image_picker para ~300px) é convertida em um
/// texto "data:image/jpeg;base64,..." e salva no próprio registro do Realtime
/// Database, no campo `fotoUrl`. Para exibir, use `fotoProvider()`.
///
/// Limite: o registro deve continuar pequeno, por isso a foto precisa ser
/// reduzida ao escolher (veja os pickImage com maxWidth/imageQuality).
class FotoService {
  static const int _limiteBytes = 150 * 1024; // 150 KB por foto

  Future<String> codificar(File arquivo) async {
    final bytes = await arquivo.readAsBytes();
    if (bytes.length > _limiteBytes) {
      throw const FormatException('Imagem muito grande. Escolha outra foto.');
    }
    return 'data:image/jpeg;base64,${base64Encode(bytes)}';
  }
}
