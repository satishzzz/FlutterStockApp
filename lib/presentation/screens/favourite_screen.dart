import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubits/favourite_cubit.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({Key? key}) : super(key: key);

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  List _localFavourites = [];

  @override
  void initState() {
    super.initState();
    context.read<FavouriteCubit>().fetchFavourites();
  }

  void _removeItem(int index, dynamic product) {
    setState(() {
      _localFavourites.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed from favourites'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _localFavourites.insert(index, product);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourites'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<FavouriteCubit, dynamic>(
          builder: (context, state) {
            if (state is FavouriteLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is FavouriteLoaded) {
              if (_localFavourites.isEmpty) {
                _localFavourites = List.from(state.products);
              }
              if (_localFavourites.isEmpty) {
                return const Center(child: Text('No favourite products found.'));
              }
              return FavouriteListView(
                favourites: _localFavourites,
                onRemove: _removeItem,
              );
            } else if (state is FavouriteError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class FavouriteListView extends StatelessWidget {
  final List favourites;
  final void Function(int, dynamic) onRemove;
  const FavouriteListView({Key? key, required this.favourites, required this.onRemove}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: favourites.length,
      itemBuilder: (context, i) {
        final product = favourites[i];
        return FavouriteListItem(
          product: product,
          index: i,
          onRemove: onRemove,
        );
      },
    );
  }
}

class FavouriteListItem extends StatelessWidget {
  final dynamic product;
  final int index;
  final void Function(int, dynamic) onRemove;
  const FavouriteListItem({Key? key, required this.product, required this.index, required this.onRemove}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) => onRemove(index, product),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              product.image,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 40),
            ),
          ),
          title: Text(
            product.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\u20B9${product.price.toStringAsFixed(2)}',
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(product.rating.rate.toString()),
                  const SizedBox(width: 8),
                  Text('(${product.rating.count})', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ],
          ),
          isThreeLine: true,
        ),
      ),
    );
  }
}
