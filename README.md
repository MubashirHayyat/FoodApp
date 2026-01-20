# Food Application Demo (Alpha Version)

A modern Flutter food delivery application built with **Clean Architecture**, **MVVM pattern**, and **Riverpod** for state management. This is a fully functional demo application showcasing best practices in Flutter development.

## 📱 Features

### Authentication

- 🔐 **Login Screen**
  - Email and password authentication
  - Form validation
  - Error handling
  - Demo credentials display
  - Smooth transitions

- 📝 **Sign Up Screen**
  - User registration
  - Email, password, name, and optional phone
  - Password confirmation
  - Form validation
  - Automatic login after registration

- 👤 **User Session Management**
  - Persistent login state
  - Auto-login on app restart
  - Secure logout
  - User profile display

- 🛡️ **Protected Routes**
  - Authentication guard
  - Automatic redirect to login
  - Session persistence

### Core Features

- 🏠 **Home Screen**
  - Display food categories with horizontal scrolling
  - Featured items carousel
  - Search bar for food items
  - Grid view of all food items
  - Pull-to-refresh functionality
  - Smooth animations and transitions

- 📱 **Category Screen**
  - Filter food items by category
  - Search functionality with real-time filtering
  - Lazy loading/pagination support
  - Category chips for quick filtering
  - Grid layout with responsive design

- 🍔 **Food Detail Screen**
  - Full food item information
  - High-quality image display
  - Price, rating, and description
  - Quantity selector
  - Add to cart functionality
  - Favorite/unfavorite toggle
  - Availability status

- 🛒 **Cart Screen**
  - View all cart items
  - Update item quantities
  - Remove items from cart
  - Real-time total calculation
  - Proceed to checkout
  - Empty state handling

- 💳 **Checkout Screen**
  - Order summary
  - Delivery address (mock)
  - Total calculation
  - Place order functionality
  - Order confirmation

- 👤 **Profile Screen**
  - User information display
  - Past orders list
  - Order details with expandable items
  - Order status indicators
  - Pull-to-refresh

- ⭐ **Favorites/Wishlist**
  - Add/remove items from favorites
  - Persistent storage
  - Visual indicators on food cards
  - Quick access from any screen

### UI/UX Features

- 🌙 **Dark Mode Support**
  - Automatic theme switching
  - System theme detection
  - Smooth theme transitions
  - Consistent design in both themes

- 🎨 **Modern Design System**
  - Custom color palette
  - Google Fonts (Poppins)
  - Consistent spacing and typography
  - Rounded corners and shadows
  - Material Design 3

- ✨ **Animations**
  - Shimmer loading placeholders
  - Favorite button animations
  - Hero transitions
  - Smooth page transitions
  - Loading indicators

- 📱 **Responsive Design**
  - Works on all screen sizes
  - Portrait and landscape support
  - Adaptive layouts
  - Touch-friendly UI elements

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

### Domain Layer (`lib/domain/`)
**Business Logic - Independent of frameworks**

- **Entities** (`entities/`)
  - `FoodItem`: Core food product entity
  - `Category`: Food category entity
  - `CartItem`: Shopping cart item entity
  - `Order`: Order entity
  - `User`: User entity for authentication

- **Repositories** (`repositories/`)
  - `FoodRepository`: Abstract interface for food operations
  - `CartRepository`: Abstract interface for cart operations
  - `FavoritesRepository`: Abstract interface for favorites
  - `OrderRepository`: Abstract interface for orders
  - `AuthRepository`: Abstract interface for authentication

- **Use Cases** (`usecases/`)
  - `GetCategories`: Fetch all categories
  - `GetFoodItems`: Fetch food items with filters
  - `GetFeaturedItems`: Fetch featured items

### Data Layer (`lib/data/`)
**Data Management - Handles data sources**

- **Models** (`models/`)
  - `FoodItemModel`: Extends FoodItem entity
  - `CategoryModel`: Extends Category entity
  - JSON serialization/deserialization

