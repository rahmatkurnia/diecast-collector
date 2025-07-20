import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/diecast_entity.dart';
import '../providers/diecast_provider.dart';

class AddEditPage extends StatefulWidget {
  final DiecastEntity? existingItem;

  AddEditPage({this.existingItem});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _category = '';
  String _notes = '';
  String _colorHex = '#ffffff';
  File? _image;

  @override
  void initState() {
    super.initState();
    if (widget.existingItem != null) {
      _name = widget.existingItem!.name;
      _category = widget.existingItem!.category;
      _notes = widget.existingItem!.notes;
      _colorHex = widget.existingItem!.color;
      _image = File(widget.existingItem!.imagePath);
    }
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _image = File(picked.path));
  }

  Future<void> _pickColor() async {
    Color currentColor = Color(int.parse(_colorHex.replaceFirst('#', '0xff')));
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text("Pilih Warna"),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: currentColor,
                onColorChanged: (color) {
                  setState(
                    () =>
                        _colorHex =
                            '#${color.value.toRadixString(16).substring(2)}',
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Pilih"),
              ),
            ],
          ),
    );
  }

  void _save() {
    if (_formKey.currentState!.validate() && _image != null) {
      _formKey.currentState!.save();
      final item = DiecastEntity(
        id: widget.existingItem?.id,
        name: _name,
        category: _category,
        notes: _notes,
        color: _colorHex,
        imagePath: _image!.path,
      );

      final provider = Provider.of<DiecastProvider>(context, listen: false);
      widget.existingItem == null
          ? provider.addItem(item)
          : provider.updateItem(item);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingItem == null ? "Tambah Diecast" : "Edit Diecast",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nama'),
                initialValue: _name,
                onSaved: (val) => _name = val ?? '',
                validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Kategori'),
                initialValue: _category,
                onSaved: (val) => _category = val ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Catatan'),
                initialValue: _notes,
                onSaved: (val) => _notes = val ?? '',
              ),
              const SizedBox(height: 10),
              ElevatedButton(onPressed: _pickColor, child: Text("Pilih Warna")),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _pickImage,
                child: Text("Pilih Gambar"),
              ),
              if (_image != null) Image.file(_image!, height: 100),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: Text(widget.existingItem == null ? "Simpan" : "Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
