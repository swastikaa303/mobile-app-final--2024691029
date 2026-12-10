# Recipe Explorer 🍽️
Student name:baniya Swastika
Student ID:2024691029

## About the Project

Recipe Explorer is a Flutter app that I made to help users find and explore different recipes. Users can browse food categories, search for meals, check ingredients and cooking instructions, and save their favorite recipes.

I used TheMealDB API to get recipe information and SharedPreferences to save favorite meals.

## Features

- Browse different food categories with images.
- View meals from each category.
- Search for recipes by meal name.
- View meal details, including image, category, area, ingredients, measurements, and instructions.
- Add and remove recipes from favorites.
- Save favorite meals even after closing the app.
- Switch between Home, Search, and Favorites using the bottom navigation bar.
- Show loading messages, error messages, and messages when no search results are found.

## App Screenshots

### 1. Home Screen
![Home ](screenshots/home.png)


### 2. Search Screen

Allows users to search for meals by name.

![Search Screen](screenshots/search.png)


### 3. Favorites Screen

Shows the recipes saved by the user.

![Favorites Screen](screenshots/favourite.png)

## 4. food list
![food list](screenshots/list.png)

## 5.  recipe
![recipe](screenshots/recipe.png)


## Technologies Used

- **Flutter** – Used to build the application.
- **Dart** – Used for writing the app code.
- **HTTP** – Used to get data from the API.
- **SharedPreferences** – Used to save favorite meals.
- **TheMealDB API** – Used to get meal and recipe information.

## API Used

I used [TheMealDB API](https://www.themealdb.com/api.php) to get the meal data.

Some of the API endpoints used:

| Endpoint | Purpose |
|---|---|
| `categories.php` | Get food categories |
| `filter.php?c=` | Get meals by category |
| `lookup.php?i=` | Get meal details |
| `search.php?s=` | Search for meals |

## Project Folder Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── screens/
│   ├── favorites_screen.dart
│   ├── home_screen.dart
│   ├── meal_detail_screen.dart
│   ├── meal_list_screen.dart
│   └── search_screen.dart
├── services/
│   ├── favorites_storage.dart
│   └── meal_api.dart
└── widgets/
    └── meal_card.dart
```

## How to Run the App

### Requirements

- Flutter SDK
- Dart SDK
- VS Code or Android Studio
- Chrome or Android emulator

### Steps

**1. Clone the repository**

```bash
git clone https://github.com/swastikaa303/mobile-app-final--2024691029-..git
```

**2. Open the project folder**

```bash
cd recipe_explorer
```

**3. Install the packages**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

To run on Chrome:

```bash
flutter run -d chrome
```

## Packages

The main packages used in this project are:

- `http`
- `shared_preferences`

## What I Learned

While making this project, I learned how to:

- Build app screens using Flutter.
- Connect an application to a REST API.
- Get and display JSON data.
- Create Dart model classes.
- Use `setState()` to update the UI.
- Navigate between different screens.
- Create reusable widgets.
- Save data locally using SharedPreferences.
- Handle loading and error situations.

## Future Improvements

Some features I would like to add in the future:

- Random recipe suggestions.
- Filter meals by country.
- Dark mode.
- Recipe videos.
- Pull-to-refresh.

---

**Thanks for checking out my Recipe Explorer project!**