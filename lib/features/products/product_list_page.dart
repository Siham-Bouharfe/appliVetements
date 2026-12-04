import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../../core/app_colors.dart';
import '../../models/clothing_product.dart';
import '../../services/auth_service.dart';
import '../../services/product_service.dart';
import '../../widgets/brand_mark.dart';
import 'add_product_page.dart';
import 'widgets/product_card.dart';
class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key, required this.user});

  final User user;

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  Future<void> _openAddProduct() async {
    final product = await Navigator.of(context).push<ClothingProduct>(
      MaterialPageRoute<ClothingProduct>(
        builder: (_) => const AddProductPage(),
      ),
    );

    if (product != null && mounted) {
      try {
        await ProductService().addProduct(product, ownerId: widget.user.uid);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Le vêtement a été ajouté.')),
          );
        }
      } on FirebaseException catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.message ?? 'Enregistrement impossible.'),
            ),
          );
        }
      }
    }
  }

  Future<void> _logout() async {
    await AuthService().signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        title: const BrandMark(compact: true),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      // Le flux met la garde-robe a jour sans recharger l'ecran a la main.
      body: StreamBuilder<List<ClothingProduct>>(
        stream: ProductService().watchProducts(widget.user.uid),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Impossible de charger les vêtements. Vérifiez la base Firestore et ses règles de sécurité.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data!;

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
                  children: [
                    Text(
                      'Bonjour,',
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: const Color(0xFF777873)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _displayName(widget.user.email ?? ''),
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: AppColors.ink,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.8,
                          ),
                    ),
                    const SizedBox(height: 22),
                    _InventoryBanner(count: products.length),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Vos vêtements',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text(
                          '${products.length} article${products.length == 1 ? '' : 's'}',
                          style: const TextStyle(color: Color(0xFF777873)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (products.isEmpty)
                      const _EmptyProducts()
                    else
                      ...products.map(
                        (product) => ProductCard(product: product),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddProduct,
        backgroundColor: AppColors.ink,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un vêtement'),
      ),
    );
  }

  String _displayName(String email) {
    final firstPart = email.split('@').first;
    if (firstPart.isEmpty) return 'Bienvenue';
    return firstPart[0].toUpperCase() + firstPart.substring(1);
  }
}

// Ces widgets servent uniquement a presenter l'etat de la liste.
class _InventoryBanner extends StatelessWidget {
  const _InventoryBanner({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFECE7DF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'VOTRE SÉLECTION',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                    color: Color(0xFF777873),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  count == 0
                      ? 'Une garde-robe\nà votre image.'
                      : '$count pièce${count == 1 ? '' : 's'} dans votre garde-robe.',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.65),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.checkroom_outlined,
              size: 34,
              color: AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyProducts extends StatelessWidget {
  const _EmptyProducts();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE8E2DA)),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 38,
            color: AppColors.accent,
          ),
          SizedBox(height: 12),
          Text(
            'Aucun vêtement pour le moment',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Appuyez sur le bouton pour ajouter votre premier article.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF777873)),
          ),
        ],
      ),
    );
  }
}
