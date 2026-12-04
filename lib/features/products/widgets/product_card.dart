import 'package:material_ui/material_ui.dart';

import '../../../core/app_colors.dart';
import '../../../models/clothing_product.dart';
// Une carte affiche un seul vetement dans la liste.
class ProductCard extends StatelessWidget {
  const ProductCard({required this.product});

  final ClothingProduct product;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE8E2DA)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFFF2EAE4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.checkroom_outlined,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  [
                    product.brand,
                    product.category,
                    'Taille ${product.size}',
                  ].where((part) => part.isNotEmpty).join(' · '),
                  style: const TextStyle(color: Color(0xFF777873)),
                ),
                const SizedBox(height: 9),
                Text(
                  product.condition,
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (product.description.isNotEmpty) ...[
                  const SizedBox(height: 7),
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Color(0xFF777873)),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '${product.price.toStringAsFixed(2)} DH',
            style: const TextStyle(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
