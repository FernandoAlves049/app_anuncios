class ComentarioApi {
  const ComentarioApi({
    required this.postId,
    required this.id,
    required this.nome,
    required this.email,
    required this.conteudo,
  });

  final int postId;
  final int id;
  final String nome;
  final String email;
  final String conteudo;

  factory ComentarioApi.fromJson(Map<String, dynamic> json) {
    return ComentarioApi(
      postId: json['postId'] as int,
      id: json['id'] as int,
      nome: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      conteudo: json['body'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'postId': postId,
    'id': id,
    'name': nome,
    'email': email,
    'body': conteudo,
  };
}
