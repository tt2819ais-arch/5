# 🔧 Установка JDK 17 для локальной сборки

## ⚠️ Проблема

Сборка упала с ошибкой:
```
No matching variant of com.android.tools.build:gradle:8.3.2 was found.
Incompatible because this component declares a component, compatible with Java 11 
and the consumer needed a component, compatible with Java 8
```

**Причина:** AGP 8.3.2 требует Java 11+, но система использует Java 8.

## ✅ Решение

### Вариант 1: Скачать JDK 17 вручную (РЕКОМЕНДУЕТСЯ)

1. **Откройте:** https://adoptium.net/temurin/releases/?version=17

2. **Выберите:**
   - Operating System: Windows
   - Architecture: x64
   - Package Type: JDK
   - Version: 17 (LTS)

3. **Скачайте:** `.msi` installer (~180 MB)

4. **Установите:**
   - Запустите скачанный `.msi`
   - Отметьте "Set JAVA_HOME variable"
   - Отметьте "Add to PATH"
   - Нажмите "Install"

5. **Проверьте установку:**
   ```cmd
   java -version
   ```
   Должно показать: `openjdk version "17.0.x"`

### Вариант 2: Через Chocolatey

```cmd
choco install temurin17 -y
```

### Вариант 3: Использовать Android Studio

Если у вас установлен Android Studio:

1. Откройте Android Studio
2. File → Project Structure → SDK Location
3. Скопируйте путь к JDK (обычно содержит `jbr` или `jre`)
4. Установите JAVA_HOME:
   ```cmd
   set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
   ```

## 🚀 После установки JDK 17

### Локальная сборка:

```bash
cd C:\Users\accso\Desktop\spoof\CameraSpoof

# Проверьте Java
java -version

# Соберите проект
gradlew.bat assembleDebug

# APK будет здесь:
# app\build\outputs\apk\debug\app-debug.apk
```

### GitHub Actions:

GitHub Actions уже настроен на JDK 17 в `.github/workflows/android.yml`:
```yaml
- name: Set up JDK 17
  uses: actions/setup-java@v4
  with:
    java-version: '17'
    distribution: 'temurin'
```

**Сборка на GitHub должна работать!** Проблема только с локальной сборкой.

## 🔍 Проверка текущей Java

```cmd
# Версия Java
java -version

# Путь к Java
where java

# JAVA_HOME
echo %JAVA_HOME%
```

## 📝 Если JAVA_HOME не установлен

### Windows (постоянно):
1. Win + R → `sysdm.cpl` → Enter
2. Advanced → Environment Variables
3. System variables → New
4. Variable name: `JAVA_HOME`
5. Variable value: `C:\Program Files\Eclipse Adoptium\jdk-17.0.13.11-hotspot`
6. OK → OK

### Windows (временно):
```cmd
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.13.11-hotspot
set PATH=%JAVA_HOME%\bin;%PATH%
```

## ✅ Готово!

После установки JDK 17:
- ✅ Локальная сборка будет работать
- ✅ GitHub Actions уже работает с JDK 17
- ✅ Можно собирать через Android Studio
- ✅ Можно собирать через командную строку

---

**Текущий статус:**
- ❌ Локальная сборка: требует JDK 17
- ✅ GitHub Actions: настроен на JDK 17
- ⏳ Ожидание установки JDK 17

**Время:** 2026-05-24 21:40 UTC
