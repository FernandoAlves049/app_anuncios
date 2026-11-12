import 'package:flutter/material.dart';

import '../models/post_api.dart';
import '../models/usuario_api.dart';
import '../services/json_placeholder_service.dart';
import 'comentarios_api_page.dart';
import 'login_api_page.dart';

class PostsApiPage extends StatefulWidget {
  const PostsApiPage({super.key, required this.usuario, required this.api});

  final UsuarioApi usuario;
  final JsonPlaceholderService api;

  @override
  State<PostsApiPage> createState() => _PostsApiPageState();
}

class _PostsApiPageState extends State<PostsApiPage> {
  late Future<List<PostApi>> _posts;

  @override
  void initState() {
    super.initState();
    _posts = widget.api.buscarPostsDoUsuario(widget.usuario.id);
  }

  void _atualizar() {
    setState(() => _posts = widget.api.buscarPostsDoUsuario(widget.usuario.id));
  }

  void _sair() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginApiPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus posts'),
        actions: [
          IconButton(
            onPressed: _atualizar,
            tooltip: 'Atualizar',
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            onPressed: _sair,
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  child: Text(
                    widget.usuario.username.characters.first.toUpperCase(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.usuario.nome,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '@${widget.usuario.username} · ${widget.usuario.email}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<PostApi>>(
              future: _posts,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return _EstadoLista(
                    icone: Icons.cloud_off_outlined,
                    mensagem: 'Não foi possível carregar os posts.',
                    acao: TextButton.icon(
                      onPressed: _atualizar,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar novamente'),
                    ),
                  );
                }
                final posts = snapshot.data ?? const <PostApi>[];
                if (posts.isEmpty) {
                  return const _EstadoLista(
                    icone: Icons.article_outlined,
                    mensagem: 'Este usuário ainda não tem posts.',
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: posts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        leading: CircleAvatar(child: Text('${post.id}')),
                        title: Text(
                          post.titulo,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            post.conteudo.replaceAll('\n', ' '),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        isThreeLine: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ComentariosApiPage(post: post, api: widget.api),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EstadoLista extends StatelessWidget {
  const _EstadoLista({required this.icone, required this.mensagem, this.acao});

  final IconData icone;
  final String mensagem;
  final Widget? acao;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icone,
              size: 48,
              color: Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(height: 12),
            Text(mensagem, textAlign: TextAlign.center),
            if (acao != null) ...[const SizedBox(height: 8), acao!],
          ],
        ),
      ),
    );
  }
}
