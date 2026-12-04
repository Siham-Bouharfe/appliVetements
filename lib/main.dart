import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'features/products/product_list_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    VetementsApp(
      authenticatedHomeBuilder: (user) => ProductListPage(user: user),
    ),
  );
}