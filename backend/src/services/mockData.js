/**
 * Mock Data Service - Para testes sem TMDB API
 */

const MOCK_MOVIES = [
  {
    id: 1,
    title: 'Vingadores: Ultimato',
    overview: 'Após os eventos devastadores de Guerra Infinita, o universo está em ruínas. Com a ajuda dos restantes героїв, os Vingadores reúnem-se mais uma vez para reverter as ações de Thanos e restaurar o equilíbrio.',
    poster_path: null,
    backdrop_path: null,
    vote_average: 8.4,
    media_type: 'movie',
    release_date: '2019-04-24',
  },
  {
    id: 2,
    title: 'Spider-Man: No Way Home',
    overview: 'Com a identidade do Homem-Aranha revelada, Peter pede ajuda ao Doutor Estranho. Quando um feitiço sai errado, inimigos perigosos de outras dimensões começam a aparecer.',
    poster_path: null,
    backdrop_path: null,
    vote_average: 8.1,
    media_type: 'movie',
    release_date: '2021-12-15',
  },
  {
    id: 3,
    title: 'The Batman',
    overview: 'Quando um assassino sádico Targets comConnections para a elite de Gotham City, Batman precisa investigar o submundo da cidade eoler os segredos de sua família.',
    poster_path: null,
    backdrop_path: null,
    vote_average: 7.8,
    media_type: 'movie',
    release_date: '2022-03-01',
  },
];

const MOCK_TV_SHOWS = [
  {
    id: 4,
    title: 'Breaking Bad',
    overview: 'Um professor de química Diagnóstico com cáncer de pulmón começa a fabricar metanfetamina para asegurar o futuro financeiro de sua família.',
    poster_path: null,
    backdrop_path: null,
    vote_average: 9.5,
    media_type: 'tv',
    release_date: '2008-01-20',
  },
  {
    id: 5,
    title: 'Stranger Things',
    overview: 'Quando um menino desaparece, uma pequena cidade desvenda um mistério envolvendo experimentos secretos, forças sobrenaturais e uma strange menina.',
    poster_path: null,
    backdrop_path: null,
    vote_average: 8.7,
    media_type: 'tv',
    release_date: '2016-07-15',
  },
];

class MockDataService {
  getTrending() {
    return { results: [...MOCK_MOVIES, ...MOCK_TV_SHOWS], page: 1, total_pages: 1 };
  }
  
  getPopularMovies() {
    return { results: MOCK_MOVIES, page: 1, total_pages: 1 };
  }
  
  getPopularTVShows() {
    return { results: MOCK_TV_SHOWS, page: 1, total_pages: 1 };
  }
  
  search(query) {
    const all = [...MOCK_MOVIES, ...MOCK_TV_SHOWS];
    const results = all.filter(item => 
      item.title.toLowerCase().includes(query.toLowerCase())
    );
    return { results, page: 1, total_pages: 1 };
  }
}

module.exports = new MockDataService();
