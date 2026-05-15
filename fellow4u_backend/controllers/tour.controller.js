// controllers/tour.controller.js
const db = require('../config/database');

const getTours = async (req, res) => {
  try {
    const [tours] = await db.execute(
      `SELECT t.*, u.full_name as provider_name FROM tours t
       JOIN users u ON t.provider_id=u.id WHERE t.status='active'
       ORDER BY t.avg_rating DESC`
    );
    return res.status(200).json({ success: true, data: tours });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { getTours };
