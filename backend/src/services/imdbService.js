const axios = require('axios');

const IMDB_API_BASE = 'https://imdbapi.dev';

/**
 * IMDB Service - Alternative to TMDB (no API key needed)
 */
class IMDBService {
  
  /**
   * Search for movies/shows
   */
  async search(query) {
    try {
      const response = await axios.get(`${IMDB_API_BASE}/`, {
        params: { title: query }
      });
      return response.data;
    } catch (error) {
      throw new Error(`IMDB API error: ${error.message}`);
    }
  }
  
  /**
   * Get movie/show by ID
   */
  async getById(imdbId) {
    try {
      const response = await axios.get(`${IMDB_API_BASE}/`, {
        params: { id: imdbId }
      });
      return response.data;
    } catch (error) {
      throw new Error(`IMDB API error: ${error.message}`);
    }
  }
  
  /**
   * Get top rated movies
   */
  async getTopRated() {
    try {
      const response = await axios.get(`${IMDB_API_BASE}/`, {
        params: { type: 'top_250', sort: 'ascending' }
      });
      return response.data;
    } catch (error) {
      throw new Error(`IMDB API error: ${error.message}`);
    }
  }
  
  /**
   * Get popular movies
   */
  async getPopular() {
    try {
      const response = await axios.get(`${IMDB_API_BASE}/`, {
        params: { type: 'popular' }
      });
      return response.data;
    } catch (error) {
      throw new Error(`IMDB API error: ${error.message}`);
    }
  }
}

module.exports = new IMDBService();
