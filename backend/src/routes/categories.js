const express = require('express');
const router = express.Router();

// Get all categories
router.get('/', (req, res) => {
  res.json([
    { id: 1, name: 'Filmes', slug: 'filmes', icon: 'movie' },
    { id: 2, name: 'Séries', slug: 'series', icon: 'tv' },
    { id: 3, name: 'Animes', slug: 'animes', icon: 'animation' },
    { id: 4, name: 'Novelas', slug: 'novelas', icon: 'drama' },
    { id: 5, name: 'TV Ao Vivo', slug: 'live', icon: 'live_tv' },
  ]);
});

// Get streams by category
router.get('/:slug', (req, res) => {
  // TODO: Implement with database
  res.json({ category: req.params.slug, streams: [] });
});

module.exports = router;
