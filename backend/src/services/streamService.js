const axios = require('axios');

/**
 * Stream Service - Parser m3u e gestão de streams
 */
class StreamService {
  
  /**
   * Parse M3U/M3U8 URL para extrair canais
   */
  async parseM3U(url) {
    try {
      const response = await axios.get(url, {
        headers: { 'User-Agent': 'Mozilla/5.0' }
      });
      
      const lines = response.data.split('\n');
      const streams = [];
      let currentStream = null;
      
      for (let i = 0; i < lines.length; i++) {
        const line = lines[i].trim();
        
        if (line.startsWith('#EXTINF:')) {
          // Parse info line
          const info = line.replace('#EXTINF:', '');
          const parts = info.split(',');
          
          const attributes = {};
          parts[0].split(' ').forEach(attr => {
            const [key, value] = attr.split('=');
            if (key && value) {
              attributes[key.replace(/-/g, '_')] = value.replace(/"/g, '');
            }
          });
          
          currentStream = {
            title: parts[1] || 'Unknown',
            attributes,
            logo: attributes.tvg_logo || null,
            group: attributes.group_title || null,
          };
        } else if (line && !line.startsWith('#') && currentStream) {
          // This is the URL
          currentStream.url = line;
          streams.push(currentStream);
          currentStream = null;
        }
      }
      
      return streams;
    } catch (error) {
      throw new Error(`Failed to parse M3U: ${error.message}`);
    }
  }
  
  /**
   * Get all streams from database (mock for now)
   */
  async getAllStreams() {
    // TODO: Implement with PostgreSQL
    return [
      { id: 1, title: 'Filme 1', category: 'filmes', url: 'http://example.com/stream1', thumbnail: null },
      { id: 2, title: 'Série 1', category: 'series', url: 'http://example.com/stream2', thumbnail: null },
    ];
  }
  
  /**
   * Get stream by ID
   */
  async getStreamById(id) {
    // TODO: Implement with PostgreSQL
    const streams = await this.getAllStreams();
    return streams.find(s => s.id === parseInt(id));
  }
}

module.exports = new StreamService();
