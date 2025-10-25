# E-commerce Mobile App 🛍️

A full-featured e-commerce mobile application built with Flutter and Firebase, featuring real-time product catalog, shopping cart, notifications, and seamless user experience. Currently under active development with my senior developer mentor.

## About This Project

This is an ongoing production-level e-commerce application where I'm working alongside a senior developer to build a complete shopping platform. The project demonstrates my ability to work in a team environment, follow industry best practices, and implement complex features in a real-world application.

### My Role & Contributions
- Implementing UI screens based on design specifications
- Building reusable widget components
- Integrating Firebase services for backend functionality
- Working with REST APIs for product data
- Handling state management across the application
- Implementing notification system with Firebase Cloud Messaging
- Contributing to feature development under senior guidance

## Key Features

### 🏠 Home Screen
- Dynamic product carousel with promotional banners
- Category navigation with circular icons
- Featured products grid display
- Shopping cart integration
- Real-time product updates

### 🛒 Product Catalog
- Grid view of products with images and pricing
- Product filtering by category
- Price display in MMK (Myanmar Kyat)
- Discount labels and promotional tags
- Quick add-to-cart functionality
- Smooth scrolling and loading

### 🔔 Notification System
- Firebase Cloud Messaging integration
- Real-time push notifications
- Notification history list
- Custom notification handling
- Badge counts for unread notifications

### 🎨 UI/UX Features
- Clean and modern Material Design interface
- Responsive layouts for different screen sizes
- Custom widgets for consistent design
- Smooth animations and transitions
- Bottom navigation for easy access
- Myanmar Unicode font support

## Tech Stack

### Frontend
- **Flutter & Dart** - Cross-platform mobile framework
- **Material Design 3** - Modern UI components
- **Custom Widgets** - Reusable component library

### Backend & Services
- **Firebase** - Backend infrastructure
    - Firebase Authentication
    - Cloud Firestore (Database)
    - Firebase Cloud Messaging (Push notifications)
    - Firebase Storage
- **REST API** - Product catalog and inventory management
- **HTTP Package** - API communication and data fetching

### State Management
- **StatefulWidget** - Local component state
- **setState()** - UI updates and data binding
- **Async/Await** - Asynchronous operations

### External APIs
- Custom backend API for product catalog
- Payment gateway APIs (planned)
- Delivery service integration (planned)

## Project Architecture

### Clean Folder Structure

    lib/
    ├── blocs/                      # Business logic components
    │   └── product_bloc/
    ├── controllers/                # Screen controllers
    │   └── product_controller.dart
    ├── data/                       # Data layer
    │   └── model/
    │       ├── product_model.dart
    │       └── data.dart
    ├── screens/                    # UI screens
    │   ├── home/
    │   │   ├── grid_view_screen.dart
    │   │   └── home_screen.dart
    │   ├── more/
    │   │   └── more_product_screen.dart
    │   └── notification/
    │       └── notification_screen.dart
    ├── widgets/                    # Reusable widgets
    │   ├── shimmer/
    │   │   └── card_item_widget.dart
    │   ├── carousel_slider_widget.dart
    │   ├── category_circular_widget.dart
    │   ├── contact_screen.dart
    │   └── firebase_options.dart
    └── main.dart                   # App entry point

### Key Components

**Product Management**
- Product model with data serialization
- Product controller for business logic
- Product bloc for state management
- Dynamic product loading from API

**UI Widgets**
- Card item widgets for product display
- Category circular widgets for navigation
- Carousel slider for promotions
- Shimmer loading effects
- Custom reusable components

**Firebase Integration**
- Real-time database synchronization
- Push notification handling
- User authentication flow
- Cloud storage for product images

## Screenshots

<p align="center">
  <img src="screenshots/home_screen.png" width="200" alt="Home Screen" />
  <img src="screenshots/products_grid.png" width="200" alt="Products" />
  <img src="screenshots/notifications.png" width="200" alt="Notifications" />
</p>

### 1. Home Screen - Shopping Center
Dynamic homepage featuring:
- Promotional banner carousel with "Shopping Center" campaign
- Category circles for easy navigation (Clothes, Fashion items)
- Featured products grid with Myanmar pricing
- Add-to-cart quick actions
- Bottom navigation bar

### 2. More Products Screen
Complete product catalog view with:
- Grid layout for easy browsing
- Product images with overlay cart buttons
- Myanmar language product names
- Price display in MMK (Myanmar Kyat)
- Discount labels (100 MMK, 300 MMK, 500 MMK off)
- Infinite scroll for more products

### 3. Notification Center
Push notification management:
- List of all notifications (0-8+)
- Notification descriptions
- Timestamp tracking
- Read/unread status
- Firebase Cloud Messaging integration
- Real-time notification delivery

## What I'm Learning

### Technical Skills
- **Flutter Development**: Building production-grade mobile applications
- **Firebase Integration**: Real-time database, authentication, and cloud messaging
- **API Integration**: Consuming RESTful APIs with proper error handling
- **State Management**: Managing complex application state
- **Widget Composition**: Creating reusable and maintainable UI components
- **Async Programming**: Handling asynchronous operations efficiently

### Professional Skills
- **Team Collaboration**: Working with senior developers
- **Code Reviews**: Receiving and implementing feedback
- **Best Practices**: Following Flutter and Dart conventions
- **Version Control**: Using Git for collaborative development
- **Project Structure**: Organizing large-scale applications
- **Problem Solving**: Debugging and optimizing performance