- **Data Sources** (`datasources/`)
  - **Remote** (`remote/`): Mock JSON data source
  - **Local** (`local/`): Hive storage for cart, favorites, and user session

- **Repositories** (`repositories/`)
  - Concrete implementations of domain repositories
  - Error handling and data transformation

### Presentation Layer (`lib/presentation/`)
**UI Layer - Flutter-specific code**

- **Features** (`features/`)
  - Feature-based modular structure
  - Each feature contains:
    - `screens/`: UI screens
    - `providers/`: Riverpod state management

- **Widgets** (`widgets/`)
  - **Common**: Reusable widgets (SearchBar, ErrorWidget, EmptyStateWidget)
  - **Cards**: FoodCard, CategoryCard, CategoryChip
  - **Buttons**: FavoriteButton with animations
  - **Loading**: LoadingIndicator, Shimmer placeholders

### Core (`lib/core/`)
**Shared utilities and configurations**

- **Constants**: App-wide constants and spacing
- **Theme**: Light/dark theme configuration
- **Errors**: Failure classes for error handling
- **Providers**: Dependency injection setup

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_constants.dart      # App-wide constants
│   │   └── spacing.dart            # Spacing constants
│   ├── errors/
│   │   └── failures.dart          # Error handling
│   ├── providers/
│   │   └── providers.dart          # DI providers
│   └── theme/
│       ├── app_colors.dart         # Color palette
│       └── app_theme.dart          # Theme configuration
│
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── cart_local_data_source.dart
│   │   │   └── favorites_local_data_source.dart
│   │   └── remote/
│   │       └── food_remote_data_source.dart
│   ├── models/
│   │   ├── food_item_model.dart
│   │   └── category_model.dart
│   └── repositories/
│       ├── food_repository_impl.dart
│       ├── cart_repository_impl.dart
│       ├── favorites_repository_impl.dart
│       └── order_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   ├── food_item.dart
│   │   ├── category.dart
│   │   ├── cart_item.dart
│   │   └── order.dart
│   ├── repositories/
│   │   ├── food_repository.dart
│   │   ├── cart_repository.dart
│   │   ├── favorites_repository.dart
│   │   └── order_repository.dart
│   └── usecases/
│       ├── get_categories.dart
│       ├── get_food_items.dart
│       └── get_featured_items.dart
│
└── presentation/
    ├── features/
    │   ├── auth/
    │   │   ├── providers/
    │   │   │   └── auth_providers.dart
    │   │   └── screens/
    │   │       ├── login_screen.dart
    │   │       └── signup_screen.dart
    │   ├── home/
    │   │   ├── providers/
    │   │   │   └── home_providers.dart
    │   │   └── screens/
    │   │       └── home_screen.dart
    │   ├── categories/
    │   │   └── screens/
    │   │       └── categories_screen.dart
    │   ├── food_detail/
    │   │   ├── providers/
    │   │   │   └── food_detail_providers.dart
    │   │   └── screens/
    │   │       └── food_detail_screen.dart
    │   ├── cart/
    │   │   ├── providers/
    │   │   │   └── cart_providers.dart
    │   │   └── screens/
    │   │       └── cart_screen.dart
    │   ├── order/
    │   │   └── screens/
    │   │       └── checkout_screen.dart
    │   ├── profile/
    │   │   ├── providers/
    │   │   │   └── profile_providers.dart
    │   │   └── screens/
    │   │       └── profile_screen.dart
    │   └── favorites/
    │       └── providers/
    │           └── favorites_providers.dart
    │
    ├── screens/
    │   ├── main_screen.dart         # Main screen with bottom nav
    │   └── splash_screen.dart       # Auth guard/splash screen
    │
    └── widgets/
        ├── common/
        │   ├── bottom_navigation.dart
        │   ├── error_widget.dart
        │   └── search_bar.dart
        ├── cards/
        │   ├── food_card.dart
        │   └── category_card.dart
        ├── buttons/
        │   └── favorite_button.dart
        └── loading/
            └── loading_indicator.dart

