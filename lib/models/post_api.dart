class PostApi {
  const PostApi({
    required this.id,
    required this.userId,
    required this.titulo,
    required this.conteudo,
  });

  final int id;
  final int userId;
  final String titulo;
  final String conteudo;

  factory PostApi.fromJson(Map<String, dynamic> json) {
    return PostApi(
      id: json['id'] as int,
      userId: json['userId'] as int,
      titulo: json['title'] as String? ?? '',
      conteudo: json['body'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': id,
    'title': titulo,
    'body': conteudo,
  };
}
