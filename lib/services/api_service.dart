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
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '2',
          questionText: 'Which planet is known as the Red Planet?',
          options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
          correctAnswer: 'Mars',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Space']),
      Question(
          id: '3',
          questionText: 'In which year did the Titanic sink?',
          options: ['1910', '1912', '1914', '1916'],
          correctAnswer: '1912',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History']),
      Question(
          id: '4',
          questionText: 'What is the chemical symbol for water?',
          options: ['H2O', 'O2', 'CO2', 'NaCl'],
          correctAnswer: 'H2O',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '5',
          questionText: 'Who wrote "Romeo and Juliet"?',
          options: [
            'William Shakespeare',
            'Mark Twain',
            'Jane Austen',
            'Charles Dickens'
          ],
          correctAnswer: 'William Shakespeare',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Literature', 'History']),
      Question(
          id: '6',
          questionText: 'What is the largest ocean on Earth?',
          options: [
            'Atlantic Ocean',
            'Indian Ocean',
            'Arctic Ocean',
            'Pacific Ocean'
          ],
          correctAnswer: 'Pacific Ocean',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'Science']),
      Question(
          id: '7',
          questionText: 'What is the square root of 64?',
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Math']),
      Question(
          id: '8',
          questionText: 'Which element has the atomic number 1?',
          options: ['Helium', 'Hydrogen', 'Oxygen', 'Carbon'],
          correctAnswer: 'Hydrogen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '9',
          questionText: 'Who painted the Mona Lisa?',
          options: [
            'Leonardo da Vinci',
            'Vincent van Gogh',
            'Pablo Picasso',
            'Claude Monet'
          ],
          correctAnswer: 'Leonardo da Vinci',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Art', 'History']),
      Question(
          id: '10',
          questionText: 'Which country is home to the kangaroo?',
          options: ['India', 'Australia', 'Brazil', 'Canada'],
          correctAnswer: 'Australia',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'General Knowledge']),
      Question(
          id: '11',
          questionText: 'Which gas do plants absorb from the atmosphere?',
          options: ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Helium'],
          correctAnswer: 'Carbon Dioxide',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Biology']),
      Question(
          id: '12',
          questionText: 'In what year did World War II end?',
          options: ['1945', '1939', '1918', '1950'],
          correctAnswer: '1945',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History']),
      Question(
          id: '13',
          questionText: 'What is the hardest natural substance on Earth?',
          options: ['Gold', 'Iron', 'Diamond', 'Quartz'],
          correctAnswer: 'Diamond',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Geology']),
      Question(
          id: '14',
          questionText: 'Who developed the theory of relativity?',
          options: [
            'Isaac Newton',
            'Albert Einstein',
            'Galileo Galilei',
            'Nikola Tesla'
          ],
          correctAnswer: 'Albert Einstein',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Physics']),
      Question(
          id: '15',
          questionText: 'What is the smallest prime number?',
          options: ['0', '1', '2', '3'],
          correctAnswer: '2',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Math']),
      Question(
          id: '16',
          questionText: 'Which continent is known as the "Dark Continent"?',
          options: ['Asia', 'Africa', 'Australia', 'Europe'],
          correctAnswer: 'Africa',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'History']),
      Question(
          id: '17',
          questionText:
              'What is the boiling point of water at sea level in Celsius?',
          options: ['90°C', '95°C', '100°C', '105°C'],
          correctAnswer: '100°C',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '18',
          questionText: 'Who is the author of "The Hobbit"?',
          options: [
            'J.R.R. Tolkien',
            'C.S. Lewis',
            'George R.R. Martin',
            'J.K. Rowling'
          ],
          correctAnswer: 'J.R.R. Tolkien',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Literature', 'Fantasy']),
      Question(
          id: '19',
          questionText: 'What is the currency of Japan?',
          options: ['Yuan', 'Won', 'Yen', 'Dollar'],
          correctAnswer: 'Yen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['General Knowledge', 'Geography']),
      Question(
          id: '20',
          questionText:
              'How many players are there in a soccer team on the field?',
          options: ['9', '10', '11', '12'],
          correctAnswer: '11',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Sports']),
      Question(
          id: '21',
          questionText: 'What is the capital of Canada?',
          options: ['Toronto', 'Ottawa', 'Vancouver', 'Montreal'],
          correctAnswer: 'Ottawa',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'General Knowledge']),
      Question(
          id: '22',
          questionText: 'What is the chemical symbol for gold?',
          options: ['Ag', 'Au', 'Gd', 'Pb'],
          correctAnswer: 'Au',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '23',
          questionText: 'Who painted the "Mona Lisa"?',
          options: [
            'Vincent van Gogh',
            'Leonardo da Vinci',
            'Pablo Picasso',
            'Claude Monet'
          ],
          correctAnswer: 'Leonardo da Vinci',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Art', 'History']),
      Question(
          id: '24',
          questionText: 'Which planet is known as the Red Planet?',
          options: ['Earth', 'Venus', 'Mars', 'Jupiter'],
          correctAnswer: 'Mars',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Astronomy']),
      Question(
          id: '25',
          questionText: 'Which language has the most native speakers?',
          options: ['English', 'Mandarin Chinese', 'Spanish', 'Hindi'],
          correctAnswer: 'Mandarin Chinese',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Linguistics', 'General Knowledge']),
      Question(
          id: '26',
          questionText: 'Who was the first person to step on the Moon?',
          options: [
            'Buzz Aldrin',
            'Yuri Gagarin',
            'Michael Collins',
            'Neil Armstrong'
          ],
          correctAnswer: 'Neil Armstrong',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History', 'Space']),
      Question(
          id: '27',
          questionText: 'What is the main ingredient in guacamole?',
          options: ['Tomato', 'Avocado', 'Onion', 'Lime'],
          correctAnswer: 'Avocado',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Food', 'Culture']),
      Question(
          id: '28',
          questionText: 'How many bones are there in the adult human body?',
          options: ['206', '210', '201', '198'],
          correctAnswer: '206',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Biology', 'Science']),
      Question(
          id: '29',
          questionText: 'Which ocean is the largest on Earth?',
          options: [
            'Atlantic Ocean',
            'Indian Ocean',
            'Pacific Ocean',
            'Arctic Ocean'
          ],
          correctAnswer: 'Pacific Ocean',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'Earth Science']),
      Question(
          id: '30',
          questionText: 'What is the square root of 64?',
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Math']),
      Question(
          id: '31',
          questionText: 'Which gas do plants primarily use for photosynthesis?',
          options: ['Oxygen', 'Carbon Dioxide', 'Nitrogen', 'Hydrogen'],
          correctAnswer: 'Carbon Dioxide',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Biology', 'Science']),
      Question(
          id: '32',
          questionText: 'Who is the founder of Microsoft?',
          options: ['Steve Jobs', 'Elon Musk', 'Bill Gates', 'Mark Zuckerberg'],
          correctAnswer: 'Bill Gates',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Technology', 'Business']),
      Question(
          id: '33',
          questionText: 'What is the currency of Japan?',
          options: ['Yuan', 'Won', 'Yen', 'Ringgit'],
          correctAnswer: 'Yen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Economy', 'Geography']),
      Question(
          id: '34',
          questionText: 'Which continent is known as the "Dark Continent"?',
          options: ['Asia', 'Africa', 'South America', 'Australia'],
          correctAnswer: 'Africa',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'History']),
      Question(
          id: '35',
          questionText: 'In computing, what does "CPU" stand for?',
          options: [
            'Central Processing Unit',
            'Computer Power Unit',
            'Control Processing Unit',
            'Central Power Unit'
          ],
          correctAnswer: 'Central Processing Unit',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Technology', 'Computing']),
      Question(
          id: '36',
          questionText:
              'Which famous scientist developed the theory of relativity?',
          options: [
            'Isaac Newton',
            'Albert Einstein',
            'Marie Curie',
            'Galileo Galilei'
          ],
          correctAnswer: 'Albert Einstein',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Physics']),
      Question(
          id: '37',
          questionText: 'What is the tallest mountain in the world?',
          options: ['K2', 'Kangchenjunga', 'Mount Everest', 'Makalu'],
          correctAnswer: 'Mount Everest',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'Nature']),
      Question(
          id: '38',
          questionText: 'In which year did World War II end?',
          options: ['1944', '1945', '1946', '1947'],
          correctAnswer: '1945',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History', 'World Wars']),
      Question(
          id: '39',
          questionText: 'Which part of the cell contains genetic material?',
          options: ['Mitochondria', 'Nucleus', 'Ribosome', 'Golgi Apparatus'],
          correctAnswer: 'Nucleus',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Biology', 'Science']),
      Question(
          id: '40',
          questionText: 'What is the smallest prime number?',
          options: ['0', '1', '2', '3'],
          correctAnswer: '2',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Math']),
      Question(
          id: '41',
          questionText: 'Which planet is known as the "Morning Star"?',
          options: ['Mars', 'Venus', 'Jupiter', 'Saturn'],
          correctAnswer: 'Venus',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Astronomy', 'Science']),
      Question(
          id: '42',
          questionText: 'Who painted the Mona Lisa?',
          options: [
            'Vincent van Gogh',
            'Leonardo da Vinci',
            'Pablo Picasso',
            'Claude Monet'
          ],
          correctAnswer: 'Leonardo da Vinci',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Art', 'History']),
      Question(
          id: '43',
          questionText: 'Which organ in the human body pumps blood?',
          options: ['Brain', 'Heart', 'Liver', 'Lungs'],
          correctAnswer: 'Heart',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Biology', 'Health']),
      Question(
          id: '44',
          questionText:
              'Which country gifted the Statue of Liberty to the United States?',
          options: ['France', 'United Kingdom', 'Germany', 'Spain'],
          correctAnswer: 'France',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History', 'Geography']),
      Question(
          id: '45',
          questionText: 'Which element has the chemical symbol "O"?',
          options: ['Osmium', 'Oxygen', 'Oxide', 'Oganesson'],
          correctAnswer: 'Oxygen',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Chemistry', 'Science']),
      Question(
          id: '46',
          questionText: 'What is the square root of 64?',
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Math']),
      Question(
          id: '47',
          questionText: 'What is the capital city of Italy?',
          options: ['Milan', 'Venice', 'Florence', 'Rome'],
          correctAnswer: 'Rome',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '48',
          questionText:
              'Which famous ship sank in 1912 after hitting an iceberg?',
          options: ['Lusitania', 'Queen Mary', 'Titanic', 'Endeavour'],
          correctAnswer: 'Titanic',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History', 'Maritime']),
      Question(
          id: '49',
          questionText: 'In what unit is electric current measured?',
          options: ['Volts', 'Ohms', 'Watts', 'Amperes'],
          correctAnswer: 'Amperes',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Physics', 'Technology']),
      Question(
          id: '50',
          questionText: 'Which country is known as the Land of the Rising Sun?',
          options: ['China', 'Japan', 'South Korea', 'Thailand'],
          correctAnswer: 'Japan',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography', 'Culture']),
    ];
  }
}
