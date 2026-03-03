const express = require('express');
const router = express.Router();
const streamService = require('../services/streamService');

// Get all streams
router.get('/', async (req, res) => {
  try {
    const streams = await streamService.getAllStreams();
    res.json(streams);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get stream by ID
router.get('/:id', async (req, res) => {
  try {
    const stream = await streamService.getStreamById(req.params.id);
    if (!stream) {
      return res.status(404).json({ error: 'Stream not found' });
    }
    res.json(stream);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Parse m3u URL
router.post('/parse', async (req, res) => {
  try {
    const { url } = req.body;
    const streams = await streamService.parseM3U(url);
    res.json(streams);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

module.exports = router;
