# Union Academy

School management app be Flutter yeteseraw. Firebase config sayhon endihum yiseral (demo mode be sample data). Firebase kadergu bhoala mulu backend yesyral.

---

## Menged A | APK yizihat be GitHub

Yhi mengedu qelal new ena computerh lay minim install madreg ayasfelgm.

### Ergaji 1 | GitHub Account

1. https://github.com hidew "Sign up" adrgw (yefre new)
2. Username, email, password chemer

### Ergaji 2 | Repository chemer

1. Ke GitHub simefaru (top right) `+` gudguad tekbet
2. `New repository` mret
3. Repository name `union-academy` blen sechu
4. `Public` yhun blen mretu (`Private` behuletm yhonal)
5. `Create repository` tetequ

### Ergaji 3 | File yhen tekel

Hulet menged alu

**Menged 1 | Web upload (yqellal)**

1. Yheanl zip filachwn extract adrgw (yehone `school_app` folder ygagenetu)
2. Ke GitHub repository page lay `uploading an existing file` hidew tetequ
3. Ye school_app folder wist yalut hulun file drag adrgw upload adrgw
4. **awakenut** `.github/workflows/build.yml` fileu m atrsu (yhi APK yaserwal)
5. `Commit changes` tetequ

**Menged 2 | Terminal**

Yhen commands ke computerh terminal lay ronew

```bash
cd school_app
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/union-academy.git
git push -u origin main
```

`YOUR_USERNAME` blen yenanteu ye GitHub username yaderguat.

### Ergaji 4 | APK yalut yizihat

1. GitHub repository lay `Actions` tab tetequ
2. `Build Android APK` blen ye workflow tayalachu
3. Ke commit bhwala `run` yjemral (automatically)
4. Ye run lay 5-10 minute yifgal
5. Sales, sarach anesu yhen tayalachu
   - **Artifacts** kifil `union-academy-apk` yiblal
   - Yizihat aderfut zip yfetal (wist apk fileu balw)
6. Debub `Releases` tab lay yaw hidew apk yizihat gebe

### Ergaji 5 | APK be phone install

1. APK filuen ke phone lay copy adergew (USB wys email wys Telegram)
2. Phone `Settings > Security` hidew `Install from unknown sources` on adrgw
3. APK filew lay tap adergew, Install tetequ
4. Union Academy app yizihat!

---

## Menged B | Ke Computer lay APK madereg

Sitesalachu yhen mengedu tekekemut

### Ergaji 1 | Flutter Install

https://docs.flutter.dev/get-started/install lay hidew ye computerh gara yamsassal install adrgu (Windows / Mac / Linux)

Sales `flutter doctor` blachu tesequl. Hulun setup end tesheryen wana ymokru.

### Ergaji 2 | Zip Extract

Ye union_academy.zip fileuchhwn extract adrgu. school_app blen ye folder ygagenetu.

### Ergaji 3 | Project setup

Terminal kifit school_app folder tigebalachu

```bash
cd school_app
flutter create --platforms=android --org=com.unionacademy --project-name=union_academy .
flutter pub get
```

### Ergaji 4 | APK sirat

```bash
flutter build apk --release
```

5-10 minute yifgal. Ke setmokur bhwala `build/app/outputs/flutter-apk/app-release.apk` lay APK yifetral.

### Ergaji 5 | Le phone laku

APK fileu ke phone lay copy adrgu ena install adrgu.

---

## Firebase Setup (option)

Sample data lay setekomo Firebase asafliginim. Real backend le madreg gnb, keteklun agebbet

1. https://console.firebase.google.com project chemru
2. Authentication, Firestore, Messaging enable adrgu
3. FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
Yhi command `lib/firebase_options.dart` yasaydsal.

4. `flutter build apk --release` ende gena serat adrgu

### Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    match /announcements/{doc} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    match /exams/{doc} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    match /feedback/{doc} {
      allow create: if request.auth != null;
      allow read: if request.auth != null &&
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
  }
}
```

---

## Screens

- Splash → Welcome (first launch) → Home
- Home be bottom navigation
  - News (categorized announcements)
  - Timetable (grade → day → periods)
  - FAB (Clubs / Quiz)
  - Exams (grade selector)
  - About (contact + feedback)

## Project Structure

```
lib/
├── main.dart
├── firebase_options.dart
├── models/ (announcement, exam, class_schedule, club, quiz)
├── services/ (auth, firestore, notification)
├── screens/ (splash, welcome, home, announcements, timetable,
│             clubs, exams, about, quiz, login)
└── utils/ (theme, constants)
```

## Customization

- `lib/utils/constants.dart` School name, contact, mission
- `lib/utils/theme.dart` Colors ena styling
- `lib/models/club.dart` Clubs list
- `lib/models/quiz.dart` Quiz questions
- `lib/models/class_schedule.dart` Timetable data
