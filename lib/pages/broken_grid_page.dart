import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class OptimizedGridPage extends StatefulWidget {
  const OptimizedGridPage({super.key});

  @override
  State<OptimizedGridPage> createState() => _OptimizedGridPageState();
}

class _OptimizedGridPageState extends State<OptimizedGridPage> {
  final ScrollController _scrollController = ScrollController();
  List<int> produtos = [];
  bool isLoading = false;
  String categoriaSelecionada = 'Todos';

  final List<String> categorias = ['Todos', 'Eletrônicos', 'Roupas', 'Casa'];

  @override
  void initState() {
    super.initState();
    _carregarDados();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        _carregarMais();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _carregarDados() async {
    setState(() {
      isLoading = true;
      produtos
          .clear();
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      produtos = List.generate(10, (index) => index);
      isLoading = false;
    });
  }

  Future<void> _carregarMais() async {
    if (isLoading) return;
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      int last = produtos.isNotEmpty ? produtos.last : 0;
      produtos.addAll(List.generate(10, (index) => last + 1 + index));
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App de Catálogo')),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: categorias.length,
              itemBuilder: (context, index) {
                final cat = categorias[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: categoriaSelecionada == cat,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => categoriaSelecionada = cat);
                        _carregarDados();
                      }
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _carregarDados,
              child: produtos.isEmpty && isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(8),
                      itemCount: produtos.length + (isLoading ? 2 : 0),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.85,
                      ),
                      itemBuilder: (context, index) {
                        if (index >= produtos.length) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        String nomeProduto = categoriaSelecionada == 'Todos'
                            ? 'Produto'
                            : categoriaSelecionada;

                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        'https://picsum.photos/400/400?random=${produtos[index] + categoriaSelecionada.hashCode}',
                                    fit: BoxFit.cover,
                                    memCacheWidth: 300,
                                    placeholder: (context, url) => const Center(
                                        child: CircularProgressIndicator()),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  '$nomeProduto ${produtos[index]}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
