const express = require('express');
const router = express.Router();
const mockDataService = require('../services/mockData');

// Using mock data for MVP (imdbapi.dev has rate limits)
// To switch to imdbapi.dev, uncomment the lines below

// Get trending content
router.get('/trending', async (req, res) => {
  try {
    // TODO: Switch to imdbService when API is stable
    // const data = await imdbService.getPopular();
    // return res.json(data);
    
    // Using mock data for MVP
    return res.json(mockDataService.getTrending());
  } catch (error) {
    res.json(mockDataService.getTrending());
  }
});

// Get popular movies
router.get('/movies/popular', async (req, res) => {
  try {
    return res.json(mockDataService.getPopularMovies());
  } catch (error) {
    res.json(mockDataService.getPopularMovies());
  }
});

// Get popular TV shows
router.get('/tv/popular', async (req, res) => {
  try {
    return res.json(mockDataService.getPopularTVShows());
  } catch (error) {
    res.json(mockDataService.getPopularTVShows());
  }
});

// Search
router.get('/search', async (req, res) => {
  try {
    const { q, page = 1 } = req.query;
    if (!q) {
      return res.status(400).json({ error: 'Query required' });
    }
    
    // TODO: Switch to imdbService.search(q) when API is stable
    return res.json(mockDataService.search(q));
  } catch (error) {
    res.json(mockDataService.search(q));
  }
});

// Get genres
router.get('/genres', async (req, res) => {
  res.json({ genres: [
    { id: 28, name: 'Ação' },
    { id: 12, name: 'Aventura' },
    { id: 16, name: 'Animação' },
    { id: 35, name: 'Comédia' },
    { id: 80, name: 'Crime' },
    { id: 18, name: 'Drama' },
    { id: 27, name: 'Terror' },
    { id: 878, name: 'Ficção Científica' },
    { id: 10749, name: 'Romance' },
  ]});
});

module.exports = router;
