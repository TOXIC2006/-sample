# Disaster Management System

A comprehensive disaster preparedness and emergency response system designed for educational institutions, consisting of a mobile application for students and staff, and a web dashboard for administrators.

## 🚨 System Overview

### Mobile Application (Students & Staff)
- **User Authentication**: Secure login and registration system
- **Localized Hazard Map**: GPS-based interactive map showing regional disaster-prone zones
- **One-Tap SOS System**: Emergency alert system with live GPS tracking
- **"I Am Safe" Check-in**: Quick safety status reporting during emergencies
- **Virtual Drills & Learning**: Interactive safety protocols and scenario-based training

### Web Dashboard (School Administrators)
- **Centralized Management**: User and institutional data management
- **Emergency Broadcast System**: Campus-wide push notifications
- **Real-time Monitoring**: Live safety status and SOS alert tracking
- **Drill Scheduling**: Virtual disaster drill management and monitoring

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Mobile App    │    │  Web Dashboard  │    │   Backend API   │
│  (React Native)│◄──►│    (React)      │◄──►│  (Node.js)      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
         └───────────────────────┼───────────────────────┘
                                 │
                    ┌─────────────────┐
                    │    Database     │
                    │   (MongoDB)     │
                    └─────────────────┘
```

## 📱 Technology Stack

### Mobile App
- **Framework**: React Native
- **Navigation**: React Navigation 6
- **Maps**: React Native Maps
- **Location**: React Native Geolocation
- **Push Notifications**: React Native Push Notification / Firebase
- **State Management**: Redux Toolkit
- **Authentication**: AsyncStorage + JWT

### Web Dashboard
- **Framework**: React 18
- **UI Library**: Material-UI / Ant Design
- **State Management**: Redux Toolkit
- **Real-time**: Socket.IO Client
- **Charts**: Chart.js / D3.js
- **Authentication**: JWT

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MongoDB with Mongoose
- **Authentication**: JWT + bcrypt
- **Real-time**: Socket.IO
- **Push Notifications**: Firebase Cloud Messaging
- **External APIs**: Weather/Disaster APIs

## 🚀 Getting Started

### Prerequisites
- Node.js 18+
- npm or yarn
- MongoDB
- React Native CLI
- Android Studio / Xcode (for mobile development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd disaster-management-system
   ```

2. **Install dependencies for all components**
   ```bash
   # Backend
   cd backend
   npm install
   
   # Web Dashboard
   cd ../web-dashboard
   npm install
   
   # Mobile App
   cd ../mobile-app
   npm install
   ```

3. **Set up environment variables**
   ```bash
   # Copy environment files
   cp backend/.env.example backend/.env
   cp web-dashboard/.env.example web-dashboard/.env
   cp mobile-app/.env.example mobile-app/.env
   ```

4. **Start the development servers**
   ```bash
   # Terminal 1: Backend
   cd backend
   npm run dev
   
   # Terminal 2: Web Dashboard
   cd web-dashboard
   npm start
   
   # Terminal 3: Mobile App
   cd mobile-app
   npx react-native start
   npx react-native run-android # or run-ios
   ```

## 📁 Project Structure

```
disaster-management-system/
├── mobile-app/                 # React Native mobile application
│   ├── src/
│   │   ├── components/         # Reusable UI components
│   │   ├── screens/           # Application screens
│   │   ├── navigation/        # Navigation configuration
│   │   ├── services/          # API and external services
│   │   ├── store/             # Redux store and slices
│   │   └── utils/             # Utility functions
│   ├── android/               # Android-specific files
│   ├── ios/                   # iOS-specific files
│   └── package.json
├── web-dashboard/             # React web dashboard
│   ├── src/
│   │   ├── components/        # Reusable UI components
│   │   ├── pages/             # Application pages
│   │   ├── hooks/             # Custom React hooks
│   │   ├── services/          # API services
│   │   ├── store/             # Redux store
│   │   └── utils/             # Utility functions
│   ├── public/                # Static assets
│   └── package.json
├── backend/                   # Node.js backend API
│   ├── src/
│   │   ├── controllers/       # Route controllers
│   │   ├── models/            # Database models
│   │   ├── routes/            # API routes
│   │   ├── middleware/        # Custom middleware
│   │   ├── services/          # Business logic services
│   │   ├── utils/             # Utility functions
│   │   └── config/            # Configuration files
│   └── package.json
├── docs/                      # Project documentation
│   ├── api/                   # API documentation
│   ├── mobile/                # Mobile app documentation
│   └── web/                   # Web dashboard documentation
└── assets/                    # Shared assets and resources
    ├── images/
    ├── icons/
    └── mock-data/
```

## 🔧 Key Features Implementation

### Mobile App Features

1. **GPS-Based Hazard Mapping**
   - Integration with regional disaster APIs
   - Real-time location tracking
   - Overlay of hazard zones on interactive maps

2. **SOS Emergency System**
   - One-tap emergency alert
   - Automatic GPS coordinates transmission
   - Multi-contact notification system

3. **Safety Check-in System**
   - Quick status updates during emergencies
   - Batch notification to administrators
   - Historical status tracking

### Web Dashboard Features

1. **Real-time Monitoring**
   - Live user status updates
   - Interactive map with user locations
   - Emergency alert management

2. **Broadcast Messaging**
   - Campus-wide push notifications
   - Targeted group messaging
   - Message scheduling and templates

3. **User Management**
   - Student and staff registration
   - Role-based access control
   - Institution data management

## 🔐 Security Features

- JWT-based authentication
- Encrypted data transmission
- Secure GPS data handling
- Role-based access control
- Input validation and sanitization
- Rate limiting for API endpoints

## 📊 Monitoring & Analytics

- User engagement metrics
- Emergency response times
- Drill participation rates
- System performance monitoring
- Error tracking and logging

## 🧪 Testing

```bash
# Backend tests
cd backend
npm test

# Web dashboard tests
cd web-dashboard
npm test

# Mobile app tests
cd mobile-app
npm test
```

## 🚢 Deployment

### Production Deployment
- Backend: Docker containers on cloud platforms
- Web Dashboard: Static hosting (Netlify, Vercel)
- Mobile App: App Store / Google Play Store
- Database: MongoDB Atlas

### Environment Configuration
- Development
- Staging
- Production

## 📝 API Documentation

API documentation is available in the `docs/api/` directory and includes:
- Authentication endpoints
- User management
- Emergency systems
- Real-time communications
- External API integrations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For technical support or questions, please:
1. Check the documentation in the `docs/` directory
2. Review existing issues
3. Create a new issue with detailed information

## 🔄 Changelog

See CHANGELOG.md for version history and updates.

---

**Built with ❤️ for safer educational environments**