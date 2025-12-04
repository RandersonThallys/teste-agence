import 'package:flutter/material.dart';
import '../product_page.dart';

class ProductCard extends StatelessWidget {
  final int id;
  final String thumbnailUrl;
  final String title;

  const ProductCard({
    super.key,
    required this.id,
    this.thumbnailUrl = 'https://picsum.photos/300/300',
    this.title = 'Produto de exemplo',
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductPage(id: id, title: title),
          ),
        );
        if (result == 'purchased') {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Compra realizada com sucesso')),
          );
          Navigator.popUntil(context, (route) => route.isFirst);
        }
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) =>
                    const Center(child: Icon(Icons.broken_image)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '$title #${id + 1}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
