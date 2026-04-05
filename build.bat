@echo off
echo ================================
echo Сборка APK игры "Динозаврик"
echo ================================
echo.

cd android

echo Проверка Gradle...
if not exist "gradlew.bat" (
    echo Создание Gradle wrapper...
    powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/gradle/gradle/master/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'"
)

echo.
echo Сборка APK...
call gradlew.bat assembleRelease

echo.
echo ================================
if exist "app\build\outputs\apk\release\app-release.apk" (
    echo APK успешно создан!
    echo Путь: android\app\build\outputs\apk\release\app-release.apk
    echo.
    echo Скопировать в корневую папку?
    set /p COPY="Да/Нет: "
    if /i "%COPY%"=="Да" (
        copy "app\build\outputs\apk\release\app-release.apk" "..\DinoGame.apk"
        echo APK скопирован в: DinoGame.apk
    )
) else (
    echo Ошибка: APK не найден!
    echo Проверьте ошибки сборки выше.
)
echo ================================
pause
