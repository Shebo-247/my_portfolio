# Brooklyn Gilbert - Portfolio Website

A beautiful, responsive Flutter Web portfolio website built with clean architecture and modern design principles.

## 🎯 Features

- **Responsive Design**: Optimized for mobile, tablet, and desktop
- **MVVM Architecture**: Clean separation of concerns with feature-based structure
- **State Management**: Riverpod for efficient state management
- **Modern UI**: Pastel gradients, smooth animations, and clean design
- **Routing**: GoRouter for navigation
- **Type-safe**: Full type safety with Dart

## 📁 Project Structure

```
lib/
├── core/
│   ├── theme/           # App colors and theme
│   ├── utils/           # Constants and utilities
│   └── widgets/         # Reusable widgets
├── features/
│   ├── home/            # Hero section
│   ├── about/           # About section
│   ├── work_process/    # Work process section
│   ├── portfolio/       # Portfolio grid
│   ├── blog/            # Blog section
│   ├── services/        # Services section
│   ├── testimonials/    # Testimonials
│   └── contact/         # Contact form
├── router/              # App routing
└── main.dart           # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)

### Installation

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run -d chrome
   ```

3. **Build for production:**
   ```bash
   flutter build web
   ```

## 🎨 Sections

1. **Hero Section** - Introduction with profile image, stats, and CTA buttons
2. **About Section** - Personal information and skills
3. **Work Process** - 4-step process cards in 2×2 grid
4. **Portfolio** - Project showcase with responsive grid (3/2/1 columns)
5. **Call-to-Action** - Project inquiry section
6. **Blog** - Latest articles (horizontal scroll on mobile)
7. **Services** - Service offerings with features
8. **Clients** - Trusted company logos
9. **Testimonials** - Client feedback
10. **Contact** - Contact form with validation
11. **Footer** - Links and social media

## 🛠️ Technologies Used

- **Flutter 3.x** - UI framework
- **Riverpod** - State management
- **GoRouter** - Routing
- **Google Fonts** - Typography (Poppins & Inter)
- **Material 3** - Design system

## 📱 Responsive Breakpoints

- **Mobile**: < 600px
- **Tablet**: 600px - 1100px
- **Desktop**: > 1100px

## 🎨 Color Palette

- **Primary**: Purple (#7C3AED)
- **Gradients**: Soft purple, pink, green, blue, and orange
- **Background**: Light gray (#FAFAFA)
- **Text**: Dark gray for primary, lighter grays for secondary

## 📝 Customization

### Update Personal Information

Edit the content in:
- `lib/features/home/view/widgets/hero_section.dart` - Name and introduction
- `lib/features/about/view/about_section.dart` - About text and skills
- `lib/features/contact/view/contact_section.dart` - Contact information

### Update Portfolio Items

Edit `assets/data/portfolio.json` to add/modify projects.

### Update Blog Posts

Edit `assets/data/blog.json` to add/modify blog articles.

### Update Services

Edit `assets/data/services.json` to modify service offerings.

### Change Colors

Edit `lib/core/theme/app_colors.dart` to customize the color scheme.

## 🌐 Deployment

### Deploy to Firebase Hosting

```bash
flutter build web
firebase deploy
```

### Deploy to GitHub Pages

```bash
flutter build web --base-href "/your-repo-name/"
# Copy build/web contents to gh-pages branch
```

### Deploy to Netlify

```bash
flutter build web
# Drag and drop build/web folder to Netlify
```

## 📄 License

This project is open source and available under the MIT License.

## 👤 Author

**Brooklyn Gilbert**
- Portfolio: [Your Website]
- GitHub: [@yourusername]
- LinkedIn: [Your LinkedIn]

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## ⭐ Show your support

Give a ⭐️ if you like this project!
