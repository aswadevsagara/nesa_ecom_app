import 'package:flutter/material.dart';
import 'package:nesa_ecom_app/product_card.dart';
import 'package:provider/provider.dart';
import '../controllers/product_controller.dart';
import '../views/widgets/loading_indicator.dart';
import '../config/responsive.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    
    // Fetch initial products
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = context.read<ProductController>();
      controller.fetchProducts();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      final controller = context.read<ProductController>();
      if (!controller.isLoadingMore && controller.hasMore) {
        controller.fetchProducts(loadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        title: Text(
          'ShopEasy',
          style: AppConstants.headingStyle.copyWith(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppConstants.primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              _isGridView ? Icons.list : Icons.grid_view,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
          ),
        ],
      ),
      body: Consumer<ProductController>(
        builder: (context, controller, child) {
          if (controller.isLoading && controller.products.isEmpty) {
            return const LoadingIndicator();
          }

          if (controller.error != null && controller.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppConstants.errorColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Something went wrong',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppConstants.errorColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => controller.fetchProducts(),
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => controller.fetchProducts(),
            child: _isGridView ? _buildGridView(controller) : _buildListView(controller),
          );
        },
      ),
    );
  }

  Widget _buildGridView(ProductController controller) {
    final paddingValue = Responsive.responsiveValue(
      context: context,
      mobile: 16.0,
      tablet: 32.0,
      desktop: 64.0,
    );
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingValue),
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              controller: _scrollController,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: Responsive.responsiveIntValue(
                  context: context,
                  mobile: 2,
                  tablet: 3,
                  desktop: 4,
                ),
                childAspectRatio: 0.6,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: controller.products.length + (controller.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < controller.products.length) {
                  final product = controller.products[index];
                  return ProductCard(
                    product: product,
                    onTap: () {
                      controller.clearSelectedProduct();
                      Navigator.pushNamed(
                        context,
                        '/product/${product.id}',
                      );
                    },
                  );
                } else {
                  return controller.isLoadingMore
                      ? const Center(child: CircularProgressIndicator())
                      : const SizedBox.shrink();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListView(ProductController controller) {
    final paddingValue = Responsive.responsiveValue(
      context: context,
      mobile: 16.0,
      tablet: 32.0,
      desktop: 64.0,
    );
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingValue),
      child: ListView.builder(
        controller: _scrollController,
        itemCount: controller.products.length + (controller.hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < controller.products.length) {
            final product = controller.products[index];
            return GestureDetector(
              onTap: () {
                controller.clearSelectedProduct();
                Navigator.pushNamed(
                  context,
                  '/product/${product.id}',
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppConstants.cardColor,
                  borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Product Image
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppConstants.defaultRadius),
                        bottomLeft: Radius.circular(AppConstants.defaultRadius),
                      ),
                      child: Image.network(
                        product.thumbnail,
                        width: 100,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                    ),
                    
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.title,
                              style: AppConstants.titleStyle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.category,
                              style: AppConstants.subtitleStyle,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '\$${product.price.toStringAsFixed(2)}',
                                  style: AppConstants.priceStyle,
                                ),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: AppConstants.warningColor,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      product.rating.toStringAsFixed(1),
                                      style: AppConstants.ratingStyle,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return controller.isLoadingMore
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : const SizedBox.shrink();
          }
        },
      ),
    );
  }
}