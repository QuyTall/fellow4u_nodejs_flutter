// server.js — Fellow4U Backend
const express = require('express');
const cors    = require('cors');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Log requests
app.use((req, _, next) => {
  console.log(`[${new Date().toLocaleTimeString()}] ${req.method} ${req.path}`);
  next();
});

// Routes
app.use('/api/auth',          require('./routes/auth.routes'));
app.use('/api/users',         require('./routes/user.routes'));
app.use('/api/trips',         require('./routes/trip.routes'));
app.use('/api/guides',        require('./routes/guide.routes'));
app.use('/api/tours',         require('./routes/tour.routes'));
app.use('/api/messages',      require('./routes/message.routes'));
app.use('/api/notifications', require('./routes/notification.routes'));

// Home
app.get('/', (_, res) => res.json({
  message: '🚀 Fellow4U API Server đang chạy!',
  apis: {
    'API 1  POST': '/api/auth/signup',
    'API 2  POST': '/api/auth/signin',
    'API 3  PUT':  '/api/users/update',
    'API 4  POST': '/api/trips',
    'API 5  GET':  '/api/trips/my',
    'API 6  POST': '/api/offers (tripId)',
    'API 7  GET':  '/api/guides',
    'API 8  PUT':  '/api/users/update (avatar_url)',
    'API 9  POST': '/api/messages',
    'API 10 GET':  '/api/notifications',
  }
}));

app.listen(process.env.PORT || 3000, () =>
  console.log(`🚀 Server: http://localhost:${process.env.PORT || 3000}`)
);
