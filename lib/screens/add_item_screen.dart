import 'package:flutter/material.dart';

import '../routes/route_args.dart';

class AddItemScreen extends StatefulWidget {
  final AddItemArgs args;

  const AddItemScreen({
    required this.args
  });

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();

  double _previewTotal = 0.0;

  @override
  void initState() {
    super.initState();
    _quantityController.addListener(_updatePreview);
    _priceController.addListener(_updatePreview);
  }

  void _updatePreview() {
    final quantity = int.tryParse(_quantityController.text.trim()) ?? 0;
    final price = double.tryParse(_priceController.text.trim()) ?? 0.0;

    setState(() {
      _previewTotal = quantity * price;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
}
String? _validateItemName(String? value) {
    if (value == null) return 'Item name is required';
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Item name cannot be empty';
    if (trimmed.length < 3 || trimmed.length > 50) {
      return 'Item name must be 3–50 characters';
    }
    return null;
  }

  String? _validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Quantity is required';
    }
    final parsed = int.tryParse(value.trim());
    if (parsed == null) return 'Quantity must be a valid integer';
    if (parsed <= 0) return 'Quantity must be greater than zero';
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Price is required';
    }

    final parsed = double.tryParse(value.trim());
    if (parsed == null) return 'Price must be a valid number';
    if (parsed < 0) return 'Price cannot be negative';
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Custom item is valid and ready to save.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add to ${widget.args.category.name}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  border: OutlineInputBorder(),
                ),
                validator: _validateItemName,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(),
                ),
                validator: _validateQuantity,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                ),
                validator: _validatePrice,
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: widget.args.category.themeColor.withOpacity(0.12),
                ),
                child: Text('Quantity × Price = ${_previewTotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('Validate Item'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
