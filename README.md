# Brain Forge (Flutter)

aplikacja Flutter prezentująca listę postaci z Rick and Morty API z wyszukiwaniem i stronicowaniem (infinite scroll). Projekt pokazuje praktyczne użycie architektury z warstwami (data/domain/presentation), BLoC, Retrofit/Dio, generacją kodu i lokalizacją.

## Wersje środowiska
- Flutter: 3.35.4
- Dart: 3.9.2

Sprawdź lokalne wersje:

```bash
flutter --version
dart --version
```

## Jak uruchomić
1) Zainstaluj zależności:
```bash
flutter pub get
```

2) Wygeneruj kod (Freezed, Retrofit, Injectable, Slang):
```bash
dart run build_runner build --delete-conflicting-outputs
```

3) Uruchom aplikację:
```bash
flutter run
```

4) Testy jednostkowe:
```bash
flutter test
```

## O projekcie – na czym polega
- Ekran główny wyświetla siatkę postaci z Rick and Morty API.
- Pasek wyszukiwania (sticky) filtruje po nazwie (`name`), np. `?name=rick`.
- Doładowywanie kolejnych stron następuje przy dojściu do dołu listy (infinite scroll).
- Ekran szczegółowy postaci (feature `character`) może prezentować dodatkowe informacje (rozszerzalne).

Źródło danych: `https://rickandmortyapi.com/api` (domyślny `baseUrl` ustawiony w `ApiConstants`). Timeouty połączeń są konfigurowalne.

## Użyte paczki (kluczowe)
- flutter_bloc: zarządzanie stanem (BLoC/Cubit)
- freezed, freezed_annotation: niezmiennicze modele i unie stanów + generacja
- retrofit, retrofit_generator: deklaratywny klient HTTP
- dio: warstwa HTTP, interceptory i konfiguracja klienta
- injectable, get_it: wstrzykiwanie zależności i DI container
- go_router: routing deklaratywny
- fpdart: Either i funkcyjne modele wyników
- rxdart: debounce dla wyszukiwania
- cached_network_image: cache obrazów
- slang, slang_flutter: lokalizacja/i18n

Pełna lista w `pubspec.yaml`.

## Architektura
- core/ – konfiguracje globalne (routing, klient API, interceptory, DI, style, i18n)
- lib/features/** – funkcjonalności wydzielone domenowo
  - data/ – modele (DTO), repozytoria (dostęp do API)
  - domain/ – encje i serwisy domenowe
  - presnetation/ – Cubit/BLoC i widżety UI

Warstwy komunikują się przez interfejsy i serwisy. Strumienie wyszukiwania są zduszane (`debounce`) przed wykonaniem zapytania.

## Struktura (skrót)
```
lib/
  core/
    app/
    client/              # ApiClient (Retrofit) + wygenerowane pliki
    interceptors/        # ApiConstants (baseUrl, timeouts)
    router/              # go_router
    app_constants/       # kolory, teksty
    utils/
  lib/
    features/
      home/
        data/            # HomePageModel, CharacterHomeModel, repo
        domain/          # serwis, encje
        presnetation/    # Cubit, ekrany, widżety (slivery, grid, search)
      character/
        data/            # CharacterModel
        domain/
        presentation/
```

## Generacja kodu
W projekcie używane są pliki `.g.dart` i `.freezed.dart`. Po zmianach w modelach/annotacjach uruchom:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Konfiguracja API
Domyślna konfiguracja znajduje się w:
`lib/core/interceptors/api_constants.dart` – `baseUrl: https://rickandmortyapi.com/api`.

Jeśli chcesz przenieść `baseUrl` do zmiennych środowiskowych, dodaj odpowiednie ładowanie (np. z `.env`) i użyj go w `BaseOptions` DIO.

## Przykładowe funkcje
- Wyszukiwanie: zapytania z `?name=<query>` – patrz `ApiClient.getHomePage(page, search: name)`.
- Stronicowanie: doładowywanie kolejnych stron przy dojściu do dołu listy (`NotificationListener` + `extentAfter`).

## Wkład/kontrybucje
1) Fork repo
2) Stwórz gałąź feature/fix
3) Zrób zmiany, uruchom testy i generację kodu
4) Pull Request

## Licencja
MIT (lub dostosuj do potrzeb projektu)