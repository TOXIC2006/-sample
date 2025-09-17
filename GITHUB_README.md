# 🚨 Disaster Management System

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)](https://nodejs.org/)
[![React](https://img.shields.io/badge/React-18-blue.svg)](https://reactjs.org/)
[![React Native](https://img.shields.io/badge/React%20Native-0.72-purple.svg)](https://reactnative.dev/)
[![MongoDB](https://img.shields.io/badge/MongoDB-5.0+-green.svg)](https://www.mongodb.com/)

A comprehensive disaster preparedness and emergency response system designed for educational institutions. The system consists of a mobile application for students and staff, and a web dashboard for administrators.

## 📱 Features

### Mobile Application (Students & Staff)
- **🔐 User Authentication**: Secure login and registration system
- **🗺️ Localized Hazard Map**: GPS-based interactive map showing regional disaster-prone zones
- **🆘 One-Tap SOS System**: Emergency alert system with live GPS tracking
- **✅ "I Am Safe" Check-in**: Quick safety status reporting during emergencies
- **🎓 Virtual Drills & Learning**: Interactive safety protocols and scenario-based training

### Web Dashboard (School Administrators)
- **🏢 Centralized Management**: User and institutional data management
- **📢 Emergency Broadcast System**: Campus-wide push notifications
- **📊 Real-time Monitoring**: Live safety status and SOS alert tracking
- **🏃‍♂️ Drill Scheduling**: Virtual disaster drill management and monitoring

## 🏗️ System Architecture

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

## 🛠️ Technology Stack

- **Backend**: Node.js, Express.js, Socket.IO, MongoDB
- **Web Frontend**: React 18, Ant Design, Redux Toolkit
- **Mobile**: React Native, React Navigation, Redux
- **Real-time**: WebSocket connections for live updates
- **Authentication**: JWT-based secure authentication
- **Notifications**: Firebase Cloud Messaging, SMS (Twilio)
- **Maps**: React Native Maps, Leaflet (web)

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- MongoDB 5.0+
- React Native development environment
- Firebase account (for notifications)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/disaster-management-system.git
   cd disaster-management-system
   ```

2. **Install dependencies**
   ```bash
   # Backend
   cd backend && npm install
   
   # Web Dashboard
   cd ../web-dashboard && npm install
   
   # Mobile App
   cd ../mobile-app && npm install
   ```

3. **Configure environment variables**
   ```bash
   cp backend/.env.example backend/.env
   # Edit .env with your configuration
   ```

4. **Start development servers**
   ```bash
   # Terminal 1: Backend (Port 5000)
   cd backend && npm run dev
   
   # Terminal 2: Web Dashboard (Port 3000)
   cd web-dashboard && npm start
   
   # Terminal 3: Mobile App
   cd mobile-app && npx react-native start
   npx react-native run-android # or run-ios
   ```

## 📁 Project Structure

```
disaster-management-system/
├── backend/                 # Node.js API server
│   ├── src/
│   │   ├── controllers/     # Route controllers
│   │   ├── models/          # Database models
│   │   ├── routes/          # API routes
│   │   ├── services/        # Business logic
│   │   └── config/          # Configuration files
│   └── package.json
├── web-dashboard/           # React admin dashboard
│   ├── src/
│   │   ├── components/      # Reusable components
│   │   ├── pages/           # Application pages
│   │   ├── services/        # API services
│   │   └── store/           # Redux store
│   └── package.json
├── mobile-app/              # React Native mobile app
│   ├── src/
│   │   ├── components/      # UI components
│   │   ├── screens/         # Application screens
│   │   ├── navigation/      # Navigation setup
│   │   └── services/        # API and location services
│   └── package.json
├── docs/                    # Project documentation
└── assets/                  # Shared resources
```

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the `backend/` directory:

```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/disaster-management
JWT_SECRET=your-super-secret-key
CORS_ORIGIN=http://localhost:3000

# Firebase Configuration
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY=your-firebase-private-key
FIREBASE_CLIENT_EMAIL=your-firebase-client-email

# SMS Configuration (Twilio)
TWILIO_ACCOUNT_SID=your-twilio-account-sid
TWILIO_AUTH_TOKEN=your-twilio-auth-token
```

### Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Cloud Messaging
3. Generate a service account key
4. Add configuration to environment variables

## 📱 Mobile App Setup

### Android
1. Place `google-services.json` in `mobile-app/android/app/`
2. Run `npx react-native run-android`

### iOS
1. Place `GoogleService-Info.plist` in `mobile-app/ios/`
2. Run `npx react-native run-ios`

## 🌐 API Documentation

The API documentation is available at:
- Local: `http://localhost:5000/api/docs`
- Live demo: [API Documentation](https://your-domain.com/api/docs)

### Key Endpoints

- **Authentication**: `POST /api/v1/auth/login`
- **Emergency Alerts**: `POST /api/v1/alerts/sos`
- **Safety Check-ins**: `POST /api/v1/checkins`
- **User Management**: `GET /api/v1/users`
- **Drill Management**: `GET /api/v1/drills`

## 🧪 Testing

```bash
# Backend tests
cd backend && npm test

# Web dashboard tests
cd web-dashboard && npm test

# Mobile app tests
cd mobile-app && npm test
```

## 🚢 Deployment

### Production Deployment

1. **Backend**: Deploy to cloud platforms (AWS, Heroku, DigitalOcean)
2. **Web Dashboard**: Deploy to static hosting (Netlify, Vercel)
3. **Mobile Apps**: Publish to App Store and Google Play Store
4. **Database**: Use MongoDB Atlas for production

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment instructions.

## 🔐 Security Features

- JWT-based authentication with refresh tokens
- Rate limiting to prevent abuse
- Input validation and sanitization
- Secure password hashing with bcrypt
- CORS protection
- Helmet.js security headers
- Environment-based configuration

## 🌟 Key Features in Detail

### Real-time Emergency Response
- Instant SOS alerts with GPS coordinates
- Live tracking of user locations during emergencies
- Multi-channel notifications (Push, SMS, Email)
- Real-time status updates via WebSocket

### Safety Management
- Interactive hazard zone mapping
- Automated drill scheduling and monitoring
- Safety check-in system with photo verification
- Emergency contact management

### Administrative Tools
- User role management (Students, Staff, Admins)
- Institution-wide broadcast messaging
- Comprehensive reporting and analytics
- Emergency response coordination

## 📊 Screenshots

### Mobile App
| Feature | Screenshot |
|---------|------------|
| Dashboard | ![Dashboard](assets/screenshots/mobile-dashboard.png) |
| SOS Alert | ![SOS](assets/screenshots/mobile-sos.png) |
| Hazard Map | ![Map](assets/screenshots/mobile-map.png) |

### Web Dashboard
| Feature | Screenshot |
|---------|------------|
| Admin Dashboard | ![Admin](assets/screenshots/web-dashboard.png) |
| Emergency Management | ![Emergency](assets/screenshots/web-emergency.png) |
| User Management | ![Users](assets/screenshots/web-users.png) |

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow the existing code style
- Write tests for new features
- Update documentation as needed
- Ensure all tests pass before submitting PR

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

If you need help or have questions:

1. Check the [Documentation](docs/)
2. Search existing [Issues](https://github.com/your-username/disaster-management-system/issues)
3. Create a new issue with detailed information

## 🙏 Acknowledgments

- [React Native](https://reactnative.dev/) for mobile development
- [Ant Design](https://ant.design/) for UI components
- [Socket.IO](https://socket.io/) for real-time communication
- [Firebase](https://firebase.google.com/) for push notifications
- [MongoDB](https://www.mongodb.com/) for database storage

## 📈 Roadmap

- [ ] Multi-language support
- [ ] Offline mode capabilities
- [ ] Integration with government alert systems
- [ ] Advanced analytics dashboard
- [ ] AI-powered risk assessment
- [ ] IoT sensor integration

---

**Built with ❤️ for safer educational environments**

For more information, visit our [website](https://your-website.com) or contact us at [support@your-domain.com](mailto:support@your-domain.com)