// controllers/auth.controller.js
const bcrypt = require('bcryptjs');
const jwt    = require('jsonwebtoken');
const db     = require('../config/database');
require('dotenv').config();

// API 1 — Đăng ký
const signUp = async (req, res) => {
  try {
    const { email, password, full_name, role } = req.body;
    if (!email || !password || !full_name)
      return res.status(400).json({ success: false, message: 'Điền đủ thông tin' });

    const [exist] = await db.execute('SELECT id FROM users WHERE email=?', [email]);
    if (exist.length > 0)
      return res.status(409).json({ success: false, message: 'Email đã được đăng ký' });

    const hashed = await bcrypt.hash(password, 12);
    const [result] = await db.execute(
      'INSERT INTO users (email,password,full_name,role) VALUES (?,?,?,?)',
      [email, hashed, full_name, role || 'traveler']
    );

    const userId = result.insertId;
    const [users] = await db.execute('SELECT * FROM users WHERE id=?', [userId]);
    const user  = users[0];
    const token = jwt.sign({ id: user.id, email: user.email, role: user.role },
      process.env.JWT_SECRET, { expiresIn: process.env.JWT_EXPIRES });

    return res.status(201).json({
      success: true, message: 'Đăng ký thành công',
      data: { token, user: { id: user.id, email: user.email, full_name: user.full_name, role: user.role } }
    });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

// API 2 — Đăng nhập
const signIn = async (req, res) => {
  try {
    const { email, password } = req.body;
    if (!email || !password)
      return res.status(400).json({ success: false, message: 'Nhập email và mật khẩu' });

    const [users] = await db.execute('SELECT * FROM users WHERE email=?', [email]);
    if (users.length === 0)
      return res.status(404).json({ success: false, message: 'Tài khoản không tồn tại' });

    const user    = users[0];
    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch)
      return res.status(401).json({ success: false, message: 'Sai mật khẩu' });

    const token = jwt.sign({ id: user.id, email: user.email, role: user.role },
      process.env.JWT_SECRET, { expiresIn: process.env.JWT_EXPIRES });

    return res.status(200).json({
      success: true, message: 'Đăng nhập thành công',
      data: { token, user: { id: user.id, email: user.email, full_name: user.full_name, role: user.role, avatar_url: user.avatar_url } }
    });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { signUp, signIn };
