import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../config/supabase_config.dart';
import '../models/product_model.dart';

class ProductService {
  final SupabaseClient _supabase = Supabase.instance.client;
  final Uuid _uuid = const Uuid();

  // Get current user ID
  String? get _userId => _supabase.auth.currentUser?.id;

  // Get all products for current user
  Future<List<ProductModel>> getProducts() async {
    if (_userId == null) return [];

    final response = await _supabase
        .from('products')
        .select()
        .eq('user_id', _userId!)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  // Get product by ID
  Future<ProductModel?> getProductById(String id) async {
    final response = await _supabase
        .from('products')
        .select()
        .eq('id', id)
        .single();

    return ProductModel.fromJson(response);
  }

  // Create new product
  Future<ProductModel> createProduct({
    required String name,
    required double price,
    String? category,
    int stock = 0,
    String? barcode,
    File? imageFile,
  }) async {
    if (_userId == null) throw Exception('User not logged in');

    String? imageUrl;
    if (imageFile != null) {
      imageUrl = await _uploadImage(imageFile);
    }

    final id = _uuid.v4();
    final now = DateTime.now();

    final data = {
      'id': id,
      'user_id': _userId,
      'name': name,
      'price': price,
      'category': category,
      'stock': stock,
      'barcode': barcode,
      'image_url': imageUrl,
      'created_at': now.toIso8601String(),
    };

    await _supabase.from('products').insert(data);

    return ProductModel(
      id: id,
      userId: _userId!,
      name: name,
      price: price,
      category: category,
      stock: stock,
      barcode: barcode,
      imageUrl: imageUrl,
      createdAt: now,
    );
  }

  // Update product
  Future<ProductModel> updateProduct({
    required String id,
    required String name,
    required double price,
    String? category,
    int stock = 0,
    String? barcode,
    File? newImageFile,
    String? existingImageUrl,
  }) async {
    if (_userId == null) throw Exception('User not logged in');

    String? imageUrl = existingImageUrl;
    if (newImageFile != null) {
      // Delete old image if exists
      if (existingImageUrl != null) {
        await _deleteImage(existingImageUrl);
      }
      imageUrl = await _uploadImage(newImageFile);
    }

    final data = {
      'name': name,
      'price': price,
      'category': category,
      'stock': stock,
      'barcode': barcode,
      'image_url': imageUrl,
    };

    await _supabase.from('products').update(data).eq('id', id);

    final product = await getProductById(id);
    return product!;
  }

  // Delete product
  Future<void> deleteProduct(String id, {String? imageUrl}) async {
    if (imageUrl != null) {
      await _deleteImage(imageUrl);
    }
    await _supabase.from('products').delete().eq('id', id);
  }

  // Upload image to Supabase Storage
  Future<String> _uploadImage(File file) async {
    final fileName = '$_userId/${_uuid.v4()}.jpg';

    await _supabase.storage
        .from(SupabaseConfig.productImagesBucket)
        .upload(fileName, file);

    final publicUrl = _supabase.storage
        .from(SupabaseConfig.productImagesBucket)
        .getPublicUrl(fileName);

    return publicUrl;
  }

  // Delete image from Supabase Storage
  Future<void> _deleteImage(String imageUrl) async {
    try {
      // Extract file path from URL
      final uri = Uri.parse(imageUrl);
      final pathSegments = uri.pathSegments;
      final bucketIndex = pathSegments.indexOf(
        SupabaseConfig.productImagesBucket,
      );
      if (bucketIndex != -1 && bucketIndex < pathSegments.length - 1) {
        final filePath = pathSegments.sublist(bucketIndex + 1).join('/');
        await _supabase.storage.from(SupabaseConfig.productImagesBucket).remove(
          [filePath],
        );
      }
    } catch (e) {
      // Ignore delete errors
    }
  }
}
