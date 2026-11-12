# Mercado de Anúncios

Aplicativo Flutter para cadastrar e gerenciar anúncios localmente. Cada anúncio pode ter título, descrição, preço e uma imagem.

## Requisitos

- Flutter e Dart compatíveis com o SDK `^3.12.2` definido no `pubspec.yaml`.
- Android com versão mínima 24.

## Como executar

No terminal, na pasta do projeto, instale as dependências e inicie o app:

```bash
flutter pub get
flutter run
```

## Funcionalidades

- Cadastrar, editar e excluir anúncios.
- Salvar os anúncios em um banco SQLite local. Os dados continuam disponíveis quando o app é fechado e aberto novamente.
- Escolher uma imagem da galeria ou tirar uma foto durante o cadastro. A imagem é copiada para o armazenamento permanente do app; o banco guarda o caminho do arquivo.
- Compartilhar título, descrição e preço por SMS, e-mail ou WhatsApp. O app abre o aplicativo correspondente para concluir o envio.

## Comunicação com a API REST

Na tela inicial **Mercado de Anúncios**, toque no ícone de nuvem no canto superior direito para abrir a área da JsonPlaceholder. Informe um `username` existente e uma senha não vazia. A senha serve apenas para simular o formulário de login: ela não é enviada à API nem validada. Você pode usar qualquer um destes usuários de teste:

| Username | Nome |
| --- | --- |
| `Bret` | Leanne Graham |
| `Antonette` | Ervin Howell |
| `Samantha` | Clementine Bauch |
| `Karianne` | Patricia Lebsack |
| `Kamren` | Chelsey Dietrich |
| `Leopoldo_Corkery` | Mrs. Dennis Schulist |
| `Elwyn.Skiles` | Kurtis Weissnat |
| `Maxime_Nienow` | Nicholas Runolfsdottir V |
| `Delphine` | Glenna Reichert |
| `Moriah.Stanton` | Clementina DuBuque |

Depois do login, a tela apresenta os posts daquele usuário. Toque em um post para consultar seus comentários. Use o ícone de sair no canto superior direito para fazer logout e voltar ao formulário de login; a seta de voltar retorna ao app de anúncios.

### Roteiro de verificação manual

1. Abra a área da API pelo ícone de nuvem.
2. Tente entrar sem preencher os campos e confirme que o formulário pede username e senha.
3. Informe um username inexistente e uma senha qualquer; confirme que o app informa que o usuário não foi encontrado.
4. Entre com `Bret` e uma senha qualquer; confirme que os posts de `Bret` são exibidos.
5. Toque em um post e confirme que aparecem os comentários vinculados a ele.
6. Toque em sair e confirme que o formulário de login reaparece.

O projeto ainda não possui testes automatizados na pasta `test/`. Quando forem adicionados, eles podem ser executados com `flutter test`. Para verificar problemas estáticos no código, execute `flutter analyze`.

## Organização do código

- `lib/models/anuncio.dart`: modelo e conversão dos anúncios para registros do banco.
- `lib/database/database_helper.dart`: abertura do banco e operações de inserir, consultar, atualizar e excluir.
- `lib/pages/cadastro_anuncio_page.dart`: formulário, seleção de imagem e validação.
- `lib/pages/lista_anuncios_page.dart`: listagem, ações dos anúncios e compartilhamento.
- `lib/services/json_placeholder_service.dart`: chamadas GET para usuários, posts e comentários da JsonPlaceholder.
- `lib/pages/login_api_page.dart`, `lib/pages/posts_api_page.dart` e `lib/pages/comentarios_api_page.dart`: login simulado e telas da integração com a API.

## Pacotes principais

- [`sqflite`](https://pub.dev/packages/sqflite): persistência em SQLite.
- [`http`](https://pub.dev/packages/http): requisições HTTP à JsonPlaceholder.
- [`image_picker`](https://pub.dev/packages/image_picker): seleção de imagem da galeria ou câmera.
- [`path_provider`](https://pub.dev/packages/path_provider): diretório permanente para as imagens.
- [`path`](https://pub.dev/packages/path): montagem dos caminhos de arquivos e do banco.
- [`url_launcher`](https://pub.dev/packages/url_launcher): abertura de SMS, e-mail e WhatsApp.
