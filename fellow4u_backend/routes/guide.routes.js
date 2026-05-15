const express = require('express');
const router  = express.Router();
const auth    = require('../middleware/auth.middleware');
const { getGuides, getGuideById } = require('../controllers/guide.controller');
router.get('/',          auth, getGuides);
router.get('/:guideId',  auth, getGuideById);
module.exports = router;
