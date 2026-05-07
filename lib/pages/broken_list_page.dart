import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class OptimizedListPage extends StatefulWidget {
  const OptimizedListPage({super.key});

  @override
  State<OptimizedListPage> createState() => _OptimizedListPageState();
}

class _OptimizedListPageState extends State<OptimizedListPage> {
  final ScrollController _scrollController =
      ScrollController();
  List<int> noticias = [];
  bool isLoading = false;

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
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      noticias = List.generate(10, (index) => index);
      isLoading = false;
    });
  }

  Future<void> _carregarMais() async {
    if (isLoading) return;
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      int last = noticias.isNotEmpty ? noticias.last : 0;
      noticias.addAll(List.generate(10, (index) => last + 1 + index));
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App de Notícias')),
      body: RefreshIndicator(
        onRefresh: _carregarDados,
        child: ListView.builder(
          controller: _scrollController,
          itemCount: noticias.length + (isLoading ? 1 : 0),
          itemBuilder: (context, index) {
            if (index >= noticias.length) {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: CachedNetworkImage(
                      imageUrl:
                          'https://picsum.photos/800/600?random=${noticias[index]}',
                      fit: BoxFit.cover,
                      memCacheWidth: 400,
                      placeholder: (context, url) =>
                          const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  ListTile(
                    title: Text('Notícia ${noticias[index]}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text(
                        'Descrição da notícia...'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
