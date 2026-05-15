// controllers/notification.controller.js — API 10
const db = require('../config/database');

const getNotifications = async (req, res) => {
  try {
    const [notifs] = await db.execute(
      'SELECT * FROM notifications WHERE user_id=? ORDER BY created_at DESC', [req.user.id]
    );
    return res.status(200).json({ success: true, data: notifs });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const markAsRead = async (req, res) => {
  try {
    await db.execute('UPDATE notifications SET is_read=1 WHERE id=? AND user_id=?',
      [req.params.notifId, req.user.id]);
    return res.status(200).json({ success: true });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { getNotifications, markAsRead };
