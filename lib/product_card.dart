import 'package:flutter/material.dart';
import 'package:nesa_ecom_app/config/responsive.dart';
import 'package:nesa_ecom_app/models/product_model.dart';
import 'package:nesa_ecom_app/utils/constants.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    Key? key,
    required this.product,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardWidth = Responsive.productCardWidth(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.all(8),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.defaultRadius),
                topRight: Radius.circular(AppConstants.defaultRadius),
              ),
              child: Image.network(
                product.thumbnail,
                width: double.infinity,
                height: cardWidth * 0.6, 
                fit: BoxFit.contain,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return SizedBox(
                    width: double.infinity,
                    height: cardWidth * 0.6,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: cardWidth * 0.6,
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            
            // Product Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          product.title,
                          style: AppConstants.titleStyle.copyWith(
                            fontSize: Responsive.responsiveValue(
                              context: context,
                              mobile: 14,
                              tablet: 16,
                            ),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        const SizedBox(height: 4),
                        
                        // Category
                        Text(
                          product.category,
                          style: AppConstants.subtitleStyle.copyWith(
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    
                    Column(
                      children: [
                        const SizedBox(height: 8),
                        
                        // Price and Rating Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Price
                            Flexible(
                              child: Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: AppConstants.priceStyle.copyWith(
                                  fontSize: Responsive.responsiveValue(
                                    context: context,
                                    mobile: 16,
                                    tablet: 18,
                                  ),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            
                            // Rating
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
                        
                        const SizedBox(height: 8),
                        
                        // Stock Status
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: product.stock > 0 
                                    ? AppConstants.successColor 
                                    : AppConstants.errorColor,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              product.stock > 0 ? 'In Stock' : 'Out of Stock',
                              style: TextStyle(
                                fontSize: 12,
                                color: product.stock > 0 
                                    ? AppConstants.successColor 
                                    : AppConstants.errorColor,
                              ),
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
  }
}