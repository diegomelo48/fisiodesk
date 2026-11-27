import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// Equivalente ao uso de FirebaseStorage.getInstance().getReference("FotosPerfil")
/// em CadastroActivity e PerfilFragment.
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> enviarFotoPerfil(String uid, File arquivo) async {
    final ref = _storage.ref('FotosPerfil').child('$uid.jpg');
    await ref.putFile(arquivo);
    return ref.getDownloadURL();
  }

  /// Equipe também usa fotos de perfil próprias (dialog_add_equipe.xml).
  Future<String> enviarFotoEquipe(String idMembro, File arquivo) async {
    final ref = _storage.ref('FotosEquipe').child('$idMembro.jpg');
    await ref.putFile(arquivo);
    return ref.getDownloadURL();
  }

  /// Apaga um arquivo a partir da URL de download. Ignora URL vazia e
  /// arquivo que já não existe.
  Future<void> excluirPorUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    try {
      await _storage.refFromURL(url).delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') rethrow;
    }
  }

  /// Apaga a foto de perfil do usuário (se existir).
  Future<void> excluirFotoPerfil(String uid) async {
    try {
      await _storage.ref('FotosPerfil').child('$uid.jpg').delete();
    } on FirebaseException catch (e) {
      if (e.code != 'object-not-found') rethrow;
    }
  }
}
