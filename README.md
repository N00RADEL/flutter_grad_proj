# News App 📰

A Flutter news application built with **Clean Architecture** and **BLoC/Cubit** state management. It fetches live news articles from [NewsAPI](https://newsapi.org/), filters out articles without images, handles broken image links gracefully, and lets users browse full article details.

## ✨ Features

- **Clean Architecture:** Strict separation of concerns across `data`, `domain`, and `presentation` layers.
- **State Management:** Predictable UI states (`NewsLoading`, `NewsSuccess`, `NewsError`) using `flutter_bloc` (`Cubit`).
- **DTO-to-Entity Mapping:** Decouples API response models (`NewsDto`, `ArticlesDto`) from domain entities (`NewsEntity`, `ArticleEntity`) via `toEntity()`.
- **Functional Error Handling:** Sealed `ResultApi<T>` wrapper (`Success` / `Error`) for safe API calls without crashing the UI.
- **Smart Image Handling:** Automatically removes articles with empty image URLs in the repository layer and hides broken network images cleanly using `errorBuilder`.
- **Article Details View:** Tap any news card to navigate to a scrollable details screen displaying the full image, title, and description/content.
- **Manual Dependency Injection:** Constructor injection connecting `HomeApiImp` → `HomeDataSourceImp` → `HomeRepoImp` → `GetNewsUseCase` → `NewsCubit`.

## 🏗️ Project Structure

```text
lib/
├── core/
│   ├── api/
│   │   └── result_api.dart
│   ├── routes/
│   │   └── app_routes.dart
│   └── theme/
│       └── app_theme.dart
├── features/
│   ├── data/
│   │   ├── api/
│   │   │   ├── home_api_imp.dart
│   │   │   └── home_api_interface.dart
│   │   ├── model/
│   │   │   └── news_dto.dart
│   │   └── repo/
│   │       ├── data_source/
│   │       │   └── home_data_source_imp.dart
│   │       └── repo/
│   │           └── home_repo_imp.dart
│   ├── domain/
│   │   ├── entities/
│   │   │   └── news_entity.dart
│   │   ├── repo/
│   │   │   ├── home_data_source_interface.dart
│   │   │   └── home_repo_interface.dart
│   │   └── use_case/
│   │       └── get_news_use_case.dart
│   └── presentation/
│       ├── view/
│       │   ├── screens/
│       │   │   ├── details_screen.dart
│       │   │   ├── home_screen.dart
│       │   │   └── splash_screen.dart
│       │   └── widgets/
│       │       ├── image_news.dart
│       │       └── item_card_news.dart
│       └── view_model/
│           ├── news_cubit.dart
│           └── news_state.dart
└── main.dart




🔄 Data Flow
HomeApiImp (HTTP) → NewsDto → HomeDataSourceImp (toEntity) → HomeRepoImp (filter empty images) → GetNewsUseCase → NewsCubit → HomeScreen / DetailsScreen



🛠️ Tech Stack
Flutter & Dart

flutter_bloc (Cubit state management)

http (REST API integration)

NewsAPI (/v2/everything)