assets/
├── data/
│   ├── mock_categories.json        # Mock category data
│   └── mock_food_items.json         # Mock food item data
├── images/                          # Image assets
└── icons/                           # Icon assets

test/
├── food_item_test.dart              # Unit tests
└── cart_item_test.dart              # Unit tests
```

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK**: 3.9.2 or higher
- **Dart SDK**: Latest stable version
- **IDE**: Android Studio / VS Code with Flutter extensions
- **Device/Emulator**: iOS Simulator, Android Emulator, or physical device

### Installation Steps

1. **Clone the repository** (if applicable):
```bash
git clone <repository-url>
cd food_app
```

2. **Install dependencies**:
```bash
flutter pub get
```

3. **Run the app**:
```bash
flutter run
```

4. **Run tests**:
```bash
flutter test
```

5. **Build for production**:
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 🔄 State Management

The app uses **Riverpod** for state management:

### Provider Types

- **FutureProvider**: For async data fetching
  ```dart
  final categoriesProvider = FutureProvider<List<Category>>((ref) async {
    // Fetch categories
  });
  ```

- **StateProvider**: For simple state
  ```dart
  final selectedCategoryProvider = StateProvider<String?>((ref) => null);
  ```

- **StateNotifierProvider**: For complex state management
  ```dart
  final favoritesNotifierProvider = StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
    return FavoritesNotifier(repository);
  });
  ```

### Key Providers

- **Authentication**
  - `authNotifierProvider`: Main auth state management
  - `currentUserProvider`: Current authenticated user
  - `isAuthenticatedProvider`: Authentication status

- **Food & Categories**
  - `categoriesProvider`: All food categories
  - `featuredItemsProvider`: Featured food items
  - `foodItemsProvider`: Food items with filters

- **Cart**
  - `cartItemsProvider`: Shopping cart items
  - `cartTotalProvider`: Cart total amount
  - `cartItemCountProvider`: Total items count

- **Favorites**
  - `favoritesNotifierProvider`: Favorites state
  - `isFavoriteProvider`: Check if item is favorite

- **Orders**
  - `ordersProvider`: Past orders

## 💾 Local Storage

### Hive Storage

The app uses **Hive** for local persistence:

- **Cart Storage**: Persists cart items across app restarts
- **Favorites Storage**: Persists favorite items
- **Automatic Initialization**: Hive boxes are initialized on app start

### Storage Keys

- `cart`: Shopping cart items
- `favorites`: Favorite food item IDs
- `user`: Current authenticated user data

## 📊 Mock Data

The app uses mock JSON data for demonstration:

### Data Files

- **`assets/data/mock_categories.json`**: 
  - 6 food categories (Burgers, Pizza, Drinks, Desserts, Salads, Sushi)
  - Each with id, name, imageUrl, description

- **`assets/data/mock_food_items.json`**:
  - 15 food items across different categories
  - Each with id, name, category, imageUrl, price, description, rating, availability

### Data Structure

```json
{
  "id": "food_1",
  "name": "Classic Cheeseburger",
  "category": "cat_1",
  "imageUrl": "https://...",
  "price": 12.99,
  "description": "Juicy beef patty...",
  "rating": 4.5,
  "availability": true
}
```

## 🎨 Design System

### Color Palette

```dart
Primary:     #E63946 (Vibrant Red)
Secondary:   #457B9D (Blue)
Accent:      #F77F00 (Orange)
Success:     #28A745 (Green)
Error:       #DC3545 (Red)
Warning:     #FFC107 (Yellow)
```

### Typography

- **Font Family**: Poppins (via Google Fonts)
- **Text Styles**:
  - Display Large/Medium/Small
  - Headline Medium
  - Title Large/Medium
  - Body Large/Medium/Small

### Spacing

```dart
xs:  4.0
sm:  8.0
md:  16.0
lg:  24.0
xl:  32.0
xxl: 48.0
```

### Components

- **Cards**: Rounded corners (12px), elevation (2)
- **Buttons**: Rounded (12px), padding (16px vertical)
- **Input Fields**: Rounded (12px), filled background

## 🧪 Testing

### Unit Tests

Example unit tests are included:

- `test/food_item_test.dart`: Tests for FoodItem entity
- `test/cart_item_test.dart`: Tests for CartItem entity

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/food_item_test.dart

# Run with coverage
flutter test --coverage
```