### Industry Practices
- Clean architecture principles
- Separation of concerns (Model-View-Controller)
- Reusable component design
- API integration patterns
- Firebase service implementation
- Push notification handling

## Technical Highlights

### Firebase Cloud Messaging Setup
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    FirebaseMessaging.instance.subscribeToTopic('news');

### API Integration Example

**Product Data Fetching:**

    void fetchProductList() async {
      try {
        var response = await http.get(
          Uri.parse('YOUR_API_ENDPOINT/products'),
          headers: {
            "Content-Type": "application/json",
          },
        );
        
        if (response.statusCode == 200) {
          List<dynamic> result = jsonDecode(response.body);
          setState(() {
            products = result.map((dynamic item) => 
              item as Map<String, dynamic>
            ).toList();
          });
        } else {
          setState(() {
            isError = true;
          });
        }
      } catch (e) {
        print('Error fetching products: $e');
      }
    }

**Key Points:**
- HTTP GET request to fetch product catalog
- JSON parsing and type casting
- Error handling with try-catch
- State update with setState()
- Loading and error states management

## Current Development Status

### ✅ Completed Features
- [x] Home screen with carousel slider
- [x] Product grid display
- [x] Category navigation
- [x] Firebase integration (Authentication, Firestore, FCM)
- [x] Notification system
- [x] API integration for product data
- [x] Shopping cart UI
- [x] Bottom navigation
- [x] Myanmar language support

### 🚧 In Progress
- [ ] Complete shopping cart functionality
- [ ] User profile management
- [ ] Order history
- [ ] Payment gateway integration
- [ ] Product search and filtering
- [ ] Wishlist feature

### 📋 Planned Features
- [ ] User reviews and ratings
- [ ] Advanced product filtering
- [ ] Multi-language support
- [ ] Dark mode theme
- [ ] Order tracking
- [ ] Customer support chat
- [ ] Social media sharing

## Setup & Installation

**Note:** This is an ongoing project under active development. Some features may be incomplete.

### Prerequisites
- Flutter SDK 3.x
- Dart SDK
- Android Studio / VS Code
- Firebase account
- Backend API endpoint (for product data)

### Installation Steps

1. Clone the repository

       git clone [your-repo-url]
       cd ecommerce-app

2. Install dependencies

       flutter pub get

3. Configure Firebase
    - Add your `google-services.json` (Android)
    - Add your `GoogleService-Info.plist` (iOS)
    - Update Firebase configuration in `firebase_options.dart`

4. Configure API Endpoint
    - Update API base URL in your configuration
    - Set up authentication tokens if required

5. Run the app

       flutter run

## Challenges & Solutions

### Challenge 1: Firebase Messaging Integration
**Problem:** Setting up push notifications with proper permissions across Android/iOS
**Solution:** Implemented comprehensive permission requests and topic subscriptions for targeted notifications

### Challenge 2: Dynamic Product Loading
**Problem:** Handling large product catalogs efficiently
**Solution:** Implemented pagination and shimmer loading effects for better UX

### Challenge 3: State Management
**Problem:** Managing product state across multiple screens
**Solution:** Used combination of StatefulWidget and proper state lifting techniques

### Challenge 4: API Integration
**Problem:** Handling API rate limits and error states
**Solution:** Implemented proper error handling and fallback UI states

## Learning Journey

### Week 1-2: Foundation
- Set up Flutter project structure
- Implemented basic UI screens
- Learned Firebase basics

### Week 3-4: Feature Development
- Built product catalog system
- Integrated Firebase services
- Implemented notification system

### Week 5-6: API Integration
- Connected external product APIs
- Handled data serialization
- Implemented error handling

### Ongoing: Refinement
- Code reviews with senior developer
- Performance optimizations
- UI/UX improvements

## Development Environment

- **IDE:** Android Studio / VS Code
- **Flutter Version:** 3.x
- **Dart Version:** 3.x
- **Min SDK:** Android 21 (Lollipop)
- **Target SDK:** Android 33

## Mentorship Experience

Working on this project with a senior developer has taught me:
- How to structure large-scale applications
- Professional coding standards and conventions
- Effective debugging and problem-solving approaches
- How to work with external APIs and services
- Team collaboration and communication skills
- Code review processes and feedback implementation

## Future Enhancements

- Complete e-commerce checkout flow
- Implement payment gateway (Wave Money, KBZ Pay)
- Add product recommendation system
- Enhance search with filters and sorting
- Build admin panel for product management
- Implement analytics and tracking
- Add multi-vendor support
- Create delivery tracking system

## Contributing

This is a learning project under mentorship. Currently not accepting external contributions, but feedback and suggestions are welcome!

## Acknowledgments

Special thanks to my senior developer mentor for guidance, code reviews, and teaching industry best practices throughout this project.

---

**Status:** 🚧 Under Active Development

**Built with Flutter** 💙

This project represents my journey in mobile app development, working on a real-world e-commerce application with professional guidance. It showcases my ability to learn quickly, implement complex features, and work effectively in a team environment.

**Keywords**: #Flutter #Ecommerce #Firebase #MobileApp #Dart #API #CloudMessaging #Learning #Mentorship #Myanmar