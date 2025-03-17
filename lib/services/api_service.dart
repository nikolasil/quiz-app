import '../models/question.dart';

class ApiService {
  Future<List<Question>> fetchQuestions() async {
    return [
      Question(
          id: '1',
          questionText: 'What is the capital of France?',
          options: ['Paris', 'London', 'Rome', 'Berlin'],
          correctAnswer: 'Paris',
          hint: 'It’s also known as the City of Light.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '2',
          questionText: 'Which planet is known as the Red Planet?',
          options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
          correctAnswer: 'Mars',
          hint: 'It’s the fourth planet from the Sun.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Space']),
      Question(
          id: '3',
          questionText: 'In which year did the Titanic sink?',
          options: ['1910', '1912', '1914', '1916'],
          correctAnswer: '1912',
          hint: 'It happened two years before World War I started.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['History']),
      Question(
          id: '4',
          questionText: 'What is the chemical symbol for water?',
          options: ['H2O', 'O2', 'CO2', 'NaCl'],
          correctAnswer: 'H2O',
          hint: 'It contains two hydrogen atoms and one oxygen atom.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '5',
          questionText: 'Who wrote the play "Romeo and Juliet"?',
          options: [
            'William Shakespeare',
            'Charles Dickens',
            'Jane Austen',
            'Mark Twain'
          ],
          correctAnswer: 'William Shakespeare',
          hint: 'He is considered England’s greatest playwright.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Literature']),
      Question(
          id: '6',
          questionText: 'What is the largest mammal in the world?',
          options: ['Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus'],
          correctAnswer: 'Blue Whale',
          hint: 'It lives in the ocean and can grow over 100 feet long.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Animals']),
      Question(
          id: '7',
          questionText: 'What is the smallest prime number?',
          options: ['1', '2', '3', '5'],
          correctAnswer: '2',
          hint: 'It’s the only even prime number.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Mathematics']),
      Question(
          id: '8',
          questionText: 'Which ocean is the largest?',
          options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
          correctAnswer: 'Pacific',
          hint: 'It covers more area than all land masses combined.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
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
          hint: 'He was also an inventor and scientist from the Renaissance.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Art']),
      Question(
          id: '10',
          questionText: 'What is the square root of 64?',
          options: ['6', '7', '8', '9'],
          correctAnswer: '8',
          hint: 'It’s an even number between 6 and 10.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Mathematics']),
      Question(
          id: '11',
          questionText: 'What is the powerhouse of the cell?',
          options: ['Nucleus', 'Mitochondria', 'Ribosome', 'Chloroplast'],
          correctAnswer: 'Mitochondria',
          hint: 'It produces energy (ATP) for the cell.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Biology']),
      Question(
          id: '12',
          questionText: 'Which continent is the Sahara Desert located on?',
          options: ['Asia', 'South America', 'Africa', 'Australia'],
          correctAnswer: 'Africa',
          hint: 'It’s the world’s largest hot desert.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '13',
          questionText: 'Who painted the Mona Lisa?',
          options: [
            'Leonardo da Vinci',
            'Pablo Picasso',
            'Vincent Van Gogh',
            'Claude Monet'
          ],
          correctAnswer: 'Leonardo da Vinci',
          hint: 'He was also an inventor and engineer.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Art']),
      Question(
          id: '14',
          questionText: 'Which metal is liquid at room temperature?',
          options: ['Gold', 'Mercury', 'Iron', 'Aluminum'],
          correctAnswer: 'Mercury',
          hint: 'It’s often found in thermometers.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '15',
          questionText: 'What is the largest ocean on Earth?',
          options: ['Atlantic', 'Indian', 'Pacific', 'Arctic'],
          correctAnswer: 'Pacific',
          hint: 'It covers more area than all the land combined.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '16',
          questionText: 'Which country hosted the 2016 Summer Olympics?',
          options: ['China', 'Brazil', 'UK', 'Japan'],
          correctAnswer: 'Brazil',
          hint: 'It was held in Rio de Janeiro.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Sports']),
      Question(
          id: '17',
          questionText: 'What is the boiling point of water at sea level?',
          options: ['90°C', '95°C', '100°C', '110°C'],
          correctAnswer: '100°C',
          hint: 'It’s the standard in Celsius.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science']),
      Question(
          id: '18',
          questionText: 'Which language is the most spoken worldwide?',
          options: ['English', 'Spanish', 'Mandarin Chinese', 'Hindi'],
          correctAnswer: 'Mandarin Chinese',
          hint: 'It’s spoken by over a billion people.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Language']),
      Question(
          id: '19',
          questionText: 'Who developed the theory of relativity?',
          options: [
            'Isaac Newton',
            'Galileo Galilei',
            'Albert Einstein',
            'Niels Bohr'
          ],
          correctAnswer: 'Albert Einstein',
          hint: 'E=mc².',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Physics']),
      Question(
          id: '20',
          questionText: 'Which instrument has keys, pedals, and strings?',
          options: ['Guitar', 'Piano', 'Violin', 'Flute'],
          correctAnswer: 'Piano',
          hint: 'It’s often used in classical and jazz music.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Music']),
      Question(
          id: '21',
          questionText: 'Which planet has a prominent ring system?',
          options: ['Mars', 'Venus', 'Saturn', 'Uranus'],
          correctAnswer: 'Saturn',
          hint: 'Its rings are visible even with small telescopes.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Space']),
      Question(
          id: '22',
          questionText: 'What is the largest continent on Earth?',
          options: ['Africa', 'Asia', 'Europe', 'Australia'],
          correctAnswer: 'Asia',
          hint: 'It contains countries like China and India.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '23',
          questionText:
              'How many players are there in a soccer team on the field?',
          options: ['9', '10', '11', '12'],
          correctAnswer: '11',
          hint: 'Includes the goalkeeper.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Sports']),
      Question(
          id: '24',
          questionText: 'Which element has the atomic number 1?',
          options: ['Oxygen', 'Helium', 'Hydrogen', 'Carbon'],
          correctAnswer: 'Hydrogen',
          hint: 'It’s the lightest element.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science', 'Chemistry']),
      Question(
          id: '25',
          questionText: 'Which city is known as the Big Apple?',
          options: ['Los Angeles', 'Chicago', 'New York City', 'San Francisco'],
          correctAnswer: 'New York City',
          hint: 'It’s located in the state of New York.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '26',
          questionText: 'Who is known as the father of computers?',
          options: [
            'Charles Babbage',
            'Alan Turing',
            'Bill Gates',
            'Steve Jobs'
          ],
          correctAnswer: 'Charles Babbage',
          hint: 'He designed the Analytical Engine.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Technology']),
      Question(
          id: '27',
          questionText: 'What is the hardest natural substance?',
          options: ['Gold', 'Iron', 'Diamond', 'Quartz'],
          correctAnswer: 'Diamond',
          hint: 'It’s often used in cutting tools.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Science']),
      Question(
          id: '28',
          questionText: 'What is the tallest mountain in the world?',
          options: ['K2', 'Mount Everest', 'Kangchenjunga', 'Lhotse'],
          correctAnswer: 'Mount Everest',
          hint: 'It is over 8,800 meters high.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Geography']),
      Question(
          id: '29',
          questionText: 'Who wrote "Harry Potter"?',
          options: [
            'J.R.R. Tolkien',
            'C.S. Lewis',
            'J.K. Rowling',
            'Suzanne Collins'
          ],
          correctAnswer: 'J.K. Rowling',
          hint: 'She created Hogwarts.',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Literature']),
      Question(
          id: '30',
          questionText: 'What is the chemical symbol for gold?',
          options: ['Au', 'Ag', 'Gd', 'Go'],
          correctAnswer: 'Au',
          hint: 'It comes from the Latin word "Aurum".',
          imageUrl:
              'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/1015f/MainBefore.jpg',
          tags: ['Chemistry']),
    ];
  }
}
