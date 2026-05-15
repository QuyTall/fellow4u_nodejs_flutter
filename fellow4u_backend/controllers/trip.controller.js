// controllers/trip.controller.js
const db = require('../config/database');

// Helper parse JSON an toàn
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

// API 4 — Tạo trip
const createTrip = async (req, res) => {
  try {
    const { city, trip_date, time_from, time_to, num_travelers, fee, languages, attractions } = req.body;
    
    const langJson = JSON.stringify(Array.isArray(languages) ? languages : safeParse(languages));
    const attrJson = JSON.stringify(Array.isArray(attractions) ? attractions : safeParse(attractions));

    const [result] = await db.execute(
      `INSERT INTO trips (traveler_id,city,trip_date,time_from,time_to,num_travelers,fee,languages,attractions,status)
       VALUES (?,?,?,?,?,?,?,?,?,'pending')`,
      [req.user.id, city, trip_date, time_from||'', time_to||'', 
       num_travelers||1, fee||0, langJson, attrJson]
    );
    await db.execute(
      `INSERT INTO notifications (user_id,type,message) VALUES (?,?,?)`,
      [req.user.id, 'trip_created', 
       `Your trip to ${city} has been created! Waiting for guide offers.`]
    );
    return res.status(201).json({ 
      success: true, 
      message: 'Tạo trip thành công', 
      data: { id: result.insertId } 
    });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

// API 5 — Lấy trips
const getMyTrips = async (req, res) => {
  try {
    const [trips] = await db.execute(
      'SELECT * FROM trips WHERE traveler_id=? ORDER BY created_at DESC',
      [req.user.id]
    );
    const parsed = trips.map(t => ({
      ...t,
      languages:   safeParse(t.languages),
      attractions: safeParse(t.attractions),
    }));
    return res.status(200).json({ success: true, data: parsed });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const getTripById = async (req, res) => {
  try {
    const [trips] = await db.execute(
      'SELECT * FROM trips WHERE id=?', [req.params.tripId]);
    if (trips.length === 0) 
      return res.status(404).json({ success: false, message: 'Không tìm thấy' });
    const t = trips[0];
    return res.status(200).json({ success: true, data: {
      ...t,
      languages:   safeParse(t.languages),
      attractions: safeParse(t.attractions),
    }});
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const updateTrip = async (req, res) => {
  try {
    const { status, guide_id } = req.body;
    await db.execute(
      'UPDATE trips SET status=?, guide_id=? WHERE id=? AND traveler_id=?',
      [status, guide_id||null, req.params.tripId, req.user.id]);
    return res.status(200).json({ success: true, message: 'Cập nhật thành công' });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

const deleteTrip = async (req, res) => {
  try {
    await db.execute(
      'DELETE FROM trips WHERE id=? AND traveler_id=?',
      [req.params.tripId, req.user.id]);
    return res.status(200).json({ success: true, message: 'Xóa thành công' });
  } catch (e) {
    return res.status(500).json({ success: false, message: e.message });
  }
};

module.exports = { createTrip, getMyTrips, getTripById, updateTrip, deleteTrip };