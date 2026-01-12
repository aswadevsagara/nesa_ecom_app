import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Product> _products = [];
  List<Product> get products => _products;
  
  Product? _selectedProduct;
  Product? get selectedProduct => _selectedProduct;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  bool _isLoadingMore = false;
  bool get isLoadingMore => _isLoadingMore;
  
  bool _hasMore = true;
  bool get hasMore => _hasMore;
  
  int _currentPage = 0;
  final int _pageSize = 30; 
  
  String? _error;
  String? get error => _error;
  
  Future<void> fetchProducts({bool loadMore = false}) async {
    try {
      if (!loadMore) {
        _isLoading = true;
        _currentPage = 0;
        _products.clear();
        _hasMore = true;
      } else {
        _isLoadingMore = true;
      }
      
      _error = null;
      notifyListeners();
      
      final response = await _apiService.fetchProducts(
        skip: _currentPage * _pageSize,
        limit: _pageSize,
      );
      
      if (response.products.isEmpty) {
        _hasMore = false;
      } else {
        _products.addAll(response.products);
        _currentPage++;
       
        _hasMore = _products.length < response.total;
      }
    } catch (e) {
      _error = e.toString();
      _hasMore = false;
    } finally {
      _isLoading = false;
      _isLoadingMore = false;
      notifyListeners();
    }
  }
  
  Future<void> fetchProductById(int id) async {
    try {
      _isLoading = true;
      _error = null;
      _selectedProduct = null;
      notifyListeners();
      
      _selectedProduct = await _apiService.fetchProductById(id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<bool> updateProduct(Product updatedProduct) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final result = await _apiService.updateProduct(updatedProduct.id, updatedProduct);
      
      // Update in products list
      final index = _products.indexWhere((p) => p.id == updatedProduct.id);
      if (index != -1) {
        _products[index] = result;
      }
      
      // Update selected product
      if (_selectedProduct?.id == updatedProduct.id) {
        _selectedProduct = result;
      }
      
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void clearSelectedProduct() {
    _selectedProduct = null;
    _error = null;
    notifyListeners();
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
}