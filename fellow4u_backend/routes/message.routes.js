const express = require('express');
const router  = express.Router();
const auth    = require('../middleware/auth.middleware');
const { sendMessage, getMessages } = require('../controllers/message.controller');
router.post('/',              auth, sendMessage);
router.get('/:otherId',       auth, getMessages);
module.exports = router;
