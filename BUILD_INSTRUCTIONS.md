# Инструкция по сборке CameraSpoof

## Проблема
Для сборки проекта требуется JDK 17, но на вашем ПК установлен JDK 25, который не поддерживается Kotlin.

## Решение 1: Автоматическая установка (в процессе)
Сейчас загружается JDK 17. После завершения загрузки выполните:

```bash
cd C:\Users\accso\Desktop\spoof\CameraSpoof

# Установите JAVA_HOME на JDK 17
set JAVA_HOME=C:\Program Files\Java\jdk-17.0.11+9
set PATH=%JAVA_HOME%\bin;%PATH%

# Запустите сборку
gradlew.bat assembleDebug
```

## Решение 2: Ручная установка JDK 17

### Шаг 1: Скачайте JDK 17
Откройте в браузере:
https://adoptium.net/temurin/releases/?version=17

Выберите:
- Operating System: Windows
- Architecture: x64
- Package Type: JDK
- Нажмите Download

### Шаг 2: Установите JDK 17
1. Запустите скачанный .msi файл
2. Установите в: C:\Program Files\Eclipse Adoptium\jdk-17.x.x.x-hotspot
3. Завершите установку

### Шаг 3: Соберите проект
Откройте командную строку (cmd.exe):

```cmd
cd C:\Users\accso\Desktop\spoof\CameraSpoof

set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.11.9-hotspot
set ANDROID_HOME=C:\Users\accso\AppData\Local\Android\Sdk
set PATH=%JAVA_HOME%\bin;%PATH%

gradlew.bat clean assembleDebug
```

## Решение 3: Использование Android Studio

1. Откройте Android Studio
2. File → Open → Выберите папку CameraSpoof
3. Дождитесь синхронизации Gradle
4. Build → Build Bundle(s) / APK(s) → Build APK(s)

Android Studio автоматически использует правильную версию JDK.

## Где найти собранный APK

После успешной сборки APK будет здесь:
```
C:\Users\accso\Desktop\spoof\CameraSpoof\app\build\outputs\apk\debug\app-debug.apk
```

## Текущий статус

✅ Проект создан
✅ Все файлы на месте
✅ Android SDK найден
✅ Gradle wrapper готов
⏳ Загружается JDK 17...
⏳ Ожидание сборки...

## Проверка статуса загрузки JDK 17

Проверьте файл:
```
C:\Users\accso\Desktop\jdk17.zip
```

Если файл появился и имеет размер ~200MB, загрузка завершена.
