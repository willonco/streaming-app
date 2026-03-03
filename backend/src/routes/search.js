const express = require('express');
const router = express.Router();

// Search streams
router.get('/', (req, res) => {
  const { q } = req.query;
  // TODO: Implement with database
  res.json({ query: q, results: [] });
});

module.exports = router;
