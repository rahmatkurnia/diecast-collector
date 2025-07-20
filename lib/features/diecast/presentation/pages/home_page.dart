import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_selector/file_selector.dart';
import '../providers/diecast_provider.dart';
import 'add_edit_page.dart';
import 'statistics_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DiecastProvider>(context);
    final items = provider.filteredItems;
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1E88E5),
              const Color(0xFF1565C0),
              const Color(0xFF0D47A1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Diecast Collector",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        _buildActionButton(
                          context,
                          icon: Icons.bar_chart,
                          tooltip: 'Statistik',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => StatisticsPage(),
                              ),
                            );
                          },
                        ),
                        SizedBox(width: 8),
                        _buildActionButton(
                          context,
                          icon: Icons.download,
                          tooltip: 'Backup',
                          onPressed: () async {
                            try {
                              final file = await provider.backupToJson();
                              _showSnackBar(
                                context,
                                'Backup tersimpan di ${file.path}',
                                Colors.green,
                              );
                            } catch (e) {
                              _showSnackBar(
                                context,
                                'Gagal melakukan backup: $e',
                                Colors.red,
                              );
                            }
                          },
                        ),
                        SizedBox(width: 8),
                        _buildActionButton(
                          context,
                          icon: Icons.upload,
                          tooltip: 'Restore',
                          onPressed: () async {
                            try {
                              const typeGroup = XTypeGroup(
                                label: 'JSON files',
                                extensions: ['json'],
                              );

                              final XFile? file = await openFile(
                                acceptedTypeGroups: [typeGroup],
                              );

                              if (file != null) {
                                final filePath = file.path;
                                if (filePath != null) {
                                  final fileObj = File(filePath);
                                  await provider.restoreFromJson(fileObj);
                                  _showSnackBar(
                                    context,
                                    'Restore berhasil',
                                    Colors.green,
                                  );
                                }
                              }
                            } catch (e) {
                              _showSnackBar(
                                context,
                                'Gagal melakukan restore: $e',
                                Colors.red,
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search and Filter Section
              Container(
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: '🔍 Cari berdasarkan nama...',
                        prefixIcon: Icon(
                          Icons.search,
                          color: theme.primaryColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                      onChanged: (value) => provider.setSearchKeyword(value),
                    ),
                    SizedBox(height: 12),
                    // Category Filter
                    DropdownButtonFormField<String>(
                      value: provider.selectedCategory,
                      items:
                          [
                            'Semua',
                            ...provider.items
                                .map((e) => e.category)
                                .toSet()
                                .toList(),
                          ].map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Text(category),
                            );
                          }).toList(),
                      onChanged: (value) {
                        if (value != null) provider.setCategoryFilter(value);
                      },
                      decoration: InputDecoration(
                        labelText: '📂 Filter kategori',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                    ),
                  ],
                ),
              ),

              // List Items
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: FutureBuilder(
                    future: provider.fetchItems(),
                    builder: (context, snapshot) {
                      if (items.isEmpty &&
                          (provider.searchKeyword.isNotEmpty ||
                              provider.selectedCategory != 'Semua')) {
                        return _buildEmptyState(
                          context,
                          icon: Icons.search_off,
                          title: 'Tidak ada hasil',
                          subtitle: 'Coba ubah kata kunci atau filter kategori',
                        );
                      }

                      if (items.isEmpty) {
                        return _buildEmptyState(
                          context,
                          icon: Icons.inventory_2,
                          title: 'Belum ada koleksi',
                          subtitle: 'Tap tombol + untuk menambah koleksi baru',
                        );
                      }

                      return ListView.builder(
                        padding: EdgeInsets.all(16),
                        itemCount: items.length,
                        itemBuilder: (_, i) {
                          final item = items[i];
                          return _buildDiecastCard(context, item, provider);
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditPage()),
          );
        },
        icon: Icon(Icons.add),
        label: Text('Tambah Diecast'),
        backgroundColor: Colors.white,
        foregroundColor: theme.primaryColor,
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        tooltip: tooltip,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildDiecastCard(
    BuildContext context,
    dynamic item,
    DiecastProvider provider,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key(item.id.toString()),
        direction: DismissDirection.endToStart,
        confirmDismiss: (_) async {
          return await showDialog(
            context: context,
            builder:
                (_) => AlertDialog(
                  title: Text('Hapus Koleksi?'),
                  content: Text('Yakin ingin menghapus "${item.name}"?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('Hapus'),
                    ),
                  ],
                ),
          );
        },
        onDismissed: (_) => provider.deleteItem(item.id!),
        background: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.delete, color: Colors.white, size: 30),
        ),
        child: Card(
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditPage(existingItem: item),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  // Image
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: FileImage(File(item.imagePath)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${item.category} • ${item.notes}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Color indicator
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Color(
                        int.parse(item.color.replaceFirst('#', '0xff')),
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(icon, size: 64, color: Colors.grey[400]),
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(fontSize: 16, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
