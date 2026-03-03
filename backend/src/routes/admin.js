const express = require('express');
const router = express.Router();

// Admin: Add M3U list
router.post('/m3u', async (req, res) => {
  const { url, name } = req.body;
  // TODO: Implement save to database
  res.json({ success: true, url, name });
});

// Admin: Get all M3U lists
router.get('/m3u', (req, res) => {
  // TODO: Implement
  res.json([]);
});

module.exports = router;
