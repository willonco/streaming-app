const axios = require('axios');

const TMDB_API_KEY = process.env.TMDB_API_KEY;
const TMDB_BASE_URL = 'https://api.themoviedb.org/3';

/**
 * TMDB Service - Catálogo de filmes e séries
 */
class TMDBService {
  
  /**
   * Get popular movies
   */
  async getPopularMovies(page = 1) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/movie/popular`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR',
          page
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get popular TV shows
   */
  async getPopularTVShows(page = 1) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/tv/popular`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR',
          page
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Search movies and TV shows
   */
  async search(query, page = 1) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/search/multi`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR',
          query,
          page
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get movie details
   */
  async getMovieDetails(id) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/movie/${id}`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR'
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get TV show details
   */
  async getTVShowDetails(id) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/tv/${id}`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR'
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get genres
   */
  async getGenres() {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/genre/movie/list`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR'
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get movies by genre
   */
  async getMoviesByGenre(genreId, page = 1) {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/discover/movie`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR',
          with_genres: genreId,
          page
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
  
  /**
   * Get trending content
   */
  async getTrending(timeWindow = 'week') {
    try {
      const response = await axios.get(`${TMDB_BASE_URL}/trending/all/${timeWindow}`, {
        params: {
          api_key: TMDB_API_KEY,
          language: 'pt-BR'
        }
      });
      return response.data;
    } catch (error) {
      throw new Error(`TMDB error: ${error.message}`);
    }
  }
}

module.exports = new TMDBService();
