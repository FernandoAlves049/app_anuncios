class UsuarioApi {
  const UsuarioApi({
    required this.id,
    required this.nome,
    required this.username,
    required this.email,
    required this.telefone,
    required this.website,
    required this.empresa,
  });

  final int id;
  final String nome;
  final String username;
  final String email;
  final String telefone;
  final String website;
  final Map<String, dynamic> empresa;

  factory UsuarioApi.fromJson(Map<String, dynamic> json) {
    return UsuarioApi(
      id: json['id'] as int,
      nome: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      telefone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
      empresa: Map<String, dynamic>.from(
        (json['company'] as Map?) ?? const <String, dynamic>{},
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': nome,
    'username': username,
    'email': email,
    'phone': telefone,
    'website': website,
    'company': empresa,
  };
}
