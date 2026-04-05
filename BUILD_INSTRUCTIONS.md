# 🚀 Инструкция по сборке APK

## Способ 1: GitHub Actions (Рекомендуется - бесплатно)

1. Создайте репозиторий на GitHub
2. Загрузите туда все файлы проекта
3. Создайте файл `.github/workflows/build.yml`:

```yaml
name: Build APK

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'temurin'
          
      - name: Grant execute permission for gradlew
        run: chmod +x android/gradlew
        
      - name: Build APK
        run: |
          cd android
          ./gradlew assembleRelease
          
      - name: Upload APK
        uses: actions/upload-artifact@v3
        with:
          name: app-release
          path: android/app/build/outputs/apk/release/app-release.apk
```

4. Запушьте изменения
5. APK автоматически создастся в разделе Actions

---

## Способ 2: Android Studio

1. Скачайте и установите [Android Studio](https://developer.android.com/studio)
2. Откройте папку `android/` в Android Studio
3. Дождитесь синхронизации Gradle
4. Нажмите **Build > Build Bundle(s) / APK(s) > Build APK(s)**
5. APK будет в: `android/app/build/outputs/apk/release/`

---

## Способ 3: Онлайн-компиляторы

Используйте один из сервисов:
- [https://appsgeyser.com](https://appsgeyser.com) - загрузите HTML, получите APK
- [https://webintoapp.com](https://webintoapp.com) - аналогично
- [https://gonative.io](https://gonative.io) - конвертация сайта в приложение

Загрузите файл `assets/index.html` и получите готовый APK.

---

## Способ 4: Командная строка (если установлен Android SDK)

```bash
# Установите ANDROID_HOME
set ANDROID_HOME=C:\Users\ВашеИмя\AppData\Local\Android\Sdk

# Перейдите в папку проекта
cd dino-game\android

# Соберите APK
gradlew.bat assembleRelease
```

---

## После сборки

APK файл нужно подписать для публикации:

```bash
# Генерация ключа (первый раз)
keytool -genkey -v -keystore dino-key.keystore -alias dino -keyalg RSA -validity 10000

# Подпись APK
apksigner sign --ks dino-key.keystore --out DinoGame-signed.apk app-release.apk
```

---

**Самый простой способ** - использовать GitHub Actions (бесплатно и автоматически)!
