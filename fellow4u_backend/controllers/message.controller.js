// controllers/message.controller.js — API 9
const db = require('../config/database');

const sendMessage = async (req, res) => {
  try {
    const { receiver_id, content, trip_id } = req.body;
    await db.execute(
      'INSERT INTO messages (sender_id,receiver_id,content,trip_id) VALUES (?,?,?,?)',
      [req.user.id, receiver_id, content, trip_id||null]
    );
    return res.status(201).json({ success: true, message: 'Gửi thành công' });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const getMessages = async (req, res) => {
  try {
    const { otherId } = req.params;
    const [msgs] = await db.execute(
      `SELECT * FROM messages WHERE (sender_id=? AND receiver_id=?) OR (sender_id=? AND receiver_id=?)
       ORDER BY sent_at ASC`,
      [req.user.id, otherId, otherId, req.user.id]
    );
    await db.execute('UPDATE messages SET is_read=1 WHERE receiver_id=? AND sender_id=?', [req.user.id, otherId]);
    return res.status(200).json({ success: true, data: msgs });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { sendMessage, getMessages };
