import 'package:flutter/material.dart';

import '../models/comentario_api.dart';
import '../models/post_api.dart';
import '../services/json_placeholder_service.dart';

class ComentariosApiPage extends StatefulWidget {
  const ComentariosApiPage({super.key, required this.post, required this.api});

  final PostApi post;
  final JsonPlaceholderService api;

  @override
  State<ComentariosApiPage> createState() => _ComentariosApiPageState();
}

class _ComentariosApiPageState extends State<ComentariosApiPage> {
  late Future<List<ComentarioApi>> _comentarios;

  @override
  void initState() {
    super.initState();
    _comentarios = widget.api.buscarComentarios(widget.post.id);
  }

  void _atualizar() {
    setState(() => _comentarios = widget.api.buscarComentarios(widget.post.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comentários')),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'POST #${widget.post.id}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.post.titulo,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(widget.post.conteudo),
                ],
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<ComentarioApi>>(
              future: _comentarios,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Não foi possível carregar os comentários.'),
                        TextButton.icon(
                          onPressed: _atualizar,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Tentar novamente'),
                        ),
                      ],
                    ),
                  );
                }
                final comentarios = snapshot.data ?? const <ComentarioApi>[];
                if (comentarios.isEmpty) {
                  return const Center(
                    child: Text('Este post ainda não tem comentários.'),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: comentarios.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final comentario = comentarios[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  child: Text('${index + 1}'),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        comentario.nome,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        comentario.email,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(comentario.conteudo),
                          ],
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
