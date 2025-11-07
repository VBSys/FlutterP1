import 'package:flutter/material.dart';

class Produto {
  final String nome;
  final String descricao;
  final double preco;

  Produto({required this.nome, required this.descricao, required this.preco});
}

class ListaProdutosPage extends StatelessWidget {
  final List<Produto> produtos;

  const ListaProdutosPage({required this.produtos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📦 Lista de Produtos')),
      body: ListView.builder(
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final produto = produtos[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(produto.nome),
              subtitle: Text(produto.descricao),
              trailing: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
            ),
          );
        },
      ),
    );
  }
}
