import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/widgets/product_card.dart';

void main() {
  test('Product modeli JSON verisinden okunur ve JSON formatına dönüştürülür', () {
    final json = {
      'id': 20,
      'name': 'HomePod Mini',
      'tagline': 'Renkli tasarım.',
      'description': 'Kompakt akıllı hoparlör.',
      'price': '\$99',
      'currency': 'USD',
      'image': 'assets/images/homepod_mini.png',
      'specs': {'boyut': '8.4 cm', 'ses': '360 derece'},
    };

    final product = Product.fromJson(json);

    expect(product.id, 20);
    expect(product.name, 'HomePod Mini');
    expect(product.numericPrice, 99.0);
    expect(product.specs['ses'], '360 derece');
    expect(product.toJson()['name'], 'HomePod Mini');
  });

  testWidgets('Katalog yüklenir, arama yapar, detay sayfasına gider ve sepeti günceller', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MiniCatalogApp());
    await tester.pumpAndSettle();

    expect(find.text('Keşfet'), findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'HomePod Mini');
    await tester.pumpAndSettle();

    final homePodCard = find.descendant(
      of: find.byType(ProductCard),
      matching: find.text('HomePod Mini'),
    );
    expect(homePodCard, findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsNothing);

    await tester.ensureVisible(homePodCard);
    await tester.tap(homePodCard);
    await tester.pumpAndSettle();

    expect(find.text('Açıklama'), findsOneWidget);
    expect(find.text('Özellikler'), findsOneWidget);
    expect(find.text('Sepete Ekle'), findsOneWidget);

    await tester.tap(find.text('Sepete Ekle'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Geri'));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byTooltip('Sepeti Aç'));
    await tester.pumpAndSettle();

    expect(find.text('Sepetim'), findsOneWidget);
    expect(find.text('HomePod Mini'), findsOneWidget);
    expect(find.text('Ödemeye Geç'), findsOneWidget);

    await tester.tap(find.byTooltip('Ürünü çıkar'));
    await tester.pumpAndSettle();

    expect(find.text('Sepetiniz boş'), findsOneWidget);
  });
}
