# Disaster Management System - Deployment Guide

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- MongoDB 5.0+
- React Native development environment (for mobile development)
- Firebase account (for push notifications)
- Git

### Local Development Setup

1. **Clone and Install Dependencies**
   ```bash
   # Backend
   cd backend
   npm install
   cp .env.example .env
   
   # Web Dashboard
   cd ../web-dashboard
   npm install
   
   # Mobile App
   cd ../mobile-app
   npm install
   ```

2. **Configure Environment Variables**
   
   Edit `backend/.env`:
   ```env
   NODE_ENV=development
   PORT=5000
   MONGODB_URI=mongodb://localhost:27017/disaster-management
   JWT_SECRET=your-super-secret-key-here
   CORS_ORIGIN=http://localhost:3000
   ```

3. **Start Development Servers**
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

## 🌐 Production Deployment

### Backend (Node.js API)

#### Option 1: Docker Deployment
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY src ./src
EXPOSE 5000
CMD ["npm", "start"]
```

#### Option 2: Traditional Server
```bash
# On your server
git clone <repository-url>
cd disaster-management-system/backend
npm install --production
cp .env.example .env
# Configure production environment variables
npm start
```

#### Environment Variables for Production
```env
NODE_ENV=production
PORT=5000
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/disaster-management
JWT_SECRET=super-secure-production-key-256-chars
JWT_REFRESH_SECRET=super-secure-refresh-key-256-chars
CORS_ORIGIN=https://yourdomain.com

# Email Configuration
EMAIL_HOST=smtp.sendgrid.net
EMAIL_PORT=587
EMAIL_USER=apikey
EMAIL_PASS=your-sendgrid-api-key

# SMS Configuration
TWILIO_ACCOUNT_SID=your-twilio-account-sid
TWILIO_AUTH_TOKEN=your-twilio-auth-token
TWILIO_PHONE_NUMBER=+1234567890

# Firebase Configuration
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY=-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----
FIREBASE_CLIENT_EMAIL=firebase-adminsdk@project.iam.gserviceaccount.com
```

### Web Dashboard Deployment

#### Build for Production
```bash
cd web-dashboard
npm run build
```

#### Deploy to Static Hosting
- **Netlify**: Drag and drop the `build` folder
- **Vercel**: Connect your GitHub repository
- **AWS S3 + CloudFront**: Upload build files to S3 bucket

### Mobile App Deployment

#### Android
```bash
cd mobile-app
# Build APK
npx react-native build-android

# Build AAB for Play Store
cd android
./gradlew bundleRelease
```

#### iOS
```bash
cd mobile-app
# Open in Xcode
npx react-native run-ios --configuration Release
```

### Database Setup

#### MongoDB Atlas (Recommended)
1. Create MongoDB Atlas cluster
2. Set up database user with read/write permissions
3. Configure IP whitelist (0.0.0.0/0 for production)
4. Get connection string and update `MONGODB_URI`

#### Self-hosted MongoDB
```bash
# Install MongoDB
sudo apt-get install mongodb

# Start MongoDB service
sudo systemctl start mongod
sudo systemctl enable mongod

# Create database and user
mongo
use disaster-management
db.createUser({
  user: "dmuser",
  pwd: "secure-password",
  roles: [ { role: "readWrite", db: "disaster-management" } ]
})
```

## 🔧 Configuration

### Firebase Setup (Push Notifications)

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create new project
   - Enable Cloud Messaging

2. **Generate Service Account Key**
   - Go to Project Settings → Service Accounts
   - Generate private key (JSON file)
   - Extract values for environment variables

3. **Configure Mobile Apps**
   - Add Android/iOS apps to Firebase project
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place in respective mobile app directories

### External API Integrations

#### Weather API (OpenWeatherMap)
```env
WEATHER_API_KEY=your-openweathermap-api-key
WEATHER_API_URL=https://api.openweathermap.org/data/2.5
```

#### Earthquake Data (USGS)
```env
EARTHQUAKE_API_URL=https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_hour.geojson
```

## 🔒 Security Checklist

- [ ] Use strong, unique JWT secrets (256+ characters)
- [ ] Enable HTTPS in production
- [ ] Configure CORS properly
- [ ] Set up rate limiting
- [ ] Use environment variables for all secrets
- [ ] Enable MongoDB authentication
- [ ] Set up proper firewall rules
- [ ] Configure CSP headers
- [ ] Use secure cookies for web sessions
- [ ] Enable audit logging

## 🔍 Monitoring & Logging

### Application Monitoring
```bash
# Install PM2 for process management
npm install -g pm2

# Start backend with PM2
pm2 start backend/src/server.js --name disaster-management-api

# Monitor processes
pm2 monit
```

### Log Management
```bash
# Backend logs are stored in:
backend/logs/combined.log
backend/logs/error.log

# Rotate logs with logrotate (Linux)
sudo nano /etc/logrotate.d/disaster-management
```

### Health Checks
```bash
# Backend health check
curl http://localhost:5000/health

# Database health check
curl http://localhost:5000/api/v1/health/db
```

## 📱 Mobile App Distribution

### Android (Google Play Store)
1. Build signed APK/AAB
2. Create Google Play Console account
3. Create app listing
4. Upload build and complete store listing
5. Submit for review

### iOS (App Store)
1. Enroll in Apple Developer Program
2. Create App Store Connect record
3. Archive and upload via Xcode
4. Complete App Store listing
5. Submit for review

## 🚨 Emergency Procedures

### System Downtime
1. Check server status and logs
2. Verify database connectivity
3. Check external service dependencies
4. Scale infrastructure if needed
5. Communicate with users via alternative channels

### Data Backup
```bash
# MongoDB backup
mongodump --host localhost:27017 --db disaster-management --out ./backup/

# Automated daily backups
0 2 * * * /usr/bin/mongodump --host localhost:27017 --db disaster-management --out /backup/$(date +\%Y-\%m-\%d)
```

### Recovery Procedures
```bash
# Restore from backup
mongorestore --host localhost:27017 --db disaster-management ./backup/disaster-management/
```

## 📈 Scaling Considerations

### Horizontal Scaling
- Use load balancer (nginx, AWS ALB)
- Deploy multiple API instances
- Use Redis for session storage
- Implement database sharding

### Performance Optimization
- Enable gzip compression
- Use CDN for static assets
- Implement API caching
- Optimize database queries
- Use connection pooling

## 🧪 Testing

### Backend Testing
```bash
cd backend
npm test
npm run test:coverage
```

### Web Dashboard Testing
```bash
cd web-dashboard
npm test
npm run test:e2e
```

### Mobile App Testing
```bash
cd mobile-app
npm test
```

## 📞 Support & Maintenance

### Regular Maintenance Tasks
- [ ] Update dependencies monthly
- [ ] Review and rotate secrets quarterly
- [ ] Clean up old data (automated via cron jobs)
- [ ] Monitor error rates and performance
- [ ] Review access logs for security issues

### Emergency Contacts
- System Administrator: [admin@yourdomain.com]
- Database Administrator: [dba@yourdomain.com]
- Security Team: [security@yourdomain.com]

---

**🎉 Congratulations! Your Disaster Management System is now ready for deployment.**

For technical support or questions, please refer to the documentation in the `docs/` directory or create an issue in the repository.