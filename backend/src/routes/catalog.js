const express = require('express');
const router = express.Router();
const tmdbService = require('../services/tmdbService');
const mockDataService = require('../services/mockData');

const USE_MOCK = !process.env.TMDB_API_KEY;

// Get trending content
router.get('/trending', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json(mockDataService.getTrending());
    }
    const { timeWindow = 'week' } = req.query;
    const data = await tmdbService.getTrending(timeWindow);
    res.json(data);
  } catch (error) {
    // Fallback to mock on error
    res.json(mockDataService.getTrending());
  }
});

// Get popular movies
router.get('/movies/popular', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json(mockDataService.getPopularMovies());
    }
    const { page = 1 } = req.query;
    const data = await tmdbService.getPopularMovies(page);
    res.json(data);
  } catch (error) {
    res.json(mockDataService.getPopularMovies());
  }
});

// Get popular TV shows
router.get('/tv/popular', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json(mockDataService.getPopularTVShows());
    }
    const { page = 1 } = req.query;
    const data = await tmdbService.getPopularTVShows(page);
    res.json(data);
  } catch (error) {
    res.json(mockDataService.getPopularTVShows());
  }
});

// Get movie details
router.get('/movie/:id', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json({ error: 'Not implemented in mock' });
    }
    const data = await tmdbService.getMovieDetails(req.params.id);
    res.json(data);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get TV show details
router.get('/tv/:id', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json({ error: 'Not implemented in mock' });
    }
    const data = await tmdbService.getTVShowDetails(req.params.id);
    res.json(data);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Search
router.get('/search', async (req, res) => {
  try {
    const { q, page = 1 } = req.query;
    if (!q) {
      return res.status(400).json({ error: 'Query required' });
    }
    if (USE_MOCK) {
      return res.json(mockDataService.search(q));
    }
    const data = await tmdbService.search(q, page);
    res.json(data);
  } catch (error) {
    res.json(mockDataService.search(q));
  }
});

// Get genres
router.get('/genres', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json({ genres: [
        { id: 28, name: 'Ação' },
        { id: 12, name: 'Aventura' },
        { id: 16, name: 'Animação' },
        { id: 35, name: 'Comédia' },
        { id: 80, name: 'Crime' },
        { id: 99, name: 'Documentário' },
        { id: 18, name: 'Drama' },
        { id: 10751, name: 'Família' },
        { id: 14, name: 'Fantasia' },
        { id: 36, name: 'História' },
        { id: 27, name: 'Terror' },
        { id: 10402, name: 'Música' },
        { id: 9648, name: 'Mistério' },
        { id: 10749, name: 'Romance' },
        { id: 878, name: 'Ficção Científica' },
        { id: 10770, name: 'Cinema TV' },
        { id: 53, name: 'Thriller' },
        { id: 10752, name: 'Guerra' },
        { id: 37, name: 'Western' },
      ]});
    }
    const data = await tmdbService.getGenres();
    res.json(data);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get movies by genre
router.get('/genre/:genreId', async (req, res) => {
  try {
    if (USE_MOCK) {
      return res.json(mockDataService.getPopularMovies());
    }
    const { page = 1 } = req.query;
    const data = await tmdbService.getMoviesByGenre(req.params.genreId, page);
    res.json(data);
  } catch (error) {
    res.json(mockDataService.getPopularMovies());
  }
});

module.exports = router;
