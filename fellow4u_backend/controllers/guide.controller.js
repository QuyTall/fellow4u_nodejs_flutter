// controllers/guide.controller.js
const db = require('../config/database');

const safeParse = (val) => {
  if (!val) return [];
  if (Array.isArray(val)) return val;
  try {
    const r = JSON.parse(val);
    return Array.isArray(r) ? r : [r];
  } catch {
    return String(val).split(',').map(s => s.trim()).filter(Boolean);
  }
};

const getGuides = async (req, res) => {
  try {
    const { city } = req.query;
    let sql = `SELECT u.id, u.full_name, u.avatar_url, g.bio, g.languages,
                      g.fee_per_hour, g.avg_rating, g.review_count, g.location
               FROM users u 
               JOIN guide_profiles g ON u.id = g.user_id 
               WHERE u.role = 'guide'`;
    const params = [];
    if (city) { 
      sql += ' AND g.location LIKE ?'; 
      params.push(`%${city}%`); 
    }
    sql += ' ORDER BY g.avg_rating DESC';
    
    const [guides] = await db.execute(sql, params);
    const parsed = guides.map(g => ({ 
      ...g, 
      languages: safeParse(g.languages) 
    }));
    return res.status(200).json({ success: true, data: parsed });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const getGuideById = async (req, res) => {
  try {
    const [rows] = await db.execute(
      `SELECT u.id, u.full_name, u.avatar_url, g.* 
       FROM users u JOIN guide_profiles g ON u.id = g.user_id 
       WHERE u.id = ?`,
      [req.params.guideId]
    );
    if (rows.length === 0) 
      return res.status(404).json({ success: false, message: 'Không tìm thấy' });
    const g = rows[0];
    return res.status(200).json({ 
      success: true, 
      data: { ...g, languages: safeParse(g.languages) } 
    });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { getGuides, getGuideById };