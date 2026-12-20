import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'utils/wrapper.dart';

void main() {
  testWidgets("Get.close returns the result to an awaited bottom sheet",
      (tester) async {
    await tester.pumpWidget(
      Wrapper(child: Container()),
    );

    await tester.pump();

    final result = Get.bottomSheet<String>(
      Container(height: 100),
    );

    await tester.pumpAndSettle();

    Get.close(result: "bottom sheet");

    await tester.pumpAndSettle();

    expect(Get.isBottomSheetOpen, false);
    expect(await result, "bottom sheet");
  });

  testWidgets("Get.close returns the result to an awaited dialog",
      (tester) async {
    await tester.pumpWidget(
      Wrapper(child: Container()),
    );

    await tester.pump();

    final result = Get.dialog<String>(
      Container(height: 100),
    );

    await tester.pumpAndSettle();

    Get.close(result: "dialog");

    await tester.pumpAndSettle();

    expect(Get.isDialogOpen, false);
    expect(await result, "dialog");
  });

  testWidgets("Get.close without a result still closes the overlay",
      (tester) async {
    await tester.pumpWidget(
      Wrapper(child: Container()),
    );

    await tester.pump();

    final result = Get.bottomSheet<String>(
      Container(height: 100),
    );

    await tester.pumpAndSettle();

    Get.close();

    await tester.pumpAndSettle();

    expect(Get.isBottomSheetOpen, false);
    expect(await result, null);
  });
}
