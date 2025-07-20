import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/diecast_provider.dart';

class StatisticsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DiecastProvider>(context);
    final items = provider.items;
    final theme = Theme.of(context);

    final total = items.length;

    final categoryMap = <String, int>{};
    final colorMap = <String, int>{};

    for (var item in items) {
      categoryMap[item.category] = (categoryMap[item.category] ?? 0) + 1;
      colorMap[item.color] = (colorMap[item.color] ?? 0) + 1;
    }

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
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        "Statistik Koleksi",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(16),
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
                  child: ListView(
                    padding: EdgeInsets.all(20),
                    children: [
                      // Total Koleksi Card
                      _buildStatCard(
                        context,
                        icon: Icons.inventory_2,
                        title: "Total Koleksi",
                        value: "$total",
                        color: const Color(0xFF1E88E5),
                        iconColor: Colors.white,
                      ),

                      SizedBox(height: 20),

                      // Kategori Section
                      _buildSectionCard(
                        context,
                        icon: Icons.category,
                        title: "Jumlah per Kategori",
                        color: Colors.green,
                        children:
                            categoryMap.isEmpty
                                ? [_buildEmptyItem("Belum ada kategori")]
                                : categoryMap.entries
                                    .map(
                                      (e) => _buildStatItem(
                                        context,
                                        label: e.key,
                                        value: e.value.toString(),
                                        color: Colors.green,
                                      ),
                                    )
                                    .toList(),
                      ),

                      SizedBox(height: 20),

                      // Warna Section
                      _buildSectionCard(
                        context,
                        icon: Icons.palette,
                        title: "Jumlah per Warna",
                        color: Colors.purple,
                        children:
                            colorMap.isEmpty
                                ? [_buildEmptyItem("Belum ada data warna")]
                                : colorMap.entries
                                    .map(
                                      (e) => _buildColorItem(
                                        context,
                                        color: e.key,
                                        value: e.value.toString(),
                                      ),
                                    )
                                    .toList(),
                      ),

                      SizedBox(height: 20),

                      // Ringkasan Section
                      if (items.isNotEmpty)
                        _buildSectionCard(
                          context,
                          icon: Icons.analytics,
                          title: "Ringkasan",
                          color: Colors.orange,
                          children: [
                            _buildSummaryItem(
                              context,
                              label: "Kategori terbanyak",
                              value:
                                  categoryMap.entries.isNotEmpty
                                      ? categoryMap.entries
                                          .reduce(
                                            (a, b) => a.value > b.value ? a : b,
                                          )
                                          .key
                                      : 'N/A',
                            ),
                            _buildSummaryItem(
                              context,
                              label: "Warna terbanyak",
                              value:
                                  colorMap.entries.isNotEmpty
                                      ? colorMap.entries
                                          .reduce(
                                            (a, b) => a.value > b.value ? a : b,
                                          )
                                          .key
                                      : 'N/A',
                            ),
                            _buildSummaryItem(
                              context,
                              label: "Rata-rata per kategori",
                              value:
                                  categoryMap.isNotEmpty
                                      ? (total / categoryMap.length)
                                          .toStringAsFixed(1)
                                      : '0',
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
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required Color iconColor,
  }) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(icon, size: 32, color: iconColor),
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context, {
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorItem(
    BuildContext context, {
    required String color,
    required String value,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Color(int.parse(color.replaceFirst('#', '0xff'))),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              color,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.orange[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyItem(String message) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Text(
        message,
        style: TextStyle(color: Colors.grey[500], fontStyle: FontStyle.italic),
        textAlign: TextAlign.center,
      ),
    );
  }
}
