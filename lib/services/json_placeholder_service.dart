import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/comentario_api.dart';
import '../models/post_api.dart';
import '../models/usuario_api.dart';

class JsonPlaceholderService {
  static final Uri _baseUri = Uri.https('jsonplaceholder.typicode.com');
  final http.Client _client;

  JsonPlaceholderService({http.Client? client})
    : _client = client ?? http.Client();

  Future<UsuarioApi?> buscarUsuario(String username) async {
    final uri = _baseUri.replace(
      path: '/users',
      queryParameters: {'username': username.trim()},
    );
    final response = await _client.get(uri);
    _validarResposta(response);
    final dados = jsonDecode(response.body) as List<dynamic>;
    if (dados.isEmpty) return null;
    return UsuarioApi.fromJson(dados.first as Map<String, dynamic>);
  }

  Future<List<PostApi>> buscarPostsDoUsuario(int userId) async {
    final uri = _baseUri.replace(
      path: '/posts',
      queryParameters: {'userId': '$userId'},
    );
    final response = await _client.get(uri);
    _validarResposta(response);
    final dados = jsonDecode(response.body) as List<dynamic>;
    return dados
        .map((item) => PostApi.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<ComentarioApi>> buscarComentarios(int postId) async {
    final uri = _baseUri.replace(
      path: '/comments',
      queryParameters: {'postId': '$postId'},
    );
    final response = await _client.get(uri);
    _validarResposta(response);
    final dados = jsonDecode(response.body) as List<dynamic>;
    return dados
        .map((item) => ComentarioApi.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  void _validarResposta(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('A API respondeu com o status ${response.statusCode}.');
    }
  }

  void dispose() => _client.close();
}
