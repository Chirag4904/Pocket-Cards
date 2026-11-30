import 'package:pocket_cards/models/wallet_card.dart';
import 'package:pocket_cards/theme/card_skins.dart';
import 'package:pocket_cards/widgets/wallet_card_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final width in [240.0, 340.0]) {
    testWidgets('card face with long name and debit tag fits at $width', (t) async {
      await t.pumpWidget(MaterialApp(
        home: Center(
          child: SizedBox(
            width: width,
            child: WalletCardFace(
              data: CardFaceData(
                skin: CardSkins.resolve(null),
                digits: '4111111111111111',
                holder: 'Test User',
                expiry: '12/30',
                cvv: '123',
                bankName: 'HDFC Bank',
                cardName: 'Tata Neu Infinity Diners Club',
                kind: CardKind.debit,
                pinned: true,
                logoStyle: LogoStyle.text,
              ),
            ),
          ),
        ),
      ));
      expect(t.takeException(), isNull);
      expect(find.text('DEBIT'), findsOneWidget);
    });
  }

  test('round-trips name and kind', () {
    const c = WalletCard(
      id: '1', number: '4111', holder: 'a', expiry: '', cvv: '', bank: 'HSBC Bank',
      skinId: 'x', limit: 0, name: 'TravelOne', kind: CardKind.debit);
    final r = WalletCard.fromMap(c.toMap(), fallbackId: 'f');
    expect(r.name, 'TravelOne');
    expect(r.kind, CardKind.debit);
    expect(WalletCard.fromMap({'bank': 'X'}, fallbackId: 'f').kind, CardKind.credit);
  });
}
