import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_shopping_app/logic/cubits/auth_cubit.dart';

import '../../data/models/product.dart';
import '../../logic/cubits/product_cubit.dart';

class ProductListScreen extends StatefulWidget {
  final void Function(Product) onProductTap;

  const ProductListScreen({Key? key, required this.onProductTap}) : super(key: key);

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _search = '';
  String? _selectedCategory;
  final Set<int> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => context.push('/cart'), //context.go('/cart')
            tooltip: 'Cart',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<ProductCubit>().fetchProducts(),
            tooltip: 'Refresh',
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: const Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Profile'),
              onTap: () {
                context.push('/profile'); // Navigate to profile
                // Navigate to home
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                context.push('/settings'); // Navigate to settings
                // Navigate to favorites
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite_outline_rounded),
              title: const Text('Favourites'),
              onTap: () {
                context.push('/favourite'); // Navigate to settings
                // Navigate to favorites
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                context.read<AuthCubit>().clearData();
                //context.read<AuthCubit>().emit(AuthInitial());
                context.go('/login');
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(8),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Search products',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                onChanged: (v) {
                  setState(() => _search = v);
                  context.read<ProductCubit>().search(v);
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: BlocBuilder<ProductCubit, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ProductLoaded) {
                    final categories = state.categories;
                    return RefreshIndicator(
                      onRefresh: () async {
                        setState(() {
                          _selectedCategory = null;
                        });
                        await context.read<ProductCubit>().fetchProducts();
                      },

                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(), // when item is less at that time also user can refresh
                        children: [
                          SizedBox(
                            height: 48,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: categories.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 8),
                              itemBuilder: (context, i) {
                                final cat = categories[i];
                                final selected = _selectedCategory == cat;
                                return ChoiceChip(
                                  label: Text(cat),
                                  selected: selected,
                                  onSelected: (val) {
                                    setState(() => _selectedCategory = val ? cat : null);
                                    if (val) {
                                      context.read<ProductCubit>().filterByCategory(cat);
                                    } else {
                                      context.read<ProductCubit>().fetchProducts();
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 8),
                          state.products.isEmpty
                              ? const Center(child: Text('No products found'))
                              : GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.7,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                  ),
                                  itemCount: state.products.length,
                                  itemBuilder: (context, i) {
                                    final product = state.products[i];
                                    final isFav = _favoriteIds.contains(product.id);
                                    return GestureDetector(
                                      onTap: () => widget.onProductTap(product),
                                      child: Card(
                                        elevation: 3,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Center(
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(8),
                                                  child: Image.network(
                                                    product.image,
                                                    height: 100,
                                                    width: 100,
                                                    fit: BoxFit.contain,
                                                    errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 60),
                                                  ),
                                                ),
                                              ),
                                              // const SizedBox(height: 8),
                                              Text(
                                                product.title,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(fontWeight: FontWeight.bold),
                                              ),
                                              // const SizedBox(height: 8),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    '\u20B9${product.price.toStringAsFixed(2)}',
                                                    style: const TextStyle(
                                                      color: Colors.green,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    icon: Icon(
                                                      isFav ? Icons.favorite : Icons.favorite_border,
                                                      color: isFav ? Colors.red : Colors.grey,
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        if (isFav) {
                                                          _favoriteIds.remove(product.id);
                                                        } else {
                                                          _favoriteIds.add(product.id);
                                                        }
                                                      });
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ],
                      ),
                    );
                  } else if (state is ProductError) {
                    return const Center(child: Text('Failed to load products'));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
