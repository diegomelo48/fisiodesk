import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';

/// Converte o valor salvo em `fotoUrl` em um ImageProvider.
///  - "data:image/...;base64,..." -> foto guardada no próprio banco
///  - "http(s)://..."            -> fotos antigas (ex.: do Storage do app Android)
///  - vazio/nulo                 -> null (use um ícone no lugar)
ImageProvider? fotoProvider(String? valor) {
  if (valor == null || valor.isEmpty) return null;
  if (valor.startsWith('data:')) {
    final i = valor.indexOf(',');
    if (i < 0) return null;
    try {
      return MemoryImage(base64Decode(valor.substring(i + 1)));
    } catch (_) {
      return null;
    }
  }
  return CachedNetworkImageProvider(valor);
}
