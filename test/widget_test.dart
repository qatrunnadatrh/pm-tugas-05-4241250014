import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_05_4241250014/main.dart';

void main() {
  testWidgets('Ikon favorit berubah setelah ditekan', (tester) async {
    await tester.pumpWidget(const MenuUmkmApp());

    // Awalnya semua menu belum favorit.
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(daftarMenu.length));

    // Tekan tombol favorit menu pertama (pastikan terlihat di layar uji).
    final tombol = find.byIcon(Icons.favorite_border).first;
    await tester.ensureVisible(tombol);
    await tester.pumpAndSettle();
    await tester.tap(tombol);
    await tester.pump();

    // Satu menu menjadi favorit, yang lain tidak berubah, SnackBar tampil.
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.byIcon(Icons.favorite_border),
      findsNWidgets(daftarMenu.length - 1),
    );
    expect(find.byType(SnackBar), findsOneWidget);
  });
}