const express = require('express');
const router  = express.Router();
const auth    = require('../middleware/auth.middleware');
const { getTours } = require('../controllers/tour.controller');
router.get('/', auth, getTours);
module.exports = router;
