# 🍽️ Recipe Explorer

### A Flutter Mobile Application for Discovering Food Recipes

Recipe Explorer is a mobile application developed using Flutter and Dart. It allows users to explore food categories, discover recipes, search for meals, view ingredients and cooking instructions, and save their favorite recipes.

---

## 👨‍🎓 Student Information

| Detail | Information |
|---|---|
| Student Name | Sujan Khadka |
| Student ID | 2024791078 |
| Application Name | Recipe Explorer |
| Framework | Flutter |
| Programming Language | Dart |
| Flutter Version | 3.47.5 |
| Dart Version | 3.13.4 |

---

## 📱 About the Project

Recipe Explorer is developed as a Mobile App Design final project.

The application uses TheMealDB API to retrieve recipe information. Users can browse different food categories, search for meals, view complete recipe details, and save favorite meals for later.

The application provides a simple interface with bottom navigation and local favorite storage.

---

## ✨ Features

### 1. Home Screen
- Display different food categories.
- Browse available recipe categories.
- Select a category to explore meals.
- Display loading and error states.
- Retry when loading fails.

### 2. Recipe List
- Display recipes based on selected categories.
- Show recipe images and names.
- Select a recipe to view its details.

### 3. Recipe Details
- Display meal name and image.
- Show food category and area.
- Display ingredients and measurements.
- Show cooking instructions.

### 4. Search Screen
- Search recipes by meal name.
- Display matching recipes.
- Show a message when no recipes are found.

### 5. Favorites Screen
- Add recipes to favorites.
- Remove recipes from favorites.
- Store favorite recipe IDs locally.
- Keep favorites saved using SharedPreferences.

### 6. Navigation
- Home screen.
- Search screen.
- Favorites screen.

### 7. Additional Application Features
- About screen.
- Material Design 3 interface.
- Loading indicators.
- API error handling and retry functionality.

---


## 📸 Application Screenshots

### 🏠 Home Screen
![Home Screen](docs/screenshots/home.png)

### 🔍 Search Screen
![Search Screen](docs/screenshots/search.png)

### ❤️ Favorites Screen
![Favorites Screen](docs/screenshots/favorites.png)

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Programming language |
| TheMealDB API | Recipe data |
| HTTP | API communication |
| SharedPreferences | Local favorite storage |
| URL Launcher | Opening external links |
| Material Design 3 | Application interface |

---

## 🌐 API Used

**TheMealDB API**

Website: https://www.themealdb.com/api.php

The application uses the API to retrieve:
- Food categories.
- Recipes by category.
- Complete meal details.
- Search results.
- Random meals (if enabled in the application).

---

## 📂 Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── screens/
│   ├── about_screen.dart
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

---

## 📦 Dependencies

- `http` – Communicates with TheMealDB API.
- `shared_preferences` – Saves favorite meal IDs locally.
- `url_launcher` – Opens external URLs.
- `cupertino_icons` – Provides icon support.

---

## 🚀 Installation and Running Instructions

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android Emulator or Android Device
- Internet connection

### Step 1: Clone the repository

```bash
git clone https://github.com/sujankhadka701/Mobile_appdevelopment.git
```

### Step 2: Open the project directory

```bash
cd Mobile_appdevelopment
```

### Step 3: Install dependencies

```bash
flutter pub get
```

### Step 4: Check Flutter setup

```bash
flutter doctor
```

### Step 5: Run the application

```bash
flutter run
```

---

## 🎯 Learning Objectives

Through this project, I practiced:

- Flutter application development.
- Dart programming.
- StatelessWidget and StatefulWidget.
- State management using setState.
- Screen navigation.
- REST API integration.
- JSON data parsing.
- Asynchronous programming using async and await.
- Local data persistence using SharedPreferences.
- Organizing a Flutter project into models, screens, services, and widgets.

---

## 👨‍💻 Developer

**Sujan Khadka**

Student ID: 2024791078

Developed for the Mobile App Design Final Project.

**GitHub Repository:**  
https://github.com/sujankhadka701/Mobile_appdevelopment

---

Thank you for visiting my Recipe Explorer project! 🍽️