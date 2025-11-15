# data/movies_data.rb
module MoviesData
  CARTELERA = [
    {
      id: 1,
      title: 'AVENGERS ENDGAME',
      image_path: 'assets/images/Avengers.jpg',
      estreno: true,
      synopsis: 'Los Vengadores restantes se unen para revertir el chasquido de Thanos y restaurar el universo.'
    },
    {
      id: 2,
      title: 'TRANSFORMERS',
      image_path: 'assets/images/Transformers.jpg',
      estreno: true,
      synopsis: 'La batalla por la Tierra continúa con nuevos aliados y amenazas inesperadas.'
    },
    {
      id: 3,
      title: '¿Y DÓNDE ESTÁN LAS RUBIAS?',
      image_path: 'assets/images/Rubias.jpg',
      estreno: false,
      synopsis: 'Dos agentes se infiltran como millonarias para resolver un secuestro en una comedia de enredos.'
    },
    {
      id: 4,
      title: 'NORBIT',
      image_path: 'assets/images/Norbit.jpg',
      estreno: false,
      synopsis: 'Norbit intenta rehacer su vida y recuperar un viejo amor entre situaciones absurdas.'
    }
  ]

  PROXIMOS = [
    {
      id: 1,
      title: 'NOGAME',
      image_path: 'assets/images/Nogame.jpg',
      estreno: true,
      synopsis: 'Próximo estreno misterioso con altas dosis de acción.'
    },
    {
      id: 2,
      title: 'F1',
      image_path: 'assets/images/F1.jpg',
      estreno: false,
      synopsis: 'Velocidad, circuitos icónicos y rivalidades históricas.'
    },
    {
      id: 3,
      title: 'MISIÓN IMPOSIBLE 8',
      image_path: 'assets/images/MI8.jpg',
      estreno: false,
      synopsis: 'Ethan Hunt regresa para su misión más peligrosa.'
    },
    {
      id: 4,
      title: 'LOS 4 FANTÁSTICOS',
      image_path: 'assets/images/Fantasticos.jpg',
      estreno: false,
      synopsis: 'El equipo se enfrenta a una nueva amenaza cósmica.'
    }
  ]
end