## 📦 Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_riverpod` | ^2.6.1 | State management |
| `hive_flutter` | ^1.1.0 | Local storage |
| `cached_network_image` | ^3.4.1 | Image caching |
| `google_fonts` | ^6.2.1 | Custom fonts |
| `shimmer` | ^3.0.0 | Loading placeholders |
| `intl` | ^0.19.0 | Internationalization |
| `equatable` | ^2.0.5 | Value equality |

## 🔧 Code Examples

### Using a Provider

```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    
    return categoriesAsync.when(
      data: (categories) => ListView(...),
      loading: () => LoadingIndicator(),
      error: (error, stack) => ErrorWidget(message: error.toString()),
    );
  }
}
```

### Authentication Example

```dart
// Sign in
final success = await ref.read(authNotifierProvider.notifier).signIn(
  email: 'user@example.com',
  password: 'password123',
);

// Get current user
final currentUser = ref.watch(currentUserProvider);

// Check authentication status
final isAuthenticated = ref.watch(isAuthenticatedProvider);

// Sign out
await ref.read(authNotifierProvider.notifier).signOut();
```

### Adding to Cart

```dart
final repository = ref.read(cartRepositoryProvider);
final result = await repository.addToCart(
  foodItemId: 'food_1',
  quantity: 2,
);
```

### Toggling Favorites

```dart
ref.read(favoritesNotifierProvider.notifier)
   .toggleFavorite('food_1');
```

## 🐛 Troubleshooting

### Common Issues

1. **Hive initialization error**
   - Ensure `Hive.initFlutter()` is called in `main()`
   - Check that boxes are properly initialized

2. **Image loading issues**
   - Verify network permissions in AndroidManifest.xml
   - Check image URLs in mock data

3. **Provider errors**
   - Ensure `ProviderScope` wraps the app
   - Check provider dependencies

4. **Build errors**
   - Run `flutter clean`
   - Run `flutter pub get`
   - Delete `pubspec.lock` and reinstall

## 🔐 Authentication

### Demo Credentials

The app includes mock authentication with demo users:

- **Email**: `user@example.com`
- **Password**: `password123`

Or create a new account using the Sign Up screen.

### Authentication Flow

1. **App Launch**: Splash screen checks authentication status
2. **Not Authenticated**: Redirects to Login screen
3. **Login/Sign Up**: User authenticates
4. **Authenticated**: Access to main app features
5. **Logout**: Clears session and returns to Login

### Features

- ✅ Email/Password authentication
- ✅ User registration
- ✅ Persistent sessions
- ✅ Auto-login on app restart
- ✅ Secure logout
- ✅ Protected routes

## 🚧 Future Enhancements

- [ ] Real API integration
- [ ] OAuth integration (Google, Apple)
- [ ] Biometric authentication
- [ ] Password reset functionality
- [ ] Email verification
- [ ] Payment gateway integration
- [ ] Push notifications
- [ ] Advanced search filters
- [ ] Order tracking
- [ ] Social features (sharing, reviews)
- [ ] Multi-language support
- [ ] Offline mode
- [ ] Image upload
- [ ] Real-time updates

## 📝 Code Quality

- ✅ Clean Architecture
- ✅ Separation of Concerns
- ✅ Dependency Injection
- ✅ Error Handling
- ✅ Type Safety
- ✅ Documentation
- ✅ Reusable Components
- ✅ Consistent Code Style

## 📄 License

This project is for demonstration purposes.

## 👥 Author

Food App Demo Team

## 🙏 Acknowledgments

- Flutter Team
- Riverpod Community
- Material Design Team

---

**Note**: This is an alpha version for demonstration purposes. Some features may be incomplete or use mock data.
