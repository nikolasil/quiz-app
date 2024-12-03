import '../models/question.dart';

class ApiService {
  // Simulate fetching questions from an API
  Future<List<Question>> fetchQuestions() async {
    // Return a list of dummy questions with an id
    return [
      Question(
          id: '1',
          questionText: 'What is the capital of France?',
          options: ['Paris', 'London', 'Rome', 'Berlin'],
          correctAnswer: 'Paris',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '2',
          questionText: 'Which planet is known as the Red Planet?',
          options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
          correctAnswer: 'Mars',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '3',
          questionText: 'What is the largest ocean on Earth?',
          options: [
            'Atlantic Ocean',
            'Indian Ocean',
            'Arctic Ocean',
            'Pacific Ocean'
          ],
          correctAnswer: 'Pacific Ocean',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '4',
          questionText: 'Who developed the theory of relativity?',
          options: [
            'Isaac Newton',
            'Albert Einstein',
            'Nikola Tesla',
            'Galileo Galilei'
          ],
          correctAnswer: 'Albert Einstein',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '5',
          questionText: 'What is the smallest country in the world?',
          options: ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'],
          correctAnswer: 'Vatican City',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      // New questions (6-25)
      Question(
          id: '6',
          questionText: 'What is the square root of 64?',
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '7',
          questionText: 'Who wrote "Romeo and Juliet"?',
          options: ['Shakespeare', 'Dickens', 'Austen', 'Hemingway'],
          correctAnswer: 'Shakespeare',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '8',
          questionText: 'What is the capital of Japan?',
          options: ['Seoul', 'Tokyo', 'Beijing', 'Kyoto'],
          correctAnswer: 'Tokyo',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '9',
          questionText: 'Which gas do plants absorb from the air?',
          options: ['Oxygen', 'Hydrogen', 'Carbon Dioxide', 'Nitrogen'],
          correctAnswer: 'Carbon Dioxide',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '10',
          questionText: 'Which planet is closest to the sun?',
          options: ['Venus', 'Earth', 'Mercury', 'Mars'],
          correctAnswer: 'Mercury',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '11',
          questionText: 'What is the largest continent?',
          options: ['Africa', 'Asia', 'Europe', 'Australia'],
          correctAnswer: 'Asia',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '12',
          questionText: 'Which animal is known as the "King of the Jungle"?',
          options: ['Tiger', 'Lion', 'Elephant', 'Giraffe'],
          correctAnswer: 'Lion',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '13',
          questionText: 'What is the main ingredient in guacamole?',
          options: ['Tomato', 'Avocado', 'Lemon', 'Cilantro'],
          correctAnswer: 'Avocado',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '14',
          questionText: 'What is the boiling point of water?',
          options: ['90°C', '100°C', '110°C', '120°C'],
          correctAnswer: '100°C',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '15',
          questionText: 'What is the longest river in the world?',
          options: ['Amazon', 'Nile', 'Yangtze', 'Mississippi'],
          correctAnswer: 'Nile',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '16',
          questionText: 'Who painted the Mona Lisa?',
          options: [
            'Vincent van Gogh',
            'Pablo Picasso',
            'Leonardo da Vinci',
            'Claude Monet'
          ],
          correctAnswer: 'Leonardo da Vinci',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '17',
          questionText: 'In which country did the Olympic Games originate?',
          options: ['Italy', 'Greece', 'France', 'United States'],
          correctAnswer: 'Greece',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '18',
          questionText: 'What is the tallest mountain in the world?',
          options: ['Mount Kilimanjaro', 'Mount Everest', 'K2', 'Mount Fuji'],
          correctAnswer: 'Mount Everest',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '19',
          questionText: 'What is the currency of Japan?',
          options: ['Yuan', 'Won', 'Yen', 'Ringgit'],
          correctAnswer: 'Yen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '20',
          questionText: 'Which element has the chemical symbol "O"?',
          options: ['Oxygen', 'Osmium', 'Ozone', 'Opium'],
          correctAnswer: 'Oxygen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '21',
          questionText: 'How many continents are there?',
          options: ['5', '6', '7', '8'],
          correctAnswer: '7',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '22',
          questionText: 'Which country is known as the Land of the Rising Sun?',
          options: ['China', 'South Korea', 'Japan', 'Thailand'],
          correctAnswer: 'Japan',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '23',
          questionText: 'What is the largest country by area?',
          options: ['China', 'United States', 'Canada', 'Russia'],
          correctAnswer: 'Russia',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '24',
          questionText: 'What is the speed of light?',
          options: [
            '299,792 km/s',
            '300,000 km/s',
            '150,000 km/s',
            '1,000,000 km/s'
          ],
          correctAnswer: '299,792 km/s',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
      Question(
          id: '25',
          questionText: 'Which sea is the largest in the world?',
          options: ['Mediterranean Sea', 'Red Sea', 'Caspian Sea', 'Dead Sea'],
          correctAnswer: 'Caspian Sea',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg'),
    ];
  }
}
