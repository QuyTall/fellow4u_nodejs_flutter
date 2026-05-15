// controllers/user.controller.js
const db = require('../config/database');

// API — Lấy profile
const getProfile = async (req, res) => {
  try {
    const [users] = await db.execute(
      'SELECT id, email, full_name, role, avatar_url FROM users WHERE id = ?',
      [req.user.id]
    );
    if (users.length === 0)
      return res.status(404).json({ success: false, message: 'Không tìm thấy user' });

    return res.status(200).json({ success: true, data: users[0] });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

// API 3 — Cập nhật profile
const updateProfile = async (req, res) => {
  try {
    const { full_name, avatar_url } = req.body;

    // ✅ Fix: chỉ update field nào được gửi lên
    // Không update avatar_url nếu không có trong request
    if (avatar_url !== undefined) {
      // Cập nhật cả tên và avatar
      await db.execute(
        'UPDATE users SET full_name = ?, avatar_url = ? WHERE id = ?',
        [full_name, avatar_url, req.user.id]
      );
    } else {
      // Chỉ cập nhật tên
      await db.execute(
        'UPDATE users SET full_name = ? WHERE id = ?',
        [full_name, req.user.id]
      );
    }

    // Lấy data mới nhất trả về
    const [users] = await db.execute(
      'SELECT id, email, full_name, role, avatar_url FROM users WHERE id = ?',
      [req.user.id]
    );

    return res.status(200).json({ success: true, data: users[0] });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { getProfile, updateProfile };