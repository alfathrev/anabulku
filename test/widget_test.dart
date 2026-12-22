import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';

import 'package:capstonebaru/models/pet.dart';
import 'package:capstonebaru/main.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('welcome screen opens the sign-up form', (tester) async {
    tester.view.physicalSize = const Size(393, 873);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PetCareApp());

    expect(find.text('BulKu'), findsOneWidget);
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(4));
  });

  testWidgets('homepage renders the Figma mobile layout', (tester) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen(userName: 'Alex')),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Alex'), findsOneWidget);
    expect(find.text('Add Pet'), findsNWidgets(2));
    expect(find.text('Event'), findsOneWidget);
    expect(find.text('History Session'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    final timelineTop = tester.getTopLeft(find.text('17:00')).dy;
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -180),
    );
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('17:00')).dy, lessThan(timelineTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('health navbar opens the health screen', (tester) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.text('Health'));
    await tester.pumpAndSettle();

    expect(find.text('Pet Health'), findsOneWidget);
    expect(find.text('Symptom chat'), findsOneWidget);
    expect(find.text('Visible-condition scan'), findsOneWidget);
    expect(find.text('Nearby care'), findsOneWidget);
  });

  testWidgets('symptom chat completes to the assessment result', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HealthScreen()));

    await tester.tap(find.text('Symptom chat'));
    await tester.pumpAndSettle();

    expect(find.text('Symptom chat'), findsOneWidget);
    expect(find.text('Arthur’s check-in · Step 4 of 5'), findsOneWidget);
    expect(find.text('Yes, none of these'), findsOneWidget);
    expect(find.text('No / unsure'), findsOneWidget);

    await tester.tap(find.text('Yes, none of these'));
    await tester.pumpAndSettle();

    expect(find.text('Arthur’s check-in'), findsOneWidget);
    expect(find.text('What you shared'), findsOneWidget);
    expect(find.text('Possible skin irritation / dermatitis'), findsOneWidget);
    expect(find.text('Recommended nearby vet'), findsOneWidget);
    expect(find.text('Directions'), findsOneWidget);
    expect(find.text('Book visit'), findsOneWidget);
  });

  testWidgets('visible scan opens and review shows the selected photo', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const channel = MethodChannel('plugins.flutter.io/camera');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method == 'availableCameras') {
        return <dynamic>[];
      }
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    const imageChannel = MethodChannel('plugins.flutter.io/image_picker');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      imageChannel,
      (call) async => '/tmp/visible-condition.jpg',
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        imageChannel,
        null,
      ),
    );

    await tester.pumpWidget(const MaterialApp(home: HealthScreen()));

    await tester.tap(find.text('Visible-condition scan'));
    await tester.pumpAndSettle();

    expect(find.text('Skin & coat scan'), findsOneWidget);
    expect(find.text('Frame the affected area'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('Gallery'));
    await tester.pump();
    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();

    expect(find.text('Review skin scan'), findsOneWidget);
    expect(find.text('Possible skin irritation'), findsOneWidget);
    expect(find.text('Retake photo'), findsOneWidget);

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<FileImage>());
    expect((image.image as FileImage).file.path, '/tmp/visible-condition.jpg');
  });

  testWidgets('scan pet preview includes camera grid', (tester) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const channel = MethodChannel('plugins.flutter.io/camera');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method == 'availableCameras') {
        return <dynamic>[];
      }
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );

    await tester.pumpWidget(const MaterialApp(home: ScanPetScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Kamera tidak tersedia.'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_CameraGridPainter',
      ),
      findsOneWidget,
    );
  });

  testWidgets('take photo gallery selection offers retake and confirm', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const cameraChannel = MethodChannel('plugins.flutter.io/camera');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      cameraChannel,
      (call) async {
        if (call.method == 'availableCameras') {
          return <dynamic>[];
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        cameraChannel,
        null,
      ),
    );

    const imageChannel = MethodChannel('plugins.flutter.io/image_picker');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      imageChannel,
      (call) async => '/tmp/take-photo.jpg',
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        imageChannel,
        null,
      ),
    );

    await tester.pumpWidget(
      const MaterialApp(home: TakePetPhotoScreen(petName: 'Arthur')),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();

    expect(find.text('PHOTO READY'), findsOneWidget);
    expect(find.text('Retake photo'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_DashedFocusFramePainter',
      ),
      findsNothing,
    );

    await tester.tap(find.text('Retake photo'));
    await tester.pump();

    expect(find.text('PHOTO'), findsOneWidget);
    expect(find.text('Retake photo'), findsNothing);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_DashedFocusFramePainter',
      ),
      findsOneWidget,
    );
  });

  testWidgets('saved pets can be swiped and More opens their profile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const pets = [
      PetData(
        name: 'Pet 1',
        animalType: 'Cat',
        sex: 'Male',
        breed: 'Persian',
        weight: '8',
        age: '2',
        photoPath: '/missing/pet-1.jpg',
      ),
      PetData(
        name: 'Pet 2',
        animalType: 'Cat',
        sex: 'Female',
        breed: 'Persian',
        weight: '7',
        age: '3',
        photoPath: '/missing/pet-2.jpg',
      ),
      PetData(
        name: 'Pet 3',
        animalType: 'Cat',
        sex: 'Male',
        breed: 'Persian',
        weight: '9',
        age: '4',
        photoPath: '/missing/pet-3.jpg',
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen(initialPets: pets)),
    );

    expect(find.text('Pet 1'), findsOneWidget);
    expect(find.text('Pet feeling unwell?'), findsOneWidget);
    expect(find.text('More'), findsNWidgets(2));

    await tester.drag(find.byType(ListView), const Offset(-180, 0));
    await tester.pumpAndSettle();

    expect(find.text('Pet 3'), findsOneWidget);
    tester
        .widget<ElevatedButton>(find.byType(ElevatedButton).at(1))
        .onPressed!();
    await tester.pumpAndSettle();

    expect(find.text('Pet 3'), findsOneWidget);
    expect(find.text('Edit Pet'), findsNothing);
  });

  testWidgets('add pet form requires every field', (tester) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AddPetScreen()));

    expect(find.text('All fields are required.'), findsOneWidget);
    expect(find.byType(DropdownButton<String>), findsNWidgets(2));

    await tester.tap(find.text('Save Pet'));
    await tester.pump();
    expect(find.text('Semua field wajib diisi.'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<String>).first);
    await tester.pumpAndSettle();
    expect(find.text('Kucing'), findsOneWidget);
    expect(find.text('Anjing'), findsOneWidget);
    expect(find.text('Kelinci'), findsOneWidget);
    expect(find.text('Hamster'), findsOneWidget);
    expect(find.text('Male'), findsNothing);
    expect(find.text('Female'), findsNothing);

    await tester.tap(find.text('Kucing'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButton<String>).last);
    await tester.pumpAndSettle();
    expect(find.text('Male'), findsOneWidget);
    expect(find.text('Female'), findsOneWidget);
  });

  testWidgets('add pet upload opens the gallery and accepts a selected photo', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(292, 632);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const channel = MethodChannel('plugins.flutter.io/image_picker');
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      return '/tmp/pet-from-gallery.jpg';
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );

    await tester.pumpWidget(const MaterialApp(home: AddPetScreen()));
    await tester.tap(find.text('Upload Photo *'));
    await tester.pumpAndSettle();

    expect(calls, hasLength(1));
    expect(calls.single.method, 'pickImage');
    expect(calls.single.arguments['source'], ImageSource.gallery.index);
    expect(find.text('Photo added'), findsOneWidget);
    expect(find.text('Scan Pet'), findsNothing);
  });

  testWidgets(
    'sign-in validates required fields and reports unavailable mode',
    (tester) async {
      tester.view.physicalSize = const Size(393, 873);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PetCareApp());
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('Get Ready'), findsOneWidget);
      await tester.tap(find.text('Login'));
      await tester.pump();
      expect(
        find.text('Enter your name, a valid email, and password.'),
        findsOneWidget,
      );

      await tester.enterText(find.byType(TextField).at(0), 'Alex');
      await tester.enterText(find.byType(TextField).at(1), 'alex@example.com');
      await tester.enterText(find.byType(TextField).at(2), 'password');
      await tester.tap(find.text('Login'));
      await tester.pump();
      expect(
        find.text('Email and password login is not connected yet.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('auth UI stays in place when keyboard appears', (tester) async {
    tester.view.physicalSize = const Size(393, 873);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const PetCareApp());
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    final getReady = find.text('Get Ready');
    final positionBeforeKeyboard = tester.getTopLeft(getReady);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pump();

    expect(tester.getTopLeft(getReady), positionBeforeKeyboard);
  });

  testWidgets('sign-up password visibility control works', (tester) async {
    tester.view.physicalSize = const Size(393, 873);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PetCareApp());
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<TextField>(find.byType(TextField).at(2)).obscureText,
      isTrue,
    );
    await tester.tap(find.byTooltip('Show password').first);
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField).at(2)).obscureText,
      isFalse,
    );
    await tester.tap(find.text('Sign Up').last);
    await tester.pump();
    expect(find.text('Enter your name to continue.'), findsOneWidget);
  });

  testWidgets('screens stay usable on a compact Android viewport', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PetCareApp());
    expect(tester.takeException(), isNull);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Create account'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('scan review saves required pet details', (tester) async {
    PetData? savedPet;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              savedPet = await Navigator.of(context).push<PetData>(
                MaterialPageRoute<PetData>(
                  builder: (_) =>
                      const ScanReviewScreen(photoPath: '/missing/photo.jpg'),
                ),
              );
            },
            child: const Text('Open review'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open review'));
    await tester.pumpAndSettle();

    expect(find.text('Cat'), findsOneWidget);
    expect(find.text('Persian'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Arthur');
    await tester.enterText(find.byType(TextField).at(1), '8');
    await tester.enterText(find.byType(TextField).at(2), '2');

    await tester.ensureVisible(find.byType(DropdownButton<String>));
    await tester.pump();
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Male').last);
    await tester.pump();

    await tester.tap(find.text('Confirm & Save Pet'));
    await tester.pumpAndSettle();

    expect(savedPet?.name, 'Arthur');
    expect(savedPet?.animalType, 'Cat');
    expect(savedPet?.breed, 'Persian');
    expect(savedPet?.sex, 'Male');
    expect(savedPet?.weight, '8');
    expect(savedPet?.age, '2');
  });

  testWidgets('edit pet updates only allowed fields', (tester) async {
    PetData? updatedPet;
    const original = PetData(
      name: 'Arthur',
      animalType: 'Cat',
      sex: 'Male',
      breed: 'Persian',
      weight: '8',
      age: '2',
      photoPath: '/missing/photo.jpg',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              updatedPet = await Navigator.of(context).push<PetData>(
                MaterialPageRoute<PetData>(
                  builder: (_) => const EditPetScreen(pet: original),
                ),
              );
            },
            child: const Text('Open edit'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open edit'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.text('Cat'), findsOneWidget);
    expect(find.text('Persian'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Milo');
    await tester.enterText(find.byType(TextField).at(1), '9');
    await tester.enterText(find.byType(TextField).at(2), '3');

    await tester.ensureVisible(find.byType(DropdownButton<String>));
    await tester.pump();
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female').last);
    await tester.pump();

    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(updatedPet?.name, 'Milo');
    expect(updatedPet?.sex, 'Female');
    expect(updatedPet?.weight, '9');
    expect(updatedPet?.age, '3');
    expect(updatedPet?.animalType, 'Cat');
    expect(updatedPet?.breed, 'Persian');
  });

  testWidgets('pet profile opens menu and delete confirmation', (tester) async {
    const pet = PetData(
      name: 'Arthur',
      animalType: 'Cat',
      sex: 'Male',
      breed: 'Persian',
      weight: '8',
      age: '2',
      photoPath: '/missing/photo.jpg',
    );

    await tester.pumpWidget(
      const MaterialApp(home: PetProfileScreen(pet: pet)),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_MealChartPainter',
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint &&
            widget.painter.runtimeType.toString() == '_HealthBarChartPainter',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pump();

    expect(find.text('Edit Pet'), findsOneWidget);
    expect(find.text('Delete Pet'), findsOneWidget);

    await tester.tap(find.text('Delete Pet'));
    await tester.pump();

    expect(find.text('Delete Pet?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(find.text('Delete Pet?'), findsNothing);

    final historyTop = tester.getTopLeft(find.text('History Session')).dy;
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -80));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('History Session')).dy,
      lessThan(historyTop),
    );
  });
}
