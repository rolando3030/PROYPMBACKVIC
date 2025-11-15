# data/filters_data.rb
module FiltersData
  MORE_FILTERS = {
    genres: {
      'Acción'     => true,
      'Animación'  => false,
      'Anime'      => false,
      'Biografía'  => false,
      'Comedia'    => false,
      'Concierto'  => false,
      'Drama'      => false,
      'Familiar'   => false,
      'Romance'    => false
    },
    languages: {
      'Español'     => true,
      'Inglés'      => false,
      'Subtitulado' => false
    },
    formats: {
      '2D'      => true,
      '3D'      => false,
      'ScreenX' => false,
      'Xtreme'  => false,
      'VIP'     => false
    },
    ratings: {
      'APT' => true,
      '+14' => false,
      '+18' => false
    }
  }
end
