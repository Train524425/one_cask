import 'package:flutter/material.dart';
import '../models/bottle_detail.dart';

class DetailsTab extends StatelessWidget {
  final BottleDetail bottle;

  const DetailsTab({super.key, required this.bottle});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildDetailRow('Distillery', bottle.distillery),
          _buildDetailRow('Region', bottle.region),
          _buildDetailRow('Country', bottle.country),
          _buildDetailRow('Type', bottle.type),
          _buildDetailRow('Age statement', bottle.ageStatement),
          _buildDetailRow('Filled', bottle.filled),
          _buildDetailRow('Bottled', bottle.bottled),
          _buildDetailRow('Cask number', bottle.caskNumber),
          _buildDetailRow('ABV', bottle.abv),
          _buildDetailRow('Size', bottle.size),
          _buildDetailRow('Finish', bottle.finish),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
