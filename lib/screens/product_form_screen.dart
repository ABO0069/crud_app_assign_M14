import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product; 
  const ProductFormScreen({super.key, this.product});
  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameTEController = TextEditingController();
  final _codeTEController = TextEditingController();
  final _priceTEController = TextEditingController();
  final _qtyTEController = TextEditingController();
  final _totalPriceTEController = TextEditingController();
  final _imageTEController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameTEController.text = widget.product!.productName;
      _codeTEController.text = widget.product!.productCode;
      _priceTEController.text = widget.product!.unitPrice;
      _qtyTEController.text = widget.product!.qty;
      _totalPriceTEController.text = widget.product!.totalPrice;
      _imageTEController.text = widget.product!.img;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Add Product' : 'Update Product')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameTEController, 
                  decoration: const InputDecoration(labelText: 'Product Name'),
                  validator: (value) => value!.isEmpty ? 'Enter a name' : null,
                ),
                TextFormField(
                  controller: _codeTEController, 
                  decoration: const InputDecoration(labelText: 'Product Code'),
                  validator: (value) => value!.isEmpty ? 'Enter a code' : null,
                ),
                TextFormField(
                  controller: _priceTEController, 
                  decoration: const InputDecoration(labelText: 'Unit Price'), 
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Enter a price' : null,
                ),
                TextFormField(
                  controller: _qtyTEController, 
                  decoration: const InputDecoration(labelText: 'Quantity'), 
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Enter quantity' : null,
                ),
                TextFormField(
                  controller: _totalPriceTEController, 
                  decoration: const InputDecoration(labelText: 'Total Price'), 
                  keyboardType: TextInputType.number,
                  validator: (value) => value!.isEmpty ? 'Enter total price' : null,
                ),
                TextFormField(
                  controller: _imageTEController, 
                  decoration: const InputDecoration(labelText: 'Image URL'),
                ),
                const SizedBox(height: 20),
                _isLoading 
                  ? const CircularProgressIndicator() 
                  : ElevatedButton(
                      onPressed: _saveProduct,
                      child: Text(widget.product == null ? 'Create' : 'Update'),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveProduct() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final newProduct = Product(
        productName: _nameTEController.text,
        productCode: _codeTEController.text,
        img: _imageTEController.text,
        unitPrice: _priceTEController.text,
        qty: _qtyTEController.text,
        totalPrice: _totalPriceTEController.text,
        createdDate: DateTime.now().toString(),
      );

      bool success;
      if (widget.product == null) {
        success = await ApiService.createProduct(newProduct);
      } else {
        success = await ApiService.updateProduct(widget.product!.id!, newProduct);
      }

      setState(() => _isLoading = false);

      if (success && mounted) {
        Navigator.pop(context, true); 
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Operation failed')));
      }
    }
  }
}